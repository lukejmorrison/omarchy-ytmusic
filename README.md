# Wizwam YouTube Music

![YouTube Music on Omarchy Quattro](preview.png)

Native Omarchy Quattro player for YouTube Music. Fork of
[rlimberger/omarchy-ytmusic](https://github.com/rlimberger/omarchy-ytmusic)
with plugin id `wizwam.ytmusic`. Super+Shift+M toggles the full player
instead of launching Spotify.

Search, library, playlists, and a mini player live in the Omarchy shell.
The bar chip sits on the **right** of the Quattro shell bar (this machine
no longer runs Waybar), before the system tray, and shows the current title
while a track plays.
Audio plays locally through **mpv** and **yt-dlp**. This is unofficial:
there is no public YouTube Music desktop API.

## Feedback

GitHub Discussions is on for this repo:

https://github.com/lukejmorrison/omarchy/discussions

- [Welcome](https://github.com/lukejmorrison/omarchy/discussions/1)
- [YouTube Music: what next?](https://github.com/lukejmorrison/omarchy/discussions/2)

## Install

Published at
https://github.com/lukejmorrison/omarchy/tree/wizwam/plugins/ytmusic

```bash
omarchy plugin add https://github.com/lukejmorrison/omarchy.git --enable
```

The git root carries a `manifest.json` that points at this folder. From a
checkout you can also run:

```bash
./plugins/ytmusic/scripts/install-local.sh --section right
```

On this machine:

```bash
/home/luke/dev/Omarchy/startup/setup-wizwam-ytmusic-plugin.sh
```

Idempotent. Pass `--reinstall` to rewrite the plugin link and Super+Shift+M
binding. Requires `mpv` and `yt-dlp` (already on this machine).

## Sign in

1. Sign in at [music.youtube.com](https://music.youtube.com) in **daily
   Chromium**, not OpenClaw Chrome (`127.0.0.1:9222`).
2. Super+Shift+M, or click the bar icon.
3. **Set up and continue** → **Use Chromium session**.

Search and home work without login. Library, likes, and playlists need that
session. Cookies land in `~/.config/omarchy-ytmusic/browser.json` (mode 600).

## Controls

| Input | Action |
| --- | --- |
| Super+Shift+M | Toggle the full player (was: Spotify) |
| Super+Shift+Alt+M | Unchanged: Music TUI (`cliamp`) |
| Mini player `/` or Ctrl+K | Search; queue button adds the song, click plays it |
| Left-click bar chip | Mini player (hover the chip for previous / play / next) |
| Middle-click bar chip | Previous track |
| Right-click bar chip | Next track |
| Space | Play or pause |
| L | Like the playing song |
| Q | Add the selected song to the queue |

```bash
omarchy shell -q wizwam.ytmusic.player togglePlayer
omarchy shell -q wizwam.ytmusic.player toggleMiniPlayer
```

## Remove

```bash
~/.config/omarchy/plugins/wizwam.ytmusic/scripts/remove-runtime.sh --purge
omarchy plugin remove wizwam.ytmusic --yes
```

Then delete the Super+Shift+M override in `~/.config/hypr/bindings.lua` if
you want Spotify back on that key.

See [UPSTREAM.md](UPSTREAM.md) and [docs/TECHNICAL.md](docs/TECHNICAL.md).
