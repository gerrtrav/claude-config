---
name: cso-production-server
description: "Color Select Ordering prod = ssh alias `app` (swp-nginx-prod); atomic release folders since 2026-11-12, deploy by pushing a release-YYMMDD tag to the `prod` remote; nginx on php8.5-fpm-colorselectordering pool"
metadata:
  node_type: memory
  type: reference
  originSessionId: 7e51d825-d974-4655-8a44-6366a8b6fbc0
  modified: 2026-11-12T22:07:35.742Z
---

Color Select Ordering (repo ~/source/colorselectordering, Jira CSO) runs in production on ssh alias `app`
(swp-nginx-prod, 192.168.127.85, user travisgerry; sudo needs a password except the chown rules and
`(www-data) NOPASSWD: /usr/bin/php8.5`). Site colorselectordering.app.showplacewood.com via
/etc/nginx/sites-available/colorselect.conf. The server hosts many other internal apps under /var/www.

Since 2026-11-12 (CSO-25 release) it deploys atomically through the shared deploy-hooks repo
(~/source/deploy-hooks, `post-receive-prod` + `deploy-lib.sh`, settings in servers/prod.conf):
`/var/www/colorselectordering` is a symlink into `/var/www/colorselectordering-deploy/releases/`,
`shared/` holds .env and storage, `00000000000000-pre-atomic` is the pre-switch copy (old Laravel 10 code).
Release with `git tag -a release-YYMMDD master && git push origin master <tag> && git push prod master <tag>`
(remote `prod` = app:/srv/git/colorselectordering.git). First release: release-261112 (3bcae77, Laravel 11).
nginx switched from the shared php8.2-fpm.sock to php8.5-fpm-colorselectordering.sock the same day
(backup colorselect.conf.bak-CSO-25 in sites-available). The test server is the same setup (CSO-16).

Gotchas:
- switch-to-atomic.sh and any sudo command must be run by the user in their own terminal; the `!`
  prefix has no TTY so sudo can't prompt.
- `migrate:status` shows 9 old 2020-2023 migrations as Pending: those objects were created outside
  migrations. Don't run `migrate` to "fix" it; the hook doesn't migrate anyway.
- Run artisan from `/` as www-data: `cd / && sudo -n -u www-data php8.5 /var/www/colorselectordering/artisan ...`.
- Since the Laravel 11 release the shared laravel log is empty: LdapRecord-Laravel v3 reads `ldap.logging.enabled`,
  but config/ldap.php still has scalar `'logging' => env('LDAP_LOGGING', true)`, so LDAP bind/search INFO lines stopped.
  Sign-ins work; empty logs ≠ no traffic (check nginx access.log for colorselect). Noted on CSO-27 2026-11-17; not fixed yet.
