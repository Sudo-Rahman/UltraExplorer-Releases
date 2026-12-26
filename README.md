<div align="center">
  <a href="https://ultra-explorer.app/">
    <img src="assets/ultra-explorer.webp" width="112" alt="Ultra Explorer" />
  </a>

  <h1>Ultra Explorer</h1>

  <p><strong>A file manager for all your clouds.</strong></p>
  <p>
    Browse, transfer, synchronize and analyze your files across Google Drive, OneDrive, S3, Dropbox,
    your NAS and 40+ other storages, side by side in one fast dual-pane app. Powered by
    <a href="https://rclone.org/">rclone</a>, with no server of ours in the middle.
  </p>

  <p>
    <a href="https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest"><strong>Download</strong></a>
    ·
    <a href="https://ultra-explorer.app/"><strong>Website</strong></a>
    ·
    <a href="https://ultra-explorer.app/docs"><strong>Documentation</strong></a>
    ·
    <a href="https://ultra-explorer.app/pricing"><strong>Pricing</strong></a>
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

<br />

<p align="center"><strong>▶ Watch the trailer (1:52)</strong></p>


https://github.com/user-attachments/assets/7ac566d6-2f84-4c23-afdf-7bea404a6d4b


<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/hero-explorer-dark.webp" />
  <img src="assets/readme/hero-explorer-light.webp" alt="Ultra Explorer dual-pane explorer: Nextcloud on the left, a NAS on the right" />
</picture>

## Contents

- [Why Ultra Explorer](#why-ultra-explorer)
- [Features](#features)
  - [Dual-pane explorer](#dual-pane-explorer)
  - [40+ storages](#40-storages)
  - [File details and media info](#file-details-and-media-info)
  - [Image previews](#image-previews)
  - [Text and code editing](#text-and-code-editing)
  - [Favorites and Collections](#favorites-and-collections)
  - [Share links](#share-links)
  - [Storage capacity and forecasts](#storage-capacity-and-forecasts)
  - [Operations](#operations)
  - [Synchronizations](#synchronizations)
  - [Space analysis and cleanup](#space-analysis-and-cleanup)
  - [Multi-cloud search](#multi-cloud-search)
  - [Dashboard, settings and shortcuts](#dashboard-settings-and-shortcuts)
  - [Docker, NAS and phone](#docker-nas-and-phone)
- [Download and install](#download-and-install)
- [Free, Pro and Lifetime](#free-pro-and-lifetime)
- [Privacy and security](#privacy-and-security)
- [Supported storages](#supported-storages)
- [About this repository](#about-this-repository)

## Why Ultra Explorer

Your files live everywhere: a laptop, a NAS, two or three clouds, an S3 bucket for archives.
Ultra Explorer puts all of them in one window.

- **Two panes, any two storages.** Drag files from OneDrive to your NAS, or between two S3 buckets.
- **Nothing changes by surprise.** Conflicts always ask, and every synchronization can be previewed
  before it runs.
- **See where your space goes.** Four interactive maps of any folder, on any storage, and a forecast
  of when each storage will be full.
- **Native and light.** A Rust core with a native desktop app, or a self-hosted Docker server.
- **Private by design.** No telemetry. Your keys stay in `rclone.conf` on your machine and your files
  never pass through our servers.

## Features

### Dual-pane explorer

Two independent panels, each with its own storage, tabs and navigation history. Filter a folder as
you type, open the context menu for copy, move, rename or delete, and drag files across panes to
transfer them, from local to cloud or between two remote storages.

- **Drag and drop transfers** between any two storages
- **No silent overwrites:** when a name is already taken, a dialog shows both items with their size
  and date and starts on **Keep both**. Replacing a folder is called **Merge**
- **Tabs** with saved paths and filters
- **Folder sizes in one click:** click the dash in the Size column to total a folder, subfolders
  included, then click the size to see how many objects it holds
- **Copy path** with Option (Shift on Windows and Linux) in the context menu, and paste a path into
  the address bar to go straight back to it
- **Resizable columns** in the Details view, remembered per pane
- **Compare two files or two folders**, even from different storages, tabs or panes: choose
  Compare with… under More tools in the context menu, then press the two icons on the other item.
  The comparison runs in the background, uses the hashes the storages already keep first, and shows
  what matches and what differs, file by file for folders. You can also compare folders by names
  alone or by modification dates, without reading any file, and select the listed files in the
  Explorer
- **Batch rename (Pro):** select two or more items and press F2 to rename up to 10,000 files and
  folders with rules, templates and presets (including Plex and Jellyfin series and movies), preview
  every new name, and undo a batch afterwards. Nothing is ever overwritten

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-context-menu-dark.webp" />
        <img src="assets/readme/explorer-context-menu-light.webp" alt="Context menu in the explorer" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-folder-size-dark.webp" />
        <img src="assets/readme/explorer-folder-size-light.webp" alt="A folder's total size and object count in the Details view" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Copy, move and organize with the context menu</td>
    <td align="center">Total any folder's size, subfolders included</td>
  </tr>
</table>

### 40+ storages

Ultra Explorer uses rclone to connect natively to more than 40 clouds, object stores, NAS and
network protocols. Add a storage with a guided form, or import the `rclone.conf` you already have
and keep using it from the command line.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/storages-dark.webp" />
        <img src="assets/readme/storages-light.webp" alt="Storages page with clouds, NAS and local folders" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/storage-add-smb-wizard-dark.webp" />
        <img src="assets/readme/storage-add-smb-wizard-light.webp" alt="Adding an SMB NAS storage" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">All your storages, with availability and quota</td>
    <td align="center">Add a NAS, a cloud or a server in a few fields</td>
  </tr>
</table>

Select several storages to delete them at once after a single confirmation.

See the full list in [Supported storages](#supported-storages).

#### Linked devices

Link desktop computers and other Docker servers to one primary Docker server in
**Settings → Linked devices** to share supported storage settings, so each storage is set up once.
Devices are linked with an 8-digit code and a coloured fingerprint. Each device chooses what it
uses: leave out a storage it can't reach, or keep one on this device only. Conflicts appear as
cards to decide, and nothing is lost offline. Linked devices are free on every plan.

A desktop app linked to a server can also open that server's own interface in a tab or a window of
its own. What you start there runs on the server, so copies and synchronizations go on when the
computer is off.

### File details and media info

Open the Properties of a video, audio or image file to see inside it without downloading it, on any
storage. The **MediaInfo** tab shows the container, duration and bit rate, then each track: codec,
resolution, frame rate, HDR, channels and language. Switch to MediaInfo's own Detailed, Text, JSON
or XML report, ready to copy. Any file also shows its **MD5, SHA-1 and SHA-256** hashes.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-media-info-dark.webp" />
        <img src="assets/readme/explorer-media-info-light.webp" alt="MediaInfo tab of a 4K HDR film" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-file-hashes-dark.webp" />
        <img src="assets/readme/explorer-file-hashes-light.webp" alt="MD5, SHA-1 and SHA-256 hashes of a file" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Codecs and tracks, read where the file lives</td>
    <td align="center">Integrity hashes, ready to copy</td>
  </tr>
</table>

### Image previews

The Icons and Gallery views show a thumbnail of every image, and so do the cards of Search, on
**every storage**: a cloud drive, an S3 bucket or a NAS share behaves like a local disk. Double-click
an image to preview it, with its **Information** and **MediaInfo** tabs and the arrows to the next
images of the folder, or open it in the **viewer** to zoom toward the pointer, read its camera, lens,
exposure and histogram, and move through the folder from a strip of images. JPEG, PNG, GIF, WebP,
SVG, TIFF, HEIC and camera RAW formats are supported. Images you open are kept on your device, and
Settings › Features › Previews and cache chooses where thumbnails are made and how large the cache
can grow. Image previews are part of Pro.

PDF documents get the same treatment: the first page is the thumbnail, the preview dialog scrolls
through every page (zoom, text selection, links, password-protected files), and the viewer adds a text
search and printing. PDF previews are part of Pro.

3D models (GLB, glTF, STL, OBJ, 3MF, FBX, COLLADA and USD) and fonts (TrueType, OpenType, WOFF and
WOFF2) are previewed too. Models show a thumbnail and open in a preview you can orbit, pan and zoom,
with a dedicated 3D viewer for shading modes, projection, animation and the scene's objects; fonts
show a specimen and open in a Font viewer with your own preview text, variable-font axes and a glyph
browser. 3D and font previews are part of Pro.

Office documents are previewed as well: Word (`.docx`) and OpenDocument Text (`.odt`) files show their
first page as a thumbnail and open like PDFs, with zoom, selectable text, links, search and printing;
PowerPoint (`.pptx`) and OpenDocument Presentation (`.odp`) files show their first slide and open in a
presentation viewer with the list of slides, a continuous or slide-by-slide view, speaker notes, search
and printing. Very large (over 64 MB), encrypted or damaged documents offer Download instead. Office
document previews are part of Pro.

Music plays from any storage: press Space on an MP3, FLAC, M4A, Ogg, Opus, WAV or AIFF file and it
plays with its cover, tags and a waveform you can click or drag, followed by the rest of the folder.
Playback continues in a mini-player once the preview is closed, with a queue, shuffle and repeat, and
is controlled by the media keys and your system's media controls. The music player is part of Pro.

Videos play from any storage without being downloaded first: press Space on an MP4, M4V, MOV, 3GP,
WebM, MKV, MPEG-TS, MPG or AVI file and it plays in Quick Look, the Columns preview pane or the
viewer, read ahead in several parts so it stays smooth from a slow or distant storage. A video
your system cannot decode says so and offers Download. Spreadsheets (`.xlsx`, `.xlsb`, `.ods`, CSV
and TSV) open in a spreadsheet viewer with every sheet, frozen rows and columns, merged cells and
cell formats, even on sheets with a million rows. Text and code open in a viewer with
syntax highlighting for more than 100 languages, code folding, search and Go to line, and Markdown
files open rendered, with a toggle to show the source. Video, spreadsheet, text and code previews
are part of Pro.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-view-gallery-dark.webp" />
        <img src="assets/readme/explorer-view-gallery-light.webp" alt="Gallery view of a Nextcloud folder and an S3 bucket, every image showing its thumbnail" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-image-viewer-dark.webp" />
        <img src="assets/readme/explorer-image-viewer-light.webp" alt="The viewer on an image stored in S3, with its details, histogram and strip of images" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Thumbnails on any storage, here Nextcloud and S3</td>
    <td align="center">The viewer: zoom, details and the folder's images</td>
  </tr>
</table>

### Text and code editing

Press **Edit** in Quick Look (Cmd/Ctrl+E), or open the **Editor** tab, to change a text or code file
of up to 16 MiB and save it straight back to its storage, without downloading and uploading it
again. The editor keeps the file's encoding, line endings and indentation. Saving is automatic, or
manual from Settings, and a change made to the file elsewhere is detected before anything is
overwritten. Text and code editing is part of Pro.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-text-edit-dark.webp" />
  <img src="assets/readme/explorer-text-edit-light.webp" alt="A configuration file being edited in Quick Look" />
</picture>

### Favorites and Collections

Star files and folders, or give them one of seven colors, from the context menu, the row under the
pointer, the preview header or Cmd/Ctrl+D. The marks follow items that the app moves, renames or
deletes, on every storage. **Collections**, first in each pane's storage menu, gathers your favorites
and each color from every storage and works like a folder: open, copy, drag, download or show in
folder. Colors can be given names of your own. Favorites and Collections are free.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/readme/explorer-collections-favorites-dark.webp" />
    <img src="assets/readme/explorer-collections-favorites-light.webp" alt="Collections gathering favorites and colored items from several storages" />
  </picture>
</p>

### Share links

In the Docker / web server edition, create a public link to any file or folder on any storage from
the context menu or the selection bar. The files are streamed through your own Ultra Explorer
server, with an optional expiry, download limit, password or pinned version, and the **Shares** tab
lists every link so you can follow and revoke it. Recipients need no account: their page lets them
browse, download (resumable) or copy a stream link for a media player, and with Pro on the server
they also get thumbnails and read-only previews. Editing or deleting a storage revokes its links.
Share links are free and are not part of the desktop app.

With Pro, a folder link can also take files: **Read + drop** lets visitors add to the folder they
browse, and **Drop only** makes a drop box where nobody sees what others sent. You choose the file
types, the size limits and whether visitors give their name. Such a link always has a password,
expires within 90 days, and nothing a visitor sends replaces or deletes anything.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/share-link-create-dark.webp" />
        <img src="assets/readme/share-link-create-light.webp" alt="Creating a share link with a password and an expiry date" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/share-visitor-folder-dark.webp" />
        <img src="assets/readme/share-visitor-folder-light.webp" alt="The page a recipient sees when opening a shared folder" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Create a link with its own rules</td>
    <td align="center">What the recipient sees</td>
  </tr>
</table>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/share-drop-box-dark.webp" />
  <img src="assets/readme/share-drop-box-light.webp" alt="A drop box link ready to send, with its password, accepted file types and size limits" />
</picture>


### Storage capacity and forecasts

Ultra Explorer keeps a usage history for each storage and tells you how much it grew this week and
when it will be full. The capacity window charts the last 7, 30 or 90 days with the days it reaches
80, 90 and 100 %, and the dashboard ranks your storages by how soon they will be full.

For a NAS share or server that does not report its size, enter the size of its disk: the app then
measures what its folders use and shows the free space.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/storages-capacity-dark.webp" />
        <img src="assets/readme/storages-capacity-light.webp" alt="Capacity window of a NAS with its usage chart and the days it fills up" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/dashboard-dark.webp" />
        <img src="assets/readme/dashboard-light.webp" alt="Dashboard ranking storages by how soon they will be full" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Usage over 7, 30 or 90 days, and when it will be full</td>
    <td align="center">Every storage at a glance on the dashboard</td>
  </tr>
</table>

### Operations

Copies, moves, uploads and synchronizations run in the background and are all listed under
**Operations**, in a queue that never blocks the interface. Follow live throughput, inspect each job
(route, progress, speed, timeline), and pick up where you left off after a restart.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/transfers-workspace-dark.webp" />
  <img src="assets/readme/transfers-workspace-light.webp" alt="Operations list with the job inspector" />
</picture>

### Synchronizations

Create a synchronization in six guided steps: route, behavior, rules and safety, schedule, review and
preview.

- **Safe Update** copies new and changed files and never removes anything at the destination.
  **Exact Mirror** makes the destination match the source.
- **Dry-run preview:** see which files will be copied, updated or removed before anything changes.
- **Guardrails:** exclusion rules and a maximum-deletion threshold.
- **Schedules:** manual, interval, daily or weekly, with run history and logs.
- **Verify content:** optionally compare every file sent during a run with its original. A run is
  never shown as a success unless everything matches, and a verification report lists each file's
  verdict. Resending discrepant files is part of Pro.

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/sync-wizard-behavior-dark.webp" />
        <img src="assets/readme/sync-wizard-behavior-light.webp" alt="Synchronization wizard: choose how changes are applied" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/sync-dryrun-dark.webp" />
        <img src="assets/readme/sync-dryrun-light.webp" alt="Dry-run comparison before a synchronization runs" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Safe Update or Exact Mirror</td>
    <td align="center">Preview every change before it runs</td>
  </tr>
</table>

### Space analysis and cleanup

Scan any folder, on any storage, and explore it as a **sunburst**, **treemap**, **circle pack** or
**tree**. Zoom into a folder in one click and jump straight to it in the explorer.

To free space, drag a folder from the map to the bin, or right-click it and choose **Set aside**. The
map shows at once the space you would free, one click puts a folder back, and the folders set aside
are deleted only after you confirm.

Separate tabs list the temporary folders your tools can make again (`node_modules`, build folders,
caches), the files kept twice and the largest files, ready to set aside. One copy of a duplicate
always stays.

**Follow a folder** to see what changes in it: once a day, Ultra Explorer notes the name, size and
date of each file, never its contents. The **Changes** tab shows what was added, modified, deleted
or moved, and **Where did it go?** finds a file, even a deleted one. When many files are deleted or
rewritten at once, an alert pauses the automatic synchronizations that start from that folder. It is
not a backup: no file is copied.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/space-analysis-changes-dark.webp" />
  <img src="assets/readme/space-analysis-changes-light.webp" alt="Changes tab of Space analysis: what was added, moved and deleted over 7 days" />
</picture>

<table>
  <tr>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/space-analysis-sunburst-dark.webp" />
        <img src="assets/readme/space-analysis-sunburst-light.webp" alt="Space analysis sunburst view" />
      </picture>
    </td>
    <td width="50%">
      <picture>
        <source media="(prefers-color-scheme: dark)" srcset="assets/readme/space-analysis-treemap-dark.webp" />
        <img src="assets/readme/space-analysis-treemap-light.webp" alt="Space analysis treemap view" />
      </picture>
    </td>
  </tr>
  <tr>
    <td align="center">Sunburst</td>
    <td align="center">Treemap</td>
  </tr>
</table>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/space-analysis-cleanup-dark.webp" />
  <img src="assets/readme/space-analysis-cleanup-light.webp" alt="Folders set aside in Space analysis, with the space they would free" />
</picture>

### Multi-cloud search

Search up to eight storages at once, in parallel. Start from a preset (documents, images,
archives…), refine with typed filters, and browse up to 50,000 results in a virtualized table with
the exact location of every file.

Limit a search to chosen folders at any depth, or match your text against the whole path with the
**Paths** kind instead of names only.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/search-folders-dark.webp" />
  <img src="assets/readme/search-folders-light.webp" alt="Searching five storages, one of them limited to a folder" />
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/unified-search-dark.webp" />
  <img src="assets/readme/unified-search-light.webp" alt="Searching three storages at once" />
</picture>

### Dashboard, settings and shortcuts

- **Dashboard:** connected storages, how soon each will be full, live throughput and recent activity.
- **Light, dark or system theme.**
- **14 languages**, switched without reloading: English, French, German, Spanish, Italian,
  Portuguese, Simplified Chinese, Traditional Chinese, Japanese, Korean, Russian, Dutch, Polish and
  Turkish.
- **Keyboard shortcuts** for the explorer, listed in Settings and shown next to menu actions
  (⌘ on macOS, Ctrl on Windows).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/readme/settings-shortcuts-dark.webp" />
  <img src="assets/readme/settings-shortcuts-light.webp" alt="Keyboard shortcuts in Settings" />
</picture>

### Docker, NAS and phone

The Docker edition serves the same interface to any browser. Run it on your NAS or home server and
install it on your phone's home screen as an app (PWA), with a layout built for touch: stacked panes,
a Select mode with an actions bar, and settings as a list.

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/readme/mobile-explorer-dark.webp" />
    <img src="assets/readme/mobile-explorer-light.webp" alt="Ultra Explorer on a phone: explorer" width="260" />
  </picture>
  &nbsp;&nbsp;
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/readme/mobile-dashboard-dark.webp" />
    <img src="assets/readme/mobile-dashboard-light.webp" alt="Ultra Explorer on a phone: dashboard" width="260" />
  </picture>
</p>

## Download and install

| Platform | Download | Requirements |
| --- | --- | --- |
| **macOS** | [`.dmg` from the latest release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest) or Homebrew | Apple Silicon |
| **Windows** | [`.exe` installer from the latest release](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases/latest) | Windows 10 or 11, x64 |
| **Linux** | [Snap Store](https://snapcraft.io/ultra-explorer) | Any distribution with snapd, x64 or ARM64 |
| **Docker** | `ghcr.io/sudo-rahman/ultra-explorer` | Any Docker host or NAS |

### macOS with Homebrew

```bash
brew install --cask sudo-rahman/tap/ultra-explorer
```

### Linux with Snap

[![Get it from the Snap Store](https://snapcraft.io/static/images/badges/en/snap-store-black.svg)](https://snapcraft.io/ultra-explorer)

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

The container runs unprivileged with a read-only root filesystem, and keeps its data in a single
volume. Step-by-step guides, including installing the app on a phone, are in the
[documentation](https://ultra-explorer.app/docs).

### Unraid and TrueNAS

**Unraid.** The Community Applications template lives in
[`Sudo-Rahman/unraid-templates`](https://github.com/Sudo-Rahman/unraid-templates). It runs the container as `nobody:users` (99:100) and maps your shares to `/mnt/local`. Before the
first start, create its data folder with that owner:

```bash
mkdir -p /mnt/user/appdata/ultra-explorer && chown 99:100 /mnt/user/appdata/ultra-explorer
```

**TrueNAS (24.10 and later).** Until the app is listed in the catalog, use **Apps › Discover Apps ›
Custom App**:

- image `ghcr.io/sudo-rahman/ultra-explorer` with the release tag, user and group `568`;
- port `7373`, and optionally the environment variable `ULTRA_ADMIN_PASSWORD` (leave it out to
  create the password in the browser within 15 minutes of the start);
- an ixVolume at `/data`, and a Host Path to the dataset to browse at `/mnt/local`.

Any non-root user works. The user you choose reads and writes the files in `/mnt/local`, so pick
one with access to them.

## Free, Pro and Lifetime

Ultra Explorer is free to download and use. **Pro** (subscription) and **Lifetime** (one-time
purchase) unlock multi-cloud search, space analysis, scheduled synchronizations and the MediaInfo tab.
See [ultra-explorer.app/pricing](https://ultra-explorer.app/pricing).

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

Provider names and logos belong to their owners and only identify compatible services.

## About this repository

This repository publishes the official Ultra Explorer installers, checksums and container images.
The application is developed in a private repository; only the release workflows, product visuals,
verified installers and runtime images are public here.

- Releases and release notes: [Releases](https://github.com/Sudo-Rahman/UltraExplorer-Releases/releases)
- Container images: `ghcr.io/sudo-rahman/ultra-explorer`
- How releases are built and signed: [RELEASING.md](RELEASING.md)

<div align="center">
  <br />
  <strong>Your clouds. Your machine. Your data.</strong>
  <br /><br />
  <a href="https://ultra-explorer.app/">ultra-explorer.app</a>
</div>
