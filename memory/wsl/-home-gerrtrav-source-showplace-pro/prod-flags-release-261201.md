---
name: prod-flags-release-261201
description: Flags turned on in prod after release-261201 (2026-12-01); read-only open internal only; impersonation permission created, flag still off
metadata:
  node_type: memory
  type: project
  originSessionId: 04be8bd2-d78c-4784-9025-39f8be2a6c8f
  modified: 2026-12-01T15:49:18.286Z
---

After release-261201 (live 2026-12-01 09:42, Jira version 10234), the user had me turn on QA'd flags in prod's shared .env (backup `proprod:~/env.bak-release-261201-flags`):
PASSWORD_REVEAL_BUTTON, ACCOUNTING_ONLY_FENCE, QUEUED_SEARCH_TRACKING_EXPORT, DISPLAY_SIGN_PERMISSION, and QUOTE_READ_ONLY_OPEN_**INTERNAL** only (user changed the all-users one to internal-only).

Not turned on:
- EXCLUDED_DEALERS_USE_DMS: the user said leave it off; prod has it as an explicit `false`.
- IMPERSONATION: flag turned ON 2026-12-01 (line added after the read-only-open line; backup `proprod:~/env.bak-release-261201-impersonation`). On 2026-12-01 the user ran a bootstrap script that created the `impersonate users` permission (id 253, guard web) and gave it to Super Administrator. `impersonate users with quote editing` was then created the same way (id 254, Super Administrator only). If the permission is missing, `UserPolicy::impersonate` uses `checkPermissionTo`, which refuses; it doesn't throw.

Recache that worked: `cd /var/www/showplace_pro && sg www-data -c "umask 002; /usr/bin/php8.5 artisan config:cache"`, then `queue:restart` the same way. Check that config.php is 664 and `/login` returns 200. `config:show` printed nothing through `sg`; grep `bootstrap/cache/config.php` to see the values instead. See [[production-config-cached]], [[sppro-5232-flags-wait-for-4180]], [[dms-2027-staging-year-and-prod-flag]].
