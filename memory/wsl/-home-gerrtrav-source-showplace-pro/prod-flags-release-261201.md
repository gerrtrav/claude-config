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

release-261208 (full release, live 2026-12-08 10:23, includes merge -s ours release-261207): at the user's request turned on in prod FEATURE_DMS_SUBMISSION_DETAILS_ENABLED (5437), FEATURE_LINE_ITEM_QUANTITY_DEBOUNCE_ENABLED (5067), FEATURE_STICKY_FOOTER_ENABLED (5260), FEATURE_DMS_APPROVAL_REDESIGN_ENABLED (3548); backup `proprod:~/env.bak-release-261208-flags`. Offered but NOT turned on: shipping contact fields/prompt (5429/5428), quote sharing, PO Box block, address autocomplete (GOOGLE_MAPS_BROWSER_KEY copied from staging to prod 2026-12-08, backup `proprod:~/env.bak-google-maps-key`; flag still off; referrer restriction in Google Cloud may need showplacepro.biz). SPPRO-5425 shipped untested (user: admin-only screen); don't ec-sync prod until EC-79 is on EC prod.

release-261209 (full, live 2026-12-09 06:28): at the user's request turned on FEATURE_QUEUED_PASSWORD_RESET_ENABLED (SPPRO-5304; was explicit false) only; backup `proprod:~/env.bak-release-261209-queued-password-reset`. Offered but left OFF: shipping contact fields/prompt (5429/5428), species check (5193, needs prod itemcomments SQL), quote sharing, address autocomplete/PO Box.

2026-12-10: at the user's request added FEATURE_DMS_EVERGREEN_IMPORTANT_DATES_ENABLED=true to prod's shared .env (SPPRO-3548 follow-up, commit ce80cdfe4), before any release contained that commit; backup `proprod:~/env.bak-20261210-SPPRO-3548`; config recached + queue:restart. It does nothing until a release with ce80cdfe4 (and its config/features.php key) is live; after that release's config:cache, check `bootstrap/cache/config.php` shows the key as true. FEATURE_DMS_APPROVAL_REDESIGN_ENABLED was already true.

2026-12-10: at the user's request added FEATURE_QUOTE_READ_ONLY_OPEN_ENABLED=true (all users) to prod's shared .env (backup `proprod:~/.env.backup-20261210-150911`). My `sudo -u www-data` needs a password, so the user ran `config:cache` themselves; cache confirmed true at 15:10. (The `sg www-data` recache above may work without sudo — try it first next time.)

2026-12-10 15:51: at the user's request (Jay OK'd on the ticket, comment 56614) added FEATURE_METAL_DOOR_REPRICE_ENABLED=true (SPPRO-5296) to prod's shared .env; backup `proprod:~/env.bak-20261210-SPPRO-5296`. The `sg www-data` recache + queue:restart worked without sudo; config.php 664, cache shows true, /login 200.
