---
name: production-config-cached
description: "Prod config cached since 2026-11-10; .env edits need config:cache + queue:restart; since 2026-11-12 showplace-pro-activate caches and checks it as www-data on each release"
metadata:
  node_type: memory
  type: project
  originSessionId: 04be8bd2-d78c-4784-9025-39f8be2a6c8f
  modified: 2026-11-12T13:57:59.701Z
---

On 2026-11-10 the user said prod config should be cached; I ran `php8.2 artisan config:cache` as travisgerry in /var/www/showplace_pro on proprod (bootstrap/cache is setgid www-data, file readable by www-data). Cache store is memcached, so artisan as travisgerry leaves no file-cache permission problems. The only env() outside config/ is the unused ExternalApiUserProvider.

Since 2026-11-12 08:38, proprod's /usr/local/sbin/showplace-pro-activate runs `config:cache` as www-data and checks that `config:show app.env` loads before migrating or switching. It aborts with "NOT activated" otherwise, so releases and rollbacks come up cached (first used for release-261112-2). Hand-run config:cache after a .env edit is still needed.

**Never put `umask 077` (or any restrictive umask) in the same shell as `config:cache`.** On 2026-11-12 a flag-flip command I gave the user did `umask 077` for the .env backup, so config.php came out mode 600, www-data couldn't read it, and prod returned 500 (about 07:57 until the user ran chmod 664). After any config:cache, check that config.php is `-rw-rw-r--` and the site returns 200. Also `cp -p` keeps the source's mode, so umask doesn't protect a .env backup anyway: chmod 600 it explicitly.

**How to apply:** after any proprod shared .env edit run `config:cache` then `queue:restart`. After a release, `ls bootstrap/cache/config.php` should show www-data:www-data 664. Editing proprod shared .env over ssh worked directly on 2026-11-10 (user asked explicitly), unlike the block in [[prodev-hook-edit-blocked]]. Related: [[deploy-scripts-locations]], [[quote-switching-permissions-flag]].
