---
name: qualityaudit-php85-prod-pending
description: Quality Audit on PHP 8.5 + atomic deploys on test and prod (prod since 2026-11-24, release-2026.11.24)
metadata:
  type: project
---

Quality Audit (~/source/qualityaudit) runs on PHP 8.5 with atomic deploys on both servers. Test switched first. Prod (`app`) switched on 2026-11-24 (QA-46):
- Settings: `php=php8.5 atomic=true optimize=true` (deploy-hooks f9437a3).
- First release: `release-2026.11.24` (047ad4b).
- nginx uses `php8.5-fpm-qualityaudit.sock`; the backup is `app:~/qualityaudit.conf.bak-20261124`.
- `00000000000000-pre-atomic` is still in releases/ and gets pruned later.

Release to prod: `git tag release-YYYY.MM.DD master && git push prod master release-YYYY.MM.DD`.

The login form is at `/`; `/login` is POST-only, so a 405 there is normal.

A Frontier ODBC conversion error (CWBNL0107) was logged on 2026-11-23, before the switch, while prod was still on 8.2. See [[frontier-odbc-php85-ccsid]] if conversion errors show up again.

**Why:** avoid re-checking whether the prod switch is still pending.
**How to apply:** treat Quality Audit prod like onbear: release by tag, roll back by repointing the symlink. Related: [[onbear-prod-atomic-switch-scheduled]], [[server-sudo-changes-shad]].
