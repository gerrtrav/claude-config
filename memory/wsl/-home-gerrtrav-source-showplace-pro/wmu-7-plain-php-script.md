---
name: wmu-7-plain-php-script
description: "Webdocs Meta Updater is now a plain PHP 8.5 script (WMU-7, live on prod and origin 2026-11-19); runs only on prod via atomic deploy to /opt/webdocs-meta-updater/current; never push it to `test`"
metadata:
  node_type: memory
  type: project
  originSessionId: 553ab85d-748c-4c1e-8517-fdecb092c4af
  modified: 2026-11-19T15:38:43.639Z
---

On 2026-11-19, ~/source/webdocs-meta-updater moved from Laravel to a plain PHP 8.5 script (`bin/meta-updater`, `pdo_sqlsrv`, no runtime Composer packages). Jira: task WMU-7, with subtasks WMU-8 (script, Done), WMU-9 (server folder, `.env` and deploy hooks) and WMU-10 (checking the first production runs), WMU-11 (Shad: remove the old Laravel systemd timer `laravel-metadata-schedule.timer` and `/var/www/metadata`, add `webdocs-meta-updater.timer` twice daily 02:00/20:00 with ROW_COUNT=20000 until the backlog clears, then weekdays 20:00). Pushed to origin and released to prod (release-2026.11.19). The last Laravel commit is tagged `pre-plain-php` (f728a52). Tests run with `bin/php vendor/bin/phpunit` (the sail:8.5 image as a PHP runtime; no Sail).

**Why:** The Laravel 13 upgrade (WMU-6) is never deployed; the script replaced Laravel early, on 2026-11-19, instead of Dec 1.

**How to apply:**
- The script never runs on the test server (user, 2026-11-19). The test hook is unchanged, so never push this repo to `test`: it would reset the old Laravel copy in `/var/www/metadata` (see [[untracking-files-deletes-on-deploy]]).
- Prod hook installed 2026-11-19 (deploy-hooks prod.conf, atomic): `/opt/webdocs-meta-updater/{current,releases,shared/.env,shared/logs}`. Run as `sudo -u www-data php8.5 .../current/bin/meta-updater` (prod default php is 8.2).
- Deliberate differences from Laravel, expected in the dry-run comparison: grant type is read from `WEBDOCS_GRANT_TYPE` (Laravel read a key that didn't exist); Customer Service and AP use the newest invoice that has a number.
- The `dms_incorrect_titles` view definition still needs exporting into `sql/` (needs a read-only login).
- Runbook: `docs/RUNBOOK-WMU-7.md`.
- 2026-11-19: Laravel hadn't written a `logs` row since 2024-05-07 (backlog 59k AP, 1.44M CS). First live run started by hand at 10:41; updates confirmed sticking in WebDocs (~4 docs/s).
- 2026-11-19 12:38: user set prod ROW_COUNT=20000 (WMU-11 step done early); second live run started by hand. `--limit` can only lower ROW_COUNT. Read the prod .env line with `sg www-data -c "grep ^ROW_COUNT= ..."` (sudo -u www-data only allows php8.5).
