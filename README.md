<div align="center">
  <a href="https://ultra-explorer.app/">
    <img src="assets/ultra-explorer.webp" width="112" alt="Ultra Explorer" />
  </a>

  <h1>Ultra Explorer</h1>

  <p><strong>All your files. One app.</strong></p>
  <p>
    A file manager for your NAS, your servers and 40+ cloud storages. Search them all at once, see what
    fills them, rename thousands of files, preview almost anything, and copy or synchronize from one to
    another. For macOS, Windows and Linux, or on your own server with Docker. Powered by
    <a href="https://rclone.org/">rclone</a>.
  </p>

  <p>
    <a href="https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest"><strong>Download</strong></a>
    ·
    <a href="https://ultra-explorer.app/"><strong>Website</strong></a>
    ·
    <a href="https://ultra-explorer.app/docs"><strong>Documentation</strong></a>
    ·
    <a href="https://ultra-explorer.app/pricing"><strong>Pricing</strong></a>
    ·
    <a href="https://www.reddit.com/r/UltraExplorer/"><strong>Reddit</strong></a>
  </p>

  <p>
    <a href="https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/Sudo-Rahman/UltraExplorer-Releases?display_name=tag&sort=semver&style=flat-square&color=7ddf00" /></a>
    <img alt="Platforms" src="https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20Linux%20%C2%B7%20Docker-111111?style=flat-square" />
    <img alt="Languages" src="https://img.shields.io/badge/languages-14-111111?style=flat-square" />
  </p>

  <p>
    <a href="https://snapcraft.io/ultra-explorer"><img alt="Get it from the Snap Store" src="https://snapcraft.io/static/images/badges/en/snap-store-black.svg" height="48" /></a>
  </p>
</div>


<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/browse-dark.webp" />
  <img src="assets/readme/browse-light.webp" alt="Browsing Google Drive and a Nextcloud side by side, with photo thumbnails" />
</picture>

<table>
  <tr>
    <td width="50%">
      <a href="https://youtu.be/706Gk46mEL8"><img src="assets/readme/video-presentation.webp" alt="Watch the presentation of Ultra Explorer on YouTube" /></a>
    </td>
    <td width="50%">
      <a href="https://youtu.be/Fmy7Z6FUW8Y"><img src="assets/readme/video-tutorial.webp" alt="Watch the full tour of Ultra Explorer on YouTube" /></a>
    </td>
  </tr>
  <tr>
    <td align="center">▶ <a href="https://youtu.be/706Gk46mEL8"><strong>The presentation</strong></a> (2:44)</td>
    <td align="center">▶ <a href="https://youtu.be/Fmy7Z6FUW8Y"><strong>The full tour, step by step</strong></a> (20 min)</td>
  </tr>
</table>

## Contents

- [What it does](#what-it-does)
- [On your own server](#on-your-own-server)
- [Download and install](#download-and-install)
- [Free, Pro and Lifetime](#free-pro-and-lifetime)
- [Privacy and security](#privacy-and-security)
- [Supported storages](#supported-storages)
- [About this repository](#about-this-repository)

## What it does

Features marked **Pro** need a subscription or a Lifetime licence. Everything else is free, with no
account and no time limit.

### Browse, copy and move between any storages

Open one or two panes, each with its own storage, tabs and history, in five views. Drag files from a
cloud to your NAS, or from one cloud to another. Transfers run in a queue that survives a restart, and
nothing is overwritten without asking.

You also get favorites and colors across all your storages, a comparison of two files or two folders,
checksums (MD5, SHA-1, SHA-256), and a usage history that estimates the day each storage will be full.
[Explorer](https://ultra-explorer.app/docs/dual-pane) · [Transfers](https://ultra-explorer.app/docs/transfers) · [Compare](https://ultra-explorer.app/docs/compare-folders) · [Capacity](https://ultra-explorer.app/docs/storage-capacity)

### Search everything at once · Pro

Type what you remember, such as `photos last month over 10 MB`, and search every storage together. The
results show as a list, a gallery, a map, or by copies and versions, ready to copy, move, rename or
share. Save a search to see what came since the last time. [Search](https://ultra-explorer.app/docs/search)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/search-dark.webp" />
  <img src="assets/readme/search-light.webp" alt="Searching eight storages for photos, then narrowing the results by period" />
</picture>

### See what fills your storages · Pro

Explore a disk, a NAS or a cloud as a sunburst, treemap, circles or tree. Then find duplicates,
temporary folders your tools can make again, and the largest files, and set them aside before deleting
anything. [Space Analysis](https://ultra-explorer.app/docs/space-analysis) · [Cleanup](https://ultra-explorer.app/docs/space-cleanup)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/space-dark.webp" />
  <img src="assets/readme/space-light.webp" alt="Space Analysis of a cloud storage, from the sunburst to the tree" />
</picture>

### Find out what changed, and where a file went · Pro

Follow a folder and Ultra Explorer notes the name, size and date of its files once a day. You see what
was added, modified, moved or deleted, and you can look up a missing file. If many files are deleted or
rewritten at once, it alerts you and pauses the automatic synchronizations that start from that folder.
[Follow a folder](https://ultra-explorer.app/docs/folder-changes)

> These readings are not a backup: no file content is kept, so nothing can be restored from them.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/changes-dark.webp" />
  <img src="assets/readme/changes-light.webp" alt="The changes of a followed folder over 30 days, then a search for a deleted contract" />
</picture>

### Rename thousands of files · Pro

Stack rules, templates and regular expressions, or start from the Plex and Jellyfin presets, for up to
10,000 files and folders at a time. You see every name before anything changes, and one click undoes
the batch. [Batch rename](https://ultra-explorer.app/docs/batch-rename)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/rename-dark.webp" />
  <img src="assets/readme/rename-light.webp" alt="Renaming a TV season and its subtitles with the Plex and Jellyfin preset" />
</picture>

### Open almost any file, where it is · Pro

Press Space to see photos (RAW and HEIC included), videos, music, PDF, Word, PowerPoint, spreadsheets,
code, fonts and 3D models, without downloading them first. Edit a text or code file and save it straight
back to its storage. [Previews](https://ultra-explorer.app/docs/file-previews) · [Music player](https://ultra-explorer.app/docs/music-player) · [Editing](https://ultra-explorer.app/docs/text-editing)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/preview-dark.webp" />
  <img src="assets/readme/preview-light.webp" alt="Previewing documents, a spreadsheet and a 3D model" />
</picture>

### MediaInfo, built in · Pro

Read all the metadata of videos, music and photos: tracks, codecs, HDR, languages, tags, camera and
more. Only a part of the file is read, even on a remote storage. [MediaInfo](https://ultra-explorer.app/docs/media-info)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/mediainfo-dark.webp" />
  <img src="assets/readme/mediainfo-light.webp" alt="MediaInfo of a photo, then of a 4K HDR film on a NAS" />
</picture>

### Look inside archives · Pro

Open a ZIP, 7z, RAR or TAR on any storage, preview what is inside and extract only what you need,
without going through your computer's disk. You can create ZIP archives too, with a password if you
like. [Archives](https://ultra-explorer.app/docs/archives)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/archive-dark.webp" />
  <img src="assets/readme/archive-light.webp" alt="Opening a ZIP on a cloud storage and extracting it to a NAS" />
</picture>

### Use any storage like a disk · Pro, desktop app

Switch on **Drive** beside a storage and it opens in the Finder, the File Explorer or your Linux file
manager, for all your applications. What you save is sent a few seconds later. macOS needs nothing
installed, Linux uses FUSE, and on Windows the app offers to install WinFsp. The Snap package cannot
mount drives. [Drives](https://ultra-explorer.app/docs/drives)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/drives-dark.webp" />
  <img src="assets/readme/drives-light.webp" alt="Turning a Google Drive and a NAS into drives of the computer" />
</picture>

### Synchronize, after seeing exactly what will happen

**Safe Update** never deletes anything at the destination, **Exact Mirror** makes it match the source.
Creating a synchronization and previewing every file it would copy or delete is free. Running it, by
hand or on a schedule, is part of Pro, with a deletion limit and an optional check of the content.
[Synchronizations](https://ultra-explorer.app/docs/sync)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/sync-dark.webp" />
  <img src="assets/readme/sync-light.webp" alt="Creating a synchronization and reading its preview" />
</picture>

## On your own server

The Docker version gives you the same interface in any browser, and runs transfers and synchronizations
day and night.

- **Sign in your way, for free:** passkeys, two-factor codes, or Authentik, Authelia, Google and any
  OpenID Connect provider.
- **Share links, for free:** send a file or a folder with a password, an expiry date or a download
  limit. With Pro, a link can also [receive files](https://ultra-explorer.app/docs/receive-files) from people who have no account.
- **Linked devices, for free:** set up a storage once and find it on your computers and servers.
- **Users (Pro):** up to 25 people with their own login, who see only the folders you give them, to
  read or to change.
- **Network drive (Pro):** share a storage over WebDAV with Kodi, Infuse, VLC and your computers. An SMB
  share of your NAS becomes reachable at the HTTPS address of Ultra Explorer, without exposing SMB.

<table>
  <tr>
    <td width="50%">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/users-dark.webp" />
  <img src="assets/readme/users-light.webp" alt="Giving a person access to one folder" />
</picture>
    </td>
    <td width="50%">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/receive-dark.webp" />
  <img src="assets/readme/receive-light.webp" alt="Creating a link that only receives files" />
</picture>
    </td>
  </tr>
  <tr>
    <td align="center"><a href="https://ultra-explorer.app/docs/server-users">A login for each person</a></td>
    <td align="center"><a href="https://ultra-explorer.app/docs/receive-files">A link that receives files</a></td>
  </tr>
</table>

On a phone, install it from the browser like an app. The interface is made for touch.
[Docker and phone](https://ultra-explorer.app/docs/mobile-pwa)

<p align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/phone-tour-dark.webp" />
  <img src="assets/readme/phone-tour-light.webp" alt="Ultra Explorer on a phone: dashboard, transfers and space analysis" width="280" />
</picture>
</p>

## Download and install

| Platform | Download | Requirements |
| --- | --- | --- |
| **macOS** | [`.dmg` from the latest release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest), or Homebrew | Apple Silicon |
| **Windows** | [`.exe` installer from the latest release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest), or WinGet | Windows 10 or 11, x64 |
| **Linux** | [`.deb`, `.rpm` or AppImage from the latest release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest), or [Snap Store](https://snapcraft.io/ultra-explorer) | `.deb`: Debian 12, Ubuntu 22.04 or newer. `.rpm`: a current Fedora. x64, and ARM64 for the Snap |
| **Docker** | `ghcr.io/sudo-rahman/ultra-explorer` | Any Docker host or NAS |

### macOS with Homebrew

```bash
brew install --cask sudo-rahman/tap/ultra-explorer
```

### Windows with WinGet

```powershell
winget install SudoRahman.UltraExplorer
```

The installer is not code-signed yet, so Windows SmartScreen may show a warning. You can compare its
hash with `SHA256SUMS` in the [release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest).

### Linux with Snap

```bash
sudo snap install ultra-explorer
```

Works on Ubuntu, Debian, Fedora, Arch Linux and any distribution with
[snapd](https://snapcraft.io/docs/installing-snapd). Updates install automatically.

### Docker

1. Save this as `compose.yml`:

   ```yaml
   services:
     ultra-explorer:
       image: ghcr.io/sudo-rahman/ultra-explorer:latest
       restart: unless-stopped
       ports:
         - "7373:7373"
       environment:
         # Optional: leave it out and the first browser to open the app within 15 minutes
         # creates the administrator password. To choose it yourself, set it here (12+ characters).
         # ULTRA_ADMIN_PASSWORD: "change-me-to-a-long-password"
         ULTRA_LOCAL_ROOTS: /mnt/local
       volumes:
         - ultra-data:/data
         - ./files:/mnt/local
       read_only: true
       tmpfs:
         - /tmp:size=64m,mode=1777
       security_opt:
         - no-new-privileges:true
       cap_drop:
         - ALL

   volumes:
     ultra-data:
   ```

2. Start it and open `http://<your-server>:7373`:

   ```bash
   docker compose up -d
   ```

3. Create the administrator password on the page that opens, within 15 minutes of the start. If
   the time runs out, restart the container to open a new window.

Do not expose port 7373 directly to the internet: put it behind an HTTPS reverse proxy and set
`ULTRA_SECURE_COOKIES=true`. Passkeys need that HTTPS address too.

The container runs unprivileged with a read-only root filesystem, and keeps its data in a single
volume. Step-by-step guides, including installing the app on a phone, are in the
[documentation](https://ultra-explorer.app/docs).

### Unraid and TrueNAS

**Unraid.** Install **Ultra Explorer** from Community Applications. It runs as `nobody:users` (99:100)
and maps your shares to `/mnt/local`. Before the first start, create its data folder with that owner:

```bash
mkdir -p /mnt/user/appdata/ultra-explorer && chown 99:100 /mnt/user/appdata/ultra-explorer
```

**TrueNAS.** Install **Ultra Explorer** from **Apps › Discover Apps**, where it is a
[community app](https://apps.truenas.com/catalog/ultra-explorer_community/). Add the datasets you want
to browse as local folders. The app runs as user and group `568` unless you choose others, so give that
user access to them.

## Free, Pro and Lifetime

| Free, no account | Pro and Lifetime |
| --- | --- |
| All storages, with no limit on their number | Search across all your storages |
| Browse, copy and move, with a transfer queue | Space Analysis, duplicates and followed folders |
| Favorites, colors and comparison | Batch rename, MediaInfo and archives |
| Usage history and forecast | Previews, music and video players, text editing |
| Synchronizations: create and preview | Synchronizations: run and schedule |
| Server: passkeys, 2FA, OpenID Connect, share links, linked devices | Server: users, network drive, links that receive files |
| | Desktop: storages as drives, Open with |

**Pro** is a subscription and **Lifetime** a one-time purchase. See
[ultra-explorer.app/pricing](https://ultra-explorer.app/pricing).

## Privacy and security

- **No telemetry.**
- **Your credentials stay with you:** API keys, OAuth tokens and passwords are stored in
  `rclone.conf` on your machine.
- **Direct connections:** files move between your device and your storages; they never pass through
  our servers.
- **Verified releases:** every release ships `SHA256SUMS` and build provenance attestations, macOS
  builds are signed and notarized, and in-app updates are signed.

## Supported storages

<table>
  <tr>
    <th>Clouds</th>
    <th>Object storage</th>
    <th>Protocols and NAS</th>
    <th>Virtual</th>
  </tr>
  <tr valign="top">
    <td>
      Google Drive<br />Microsoft OneDrive<br />Dropbox<br />Proton Drive<br />MEGA<br />pCloud<br />Box<br />Filen<br />Internxt<br />Jottacloud<br />Koofr<br />HiDrive<br />Yandex Disk<br />Drime<br />PikPak<br />OpenDrive<br />FileLu<br />Files.com<br />Gofile<br />Pixeldrain<br />Put.io<br />Mail.ru Cloud<br />Shade
    </td>
    <td>
      Amazon S3 and S3-compatible<br />Google Cloud Storage<br />Azure Blob Storage<br />Backblaze B2<br />Oracle Object Storage<br />Storj<br />OpenStack Swift<br />ImageKit
    </td>
    <td>
      SMB / CIFS (NAS)<br />SFTP / SSH<br />WebDAV<br />FTP / FTPS<br />Azure Files<br />Apache HDFS<br />Akamai NetStorage<br />Local filesystem
    </td>
    <td>
      Crypt (encryption)<br />Combine (aggregation)<br />Alias (shortcut)
    </td>
  </tr>
</table>

Add a storage with a guided form, or import the `rclone.conf` you already have. Google Drive needs your
own OAuth client from Google Cloud, which takes a few minutes to create.

Provider names and logos belong to their owners and only identify compatible services.

## About this repository

This repository publishes the official Ultra Explorer installers, checksums and container images.
The application itself is proprietary and developed in a private repository; only the release workflows, product visuals,
verified installers and runtime images are public here.

- Releases and release notes: [Releases](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases)
- Container images: `ghcr.io/sudo-rahman/ultra-explorer`
- How releases are built and signed: [RELEASING.md](RELEASING.md)
- The rclone fork bundled with the app, under the MIT license: [Sudo-Rahman/rclone](https://github.com/Sudo-Rahman/rclone)
- Questions and ideas: [r/UltraExplorer](https://www.reddit.com/r/UltraExplorer/), or support@ultra-explorer.app

<div align="center">
  <br />
  <strong>All your files. One app.</strong>
  <br /><br />
  <a href="https://ultra-explorer.app/">ultra-explorer.app</a>
</div>
