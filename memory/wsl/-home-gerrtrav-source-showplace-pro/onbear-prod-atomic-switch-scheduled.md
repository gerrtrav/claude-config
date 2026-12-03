---
name: onbear-prod-atomic-switch-scheduled
description: onbear prod on atomic deploys since 2026-11-23 (OBE-13 Done); release = tag release-YYYY.MM.DD + push to prod; Jaron DeWit is the business contact
metadata:
  type: project
---

Onbearing Entry (onbear, repo ~/source/onbear) is on atomic deploys on both servers: test since 2026-11-19 (OBE-15), production since 2026-11-23 (OBE-13, Done). Both use the php8.5-fpm-onbear pool; `optimize` stays off (admin/users route built from User::get()).

Release to prod: `git tag release-YYYY.MM.DD master && git push prod master release-YYYY.MM.DD` (first was release-2026.11.23). switch-to-atomic.sh and anything with sudo must run in the user's own terminal — `!` can't answer prompts or sudo.

Jaron DeWit is the business contact for onbear production changes (confirmed by Jeremy Fischer 2026-11-19); he's emailed before prod changes, his users report errors to the Help Desk.

**Why:** Avoid re-asking who to notify and how to release.
**How to apply:** Future onbear prod changes → notify Jaron, release by tag.
