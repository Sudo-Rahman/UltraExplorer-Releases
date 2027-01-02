#!/usr/bin/env bash
# Install a Linux package on a clean distribution and check that the application really starts:
# its window's web process, its own rclone, and no crash. Needs Docker.
# Usage: linux-package-smoke.sh <folder with one .deb, one .rpm and one .AppImage> <image>
set -euo pipefail

if [[ "${1:-}" != --inside ]]; then
  packages="$(cd "${1:?folder of the packages}" && pwd)"
  image="${2:?distribution image, such as debian:13}"
  script="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)/$(basename "${BASH_SOURCE[0]}")"
  exec docker run --rm -v "$packages:/packages:ro" -v "$script:/smoke.sh:ro" \
    "$image" bash /smoke.sh --inside
fi

one() {
  local found
  mapfile -t found < <(find /packages -maxdepth 2 -type f -name "*$1")
  [[ ${#found[@]} -eq 1 ]] || { echo "Expected one $1, found ${#found[@]}" >&2; exit 1; }
  printf '%s\n' "${found[0]}"
}

# shellcheck source=/dev/null
. /etc/os-release
echo "::group::Install on $PRETTY_NAME"
# The distribution's own rclone comes first: the package must install beside it and leave it alone.
if command -v apt-get >/dev/null; then
  export DEBIAN_FRONTEND=noninteractive
  retries=(-o Acquire::Retries=3)
  apt-get "${retries[@]}" update -qq
  apt-get "${retries[@]}" install -y -qq rclone xvfb dbus dbus-x11 procps >/dev/null
  before="$(sha256sum /usr/bin/rclone)"
  apt-get "${retries[@]}" install -y -qq "$(one .deb)" >/dev/null
elif command -v dnf >/dev/null; then
  dnf install -y -q rclone xorg-x11-server-Xvfb dbus-daemon procps-ng >/dev/null
  before="$(sha256sum /usr/bin/rclone)"
  dnf install -y -q "$(one .rpm)" >/dev/null
elif command -v zypper >/dev/null; then
  zypper -q --non-interactive install rclone xorg-x11-server-Xvfb dbus-1-daemon procps >/dev/null
  before="$(sha256sum /usr/bin/rclone)"
  zypper -q --non-interactive install --allow-unsigned-rpm "$(one .rpm)" >/dev/null
else
  echo "Unsupported distribution" >&2
  exit 1
fi
echo "::endgroup::"
[[ "$(sha256sum /usr/bin/rclone)" == "$before" ]] || { echo "The system's rclone was replaced" >&2; exit 1; }

useradd --create-home tester
Xvfb :99 -screen 0 1280x800x24 >/dev/null 2>&1 &
display=$!

# Runs "$2..." as an ordinary user with a fresh home and waits until it is up. $1 is the text the
# command line of its rclone must hold, which tells the packaged one from the system's.
starts() {
  local rclone="$1" home log up=""
  shift
  home="$(mktemp -d)"
  chown tester "$home"
  runuser -u tester -- env HOME="$home" DISPLAY=:99 dbus-run-session -- "$@" >"$home.log" 2>&1 &
  local app=$!
  log="$home/.local/share/com.ultraexplorer.desktop/logs/ultra-explorer.log"
  for _ in $(seq 1 60); do
    kill -0 "$app" 2>/dev/null || break
    if grep -qs 'managed rclone process is ready' "$log" \
      && pgrep -f 'WebKitWebProcess' >/dev/null && pgrep -f "$rclone rcd" >/dev/null; then
      up=yes
      break
    fi
    sleep 1
  done
  # A crash just after the start counts too.
  [[ -z "$up" ]] || sleep 3
  if [[ -z "$up" ]] || ! kill -0 "$app" 2>/dev/null || grep -q 'panicked at' "$home.log"; then
    echo "FAILED on $PRETTY_NAME: $*" >&2
    tail -n 40 "$home.log" >&2
    tail -n 20 "$log" >&2 || true
    exit 1
  fi
  pkill -u tester || true
  wait "$app" 2>/dev/null || true
  echo "OK on $PRETTY_NAME: $*"
}

starts lib/ultra-explorer/rclone ultra-desktop

# Containers have no FUSE, so the AppImage unpacks itself. The libraries every desktop has are here
# thanks to the package above: this checks that it runs with this distribution's glibc.
# An AppImage opened from outside its installed place offers to install itself and starts neither
# rclone nor the services: --without-installing opens the application directly. Older versions
# ignore it.
appimage="$(mktemp -d)/UltraExplorer.AppImage"
install -m 755 "$(one .AppImage)" "$appimage"
chmod 755 "$(dirname "$appimage")"
starts lib/ultra-explorer/rclone env APPIMAGE_EXTRACT_AND_RUN=1 "$appimage" --without-installing
kill "$display"
