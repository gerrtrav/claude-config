---
name: prod-workers-fatal-config-cache-perms
description: "2026-11-12 all prod queue workers went FATAL (MFA emails stopped) because www-data couldn't read bootstrap/cache/config.php; restart needs the user's sudo in a real terminal"
metadata:
  node_type: memory
  type: project
  originSessionId: 20b09338-d7b7-4096-aec4-adeda8424150
  modified: 2026-11-12T14:32:08.459Z
---

On 2026-11-12, after release-261112 was activated (07:45), all 9 prod queue workers exited at 07:57 with status 255. The cause was `Permission denied` on `release-261112/bootstrap/cache/config.php`, followed by "Target class [config] does not exist". Supervisor marked them FATAL and stopped retrying. MFA emails (`SendEmailOTP`, mail queue), SMS OTPs and SaveGlobalsJob (both on the default queue) stopped. The file was rewritten as 664 at 08:05, but the workers stayed FATAL until the user ran `sudo supervisorctl start all` at 08:31. The backlog then drained with no failures.

**Why:** a config cache file www-data can't read silently kills every worker, while the website keeps working.

**How to apply:** if MFA or other mail stops on prod, check for `queue:work` processes (`ps`), `/var/log/supervisor/supervisord.log` for "FATAL", and the end of `storage/logs/worker-mail.log`. After any `config:cache` on proprod, confirm `bootstrap/cache/config.php` is group-readable by www-data. The auto-mode classifier blocks sudo supervisorctl, and `!` has no TTY for the sudo password, so the user must run `ssh -t proprod 'sudo supervisorctl start all'` in a separate terminal. Related: [[production-config-cached]], [[deploy-scripts-locations]].

Follow-ups: SPPRO-5301 (Done 11-12) set `startretries=100` on every worker (~84 min of BACKOFF before FATAL); it applies on each server's next deploy because activate runs `supervisorctl reread/update`. SPPRO-5302 (Parking Lot, not started) = queue-age alert via a scheduled command plus Nightwatch. The user installed the activate-script change (config:cache as www-data plus a load check) at 08:38 on 11-12. SPPRO-5302 shipped in release-261112-2 (09:02, Jira version 10228, with 5301): `queue:check-backlog` runs every minute and reports QueueBacklogException to Nightwatch. Staging has Nightwatch disabled (NIGHTWATCH_ENABLED=false), so the alert shows only in staging's laravel.log.
