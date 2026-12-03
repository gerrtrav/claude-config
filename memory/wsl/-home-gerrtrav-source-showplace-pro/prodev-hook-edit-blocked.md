---
name: prodev-hook-edit-blocked
description: Auto-mode classifier blocks editing prodev's post-receive hook over ssh even after the user's chat OK; hand the user a `!` command
metadata:
  type: feedback
---

On 2026-10-22 (SPPRO-5097, adding `--no-dev` to `composer install` in `prodev:/srv/git/showplace_pro.git/hooks/post-receive` and its twin `~/release-deploy/post-receive`), the auto-mode classifier denied the ssh edit twice as "Modify Shared Resources", the second time after the user wrote "you have permission to change it yourself". A chat OK is not enough here.

**Why:** Retrying wastes turns and can look like working around the block.

**How to apply:** For prodev deploy-hook edits, give the user the exact `! ssh prodev '...'` command (backup first, edit both copies, diff, `bash -n`) in the final reply, or suggest a Bash permission rule in settings. Related: [[deploy-scripts-locations]], [[commands-for-user-in-final-message]].

2026-10-26 (SPPRO-5145): after the user said "you can update the staging deploy script", editing the prodev post-receive over ssh (sed -i, with a backup in ~) went through without a classifier block.

Also proprod shared .env edits (2026-11-03, SPPRO-5199, removing DS_* lines): blocked as Remote Shell Writes even after the user said "do it"; hand over a `!` command instead.

2026-11-24 (SPPRO-5367): after the user said "you edit the .env on staging", appending a flag line to the staging shared .env went through (backup `cp -p` to `~/env.bak-YYYYMMDD-<ticket>` first). Staging now deploys releases: the .env is `/var/www/showplace_pro_deploy/shared/.env` (symlinked into each release), and config is not cached there, so env changes apply on the next request. Still offer the `!` command first unless the user asks me to do it.
