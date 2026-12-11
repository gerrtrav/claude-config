---
name: settings-backup
description: "Where the user's dotfiles and Claude Code settings are backed up (3 GitHub repos) and how edits flow back"
metadata:
  node_type: memory
  type: project
  originSessionId: dcdcfa86-333a-4db8-98f2-2f7a3545d248
  modified: 2026-12-11T15:02:34.216Z
---

Settings are backed up in three private GitHub repos (set up 2026-10-27):

- `ultrinn/dotfiles`: WSL dotfiles managed by yadm (`yadm add/commit/push`); `~/.config/yadm/bootstrap` installs oh-my-zsh, starship, fzf, nvm, Claude Code.
- `gerrtrav/claude-config` at `~/source/claude-config` (remote `git@github-work:...`, uses `~/.ssh/id_ed25519_work`): CLAUDE.md, WSL/Windows Claude settings, memories, `ec-sync`, `~/.ssh/config`. WSL files are symlinks into it, so commit changes there; `./install.sh` copies to Windows, `./install.sh --pull-windows` copies back.
- `ultrinn/dotfiles-windows` at `C:\Users\gerrtrav\source\repos\dotfiles-windows`: Windows `.gitconfig`, Windows Terminal settings and `.wslconfig`. Since 2026-12-11 these are real symlinks into the repo, so Windows-side edits show up in `git status` directly. Developer Mode is on; `install.ps1` uses `cmd /c mklink` because Windows PowerShell 5.1's `New-Item -ItemType SymbolicLink` ignores Developer Mode and demands admin. `-Pull` is only needed if a file ends up as a copy again.

**Why:** the user wants a new machine set up from these repos. Company material (Showplace hosts, memories) goes in the work account, personal config in ultrinn.

**How to apply:** when the user changes settings, remind them to commit in the right repo. Push only when the user asks (yadm and dotfiles-windows pushes worked from Claude when asked, 2026-12-11); copying out of `~/.ssh` is blocked, so hand that to the user with `!`. Related: [[ec-sync]].

The WSL symlinks into claude-config break easily: `sed -i`, herdr and other tools that rewrite `~/.claude/settings.json` swap the link for a plain file, so the repo silently goes stale (found 2026-12-11 on settings.json and statusline.sh; both re-linked). Run `ls -l ~/.claude` before committing, and copy the live file back into the repo first if it isn't a link.
