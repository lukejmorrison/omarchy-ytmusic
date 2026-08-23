# Upstream

This directory is a local fork of
[rlimberger/omarchy-ytmusic](https://github.com/rlimberger/omarchy-ytmusic)
(MIT), itself started from
[stappmus/Omarchy-Spotify](https://github.com/stappmus/Omarchy-Spotify).

## Pin

- Upstream `main` at clone: `de0d64a`
- Cherry-picked: [PR #4](https://github.com/rlimberger/omarchy-ytmusic/pull/4)
  (`aadcf7a`) — android player client, drop cookies from stream resolve
- Cherry-picked: [PR #1](https://github.com/rlimberger/omarchy-ytmusic/pull/1)
  (`5a96119`) — cold yt-dlp signature cache timeout / warmup
- Local id: `wizwam.ytmusic`

## Runtime paths kept from upstream

Playback files stay under `omarchy-ytmusic` names so backend scripts and the
user unit remain drop-in compatible:

- `~/.config/systemd/user/omarchy-ytmusic.service` (never enabled at login)
- `~/.local/lib/omarchy-ytmusic/`
- `~/.local/share/omarchy-ytmusic/venv`
- `~/.config/omarchy-ytmusic/browser.json` (mode 600)

## Pulling upstream

```bash
cd /home/luke/dev/Omarchy/ytmusic
git fetch origin
git log --oneline HEAD..origin/main
```

Re-apply Wizwam id / Super+Shift+M defaults after any merge.
