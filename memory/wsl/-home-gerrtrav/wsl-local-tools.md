---
name: wsl-local-tools
description: "User-space tools installed in WSL ~/.local/bin (herdr, go-sqlcmd) and how they update; WSL config changes pending a restart"
metadata:
  node_type: memory
  type: project
  originSessionId: cd9b40f7-dba5-4087-9188-8e8619876e4f
  modified: 2026-12-11T15:03:32.714Z
---

Installed 2026-12-11 into `~/.local/bin` without sudo (on PATH via `.zshrc` line 2):

- **herdr** (herdr.dev agent runtime): updates itself with `herdr update`. The oh-my-zsh `herdr` plugin is enabled; herdr also installed a Claude Code hook, `wsl/hooks/herdr-agent-state.sh` in claude-config.
- **sqlcmd** is Microsoft's standalone **go-sqlcmd** (v1.11.0 from github.com/microsoft/go-sqlcmd releases), not the apt `mssql-tools18` package. It never updates itself: reinstall the release tarball (verify the sha256 from the GitHub release) to upgrade. It accepts the org's Insight flags (`-S -d -U -C -W -s -Q`, password via `SQLCMDPASSWORD`); verified against Insight with `claude_read_only`.

As of 2026-12-11 the user added `[automount] options = "metadata"` to /etc/wsl.conf and `C:\Users\gerrtrav\.wslconfig` (`autoMemoryReclaim=gradual`, tracked in dotfiles-windows), but neither applies until `wsl --shutdown`. Check `mount | grep ' /mnt/c '` for `metadata` before assuming it is active.

**Why:** these were installed outside apt, so `apt upgrade` won't touch them; the pending restart is easy to forget.
**How to apply:** when sqlcmd misbehaves or a newer version is needed, reinstall go-sqlcmd rather than reaching for apt. Related: [[sudo-needs-own-terminal]], [[settings-backup]].
