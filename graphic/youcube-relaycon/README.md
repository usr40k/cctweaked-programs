# YouCube

[![CC: Tweaked Version: 1.100+](https://img.shields.io/badge/CC:%20tweaked-1.100+-green?style=for-the-badge&logo=GNOME%20Terminal)](https://tweaked.cc/)
![or](.README/slash.svg)
[![CC: Tweaked Version: 1.80pr1.3+](https://img.shields.io/badge/CC:%20tweaked-1.80pr1.3+-green?style=for-the-badge&logo=GNOME%20Terminal)](https://tweaked.cc/)
![+](.README/plus.svg)
[![Computronics Version: 0.1.0+](https://img.shields.io/badge/Computronics-0.1.0+-green?style=for-the-badge)](https://wiki.vexatos.com/wiki:computronics)

[![Page deployment](https://img.shields.io/github/actions/workflow/status/CC-YouCube/client/deploy-page.yml?branch=main&label=Page%20deployment&logo=github&style=for-the-badge)](https://github.com/CC-YouCube/client/actions/workflows/deploy-page.yml)
[![Illuaminate lint](https://img.shields.io/github/actions/workflow/status/CC-YouCube/client/illuaminate-lint.yml?branch=main&label=Illuaminate%20lint&logo=github&style=for-the-badge)](https://github.com/CC-YouCube/client/actions/workflows/illuaminate-lint.yml)

YouCube streams media from services like YouTube to [ComputerCraft: Tweaked](https://github.com/cc-tweaked/CC-Tweaked). \
**Project Status: Proof of concept**

![preview](.README/preview-client.png)

<https://user-images.githubusercontent.com/49335821/207105983-f3887269-51d2-4ea2-b8f5-4c4af87ccad4.mp4>

## Installation

The client can be installed by running the following command:

```shell
pastebin run swsmNAf7
```

or

```shell
wget run https://raw.githubusercontent.com/CC-YouCube/installer/main/src/installer.lua
```

### Starting the Client

```text
youcube
```

### Libraries

All libraries that are used by the [client](https://github.com/Commandcracker/YouCube/blob/main/client/youcube.lua).

| Library                                                                                               |
|-------------------------------------------------------------------------------------------------------|
| [argparse](https://github.com/Commandcracker/cc-argparse)                                             |
| [numberformatter](https://github.com/Commandcracker/YouCube/blob/main/client/lib/numberformatter.lua) |
| [semver](https://github.com/kikito/semver.lua)                                                        |
| [youcubeapi](https://github.com/Commandcracker/YouCube/blob/main/client/lib/youcubeapi.lua)           |
| [string_pack](https://gist.github.com/MCJack123/d5973e4d8b7e46991c5f99ac4b076aec)                     |

### UnicornPKG (Experimental)

YouCube can be installed with [unicornpkg](https://unicornpkg.madefor.cc/). \
Just run `hoof install youcube` to install it.

### LevelOS / lStore

[![lStore Package](https://img.shields.io/github/actions/workflow/status/CC-YouCube/client/lstore-put.yml?branch=main&label=lStore%20Package&logo=github&style=for-the-badge)](https://github.com/CC-YouCube/client/actions/workflows/lstore-put.yml)

On [LevelOS](https://discord.com/invite/vBsjGqy99U) YouCube can be installed by running `lStore get YouCube <path>` or `lStore get bpBYV1aG <path>` or by Using the StoreUI.

![preview](.README/levelos.png)

## Settings

Settings that can be set with the CC: Tweaked [settings module](https://tweaked.cc/module/settings.html#v:get)

| Name                   | Default | Description                                       |
|------------------------|---------|---------------------------------------------------|
| `youcube.server`       |         | First server that should be used                  |
| `youcube.keys.skip`    | 32 (d)  | Key code to skip song                             |
| `youcube.keys.back`    | 30 (a)  | Key code to head to previous song                 |
| `youcube.keys.restart` | 19 (r)  | Restarts the current song                         |
| `youcube.max_back`     | 32      | Maximum ammount of songs that can be gone back to |

## Events

List of events that are [queued](https://tweaked.cc/module/os.html#v:queueEvent) by youcube

| Name                     | Arguments | Description                                     |
|--------------------------|-----------|-------------------------------------------------|
| `youcube:vid_eof`        | `data`    | Called, when Video playback has ended           |
| `youcube:audio_eof`      | `data`    | Called, when Audio playback has ended           |
| `youcube:fill_buffers`   |           | Internal event (called when buffers are filled) |
| `youcube:status`         | `data`    | Status of the serversided media download        |
| `youcube:playback_ended` |           | Called, when all playback has ended             |
| `youcube:vid_playing`    | `data`    | Called, when Video playback has started         |
| `youcube:audio_playing`  | `data`    | Called, when Audio playback has started         |
| `youcube:playing`        |           | Called, when playback has started               |

## Smart-TV mode (relaycon theaters)

YouCube now opens on a home screen (Search / Recent / Settings / Power off) that works by touch on a monitor,
with the arrow keys + Enter, a real keyboard, or a paired remote. Search has a full on-screen keyboard and
suggestions from history (URLs and search terms are saved, local files never are).

**Files needed next to `youcube.lua` (in `lib/`):** `ycauth.lua`, `yctheater.lua`, `ycui.lua`, `ycbig.lua`, `ycnet.lua`, `ycgallery.lua` (plus the existing libs).
Update `relay.lua` on the base and pockets too.

**Pairing:** an unpaired theater shows a 6 digit code. In relaycon open `More > Theaters` (or press `G`),
tap the new theater and type the code. Each theater is a separate entry, so you can pair as many as you like;
the remote screen has `<` `>` (or Tab) to switch. The hub signs every command, theaters ignore anything unsigned
or replayed, and relay control from a theater is only accepted from a paired one. This keeps stray computers apart; it is
not meant to stop someone who can sniff the wireless channel with their own tools.

| Option | Description |
|--------|-------------|
| `--theater-name <name>` | Name shown in relaycon |
| `--rs-side <side\|off>` | Output redstone on this computer's own side |
| `--rs-when <playing\|idle>` | Signal is ON while playing (default) or while idle |
| `--pair` | Forget the current hub and show a new pairing code |
| `--relay-id` / `--relay-side` / `--relay-network` | As before; relay control now works through the paired hub |

Toasts appear when a theater connects/disconnects (in relaycon) and when a remote or the hub connects/disconnects
(on the theater screen).

### Gallery, search and big loading screens

![logo](logo.svg)

- **Gallery tile** on the home screen: YouTube-TV style shelves (recently played plus a few searches) with thumbnail cards. Open a card for a cover page with **Play** / **Add to queue**.
- **Search** now shows thumbnail results. If the search service is unreachable (or `http` is disabled), it falls back to sending the text straight to the YouCube server like before.
- **Loading screen**: huge block digits, a wide percent bar (parsed from the server's status text) and buffer prefill before playback starts.
- **Piggybacking on public services, no server of your own:**
  - search: Musiclo's API (`--search-api <url>`, default `https://ipod-2to6magyna-uc.a.run.app/`)
  - thumbnails: imgon-cc / sanjuuni (`--imgon <url>`, default `https://imgon.cyberbit.dev`)
  - `--no-gallery` turns all of this off. Both services must be reachable by CC's `http` API (check `http.rules` in the server config).
- **From the pocket remote** (relaycon): **Link** (paste a URL to play now), **Search** (opens results on the TV) and **Queue** (play after the current video). `L` / `F` / `Q` work as keys, and pasting a link with Ctrl+V on the remote screen plays it; with *Send my keyboard* on, pasted text types into the theater instead.
