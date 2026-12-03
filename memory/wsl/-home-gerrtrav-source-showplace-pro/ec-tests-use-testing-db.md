---
name: ec-tests-use-testing-db
description: EC app tests (RefreshDatabase) run against electronic_catalog_testing (tracked .env.testing names it since 2026-11-23, but its host/login are broken: use the sail exec override)
metadata:
  node_type: memory
  type: project
  originSessionId: 080d94c2-12e6-4ac2-8e7d-08d54d4f4132
  modified: 2026-11-23T20:50:17.656Z
---

The electronic-catalog repo's tracked `.env.testing` has `DB_HOST=localhost` and a login that doesn't exist in Sail, so plain `sail artisan test` fails to connect. Since 2026-11-23 (commit 716c853, at the user's request) it names `electronic_catalog_testing`; before that it named the dev catalog `electronic_catalog`, which `RefreshDatabase` would have wiped.

Run EC tests against the separate `electronic_catalog_testing` DB in the EC MariaDB container, reusing the dev `.env` login read inside the container (never printed):

`./vendor/bin/sail exec -u sail laravel.test sh -c 'set -a; eval "$(grep -E "^DB_(USERNAME|PASSWORD)=" .env)"; set +a; DB_HOST=mariadb DB_DATABASE=electronic_catalog_testing php artisan test <paths>'`

**Why:** found 2026-11-23 on EC-65; a side agent flagged the wipe risk. The user then had `.env.testing` pointed at `electronic_catalog_testing`.

**How to apply:** Use the command above for any EC test run; don't "fix" `.env.testing` host/login, and never put the dev password in that tracked file. Pint in EC: run only on new files, since older files predate Pint and get reformatted wholesale. See [[ec-admin-changes-in-both-repos]].
