---
name: sudo-needs-own-terminal
description: "sudo on test/app/proprod needs a password; `!` commands have no TTY, so have the user run sudo steps in their own terminal"
metadata:
  node_type: memory
  type: feedback
  originSessionId: cd9b40f7-dba5-4087-9188-8e8619876e4f
  modified: 2026-12-11T15:03:32.675Z
---

sudo on the servers (test, app, proprod, prodev) needs a password, so Claude can't run it. Commands run with the `!` prefix have no TTY, so `! ssh -t host 'sudo ...'` fails with "a terminal is required to read the password". Hand the user the plain command to run in a separate terminal, not a `!` command.

**Why:** A suggested `! ssh -t test 'sudo rm ...'` failed on 2026-10-28.
**How to apply:** For root-owned changes (e.g. /etc/nginx on test), give a ready-to-paste command for the user's own terminal, then verify afterwards over ssh.

Local WSL sudo also needs a password. For CLI tools, prefer a user-space install into `~/.local/bin` (official release binary, checksum verified) over apt, as done for herdr and sqlcmd on 2026-12-11; see [[wsl-local-tools]]. Root-owned files like /etc/wsl.conf and apt upgrades go to the user.
