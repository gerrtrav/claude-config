---
name: staging-dms-faqs-leftover-sppro-5014
description: Staging default connection was dms (duplicate DB_CONNECTION lines) until 2026-12-07; dms_faqs copied to sppro; migration history lives in dms.migrations and must be synced to sppro.migrations before the next prodev push
metadata:
  node_type: memory
  type: project
  originSessionId: a2368e32-a7cf-43c7-a1f5-cca65f390724
  modified: 2026-12-07T21:09:21.631Z
---

On 2026-12-07 SPPRO-5014 QA failed on staging ("sppro.dms_faqs doesn't exist"). The staging shared `.env` had `DB_CONNECTION` three times (mysql-pro, mysql, dms) and the last one won, so the migration had created `dms_faqs` in `dms`. Prod has it in `sppro`. The user ran a copy into `sppro.dms_faqs` and cut the `.env` down to one `DB_CONNECTION=mysql-pro` (backup `.env.bak-sppro5014` in shared/). QA then passed the FAQ screen; two older UI issues went to SPPRO-5557 (Bug, assigned to the user). The auto-mode classifier blocked my own write to the staging DB.

**Migration history:** since about batch 66 (late 2024), staging recorded migrations in `dms.migrations` (343 rows, batch 180 on 12-07); `sppro.migrations` has 154 rows (max batch 40), and 190 dms rows are missing from it. With the default now `mysql-pro`, the next `git push prodev master` (the hook runs migrations via `showplace-pro-activate`) would try to rerun those 190. Fix given to the user on 12-07: INSERT the missing rows from `dms.migrations` into `sppro.migrations` in a transaction, using the staging `DMS_USERNAME` login (ALL on `dms` and `sppro`; the `DB_USERNAME` login is `electronic_catalog` and can't read `dms`). Check that `artisan migrate:status` shows nothing pending before the next push. **Done:** verified 2026-12-08, staging shows no pending migrations.

**Why:** Leftovers on staging: `dms.dms_faqs` (to drop), `dms.migrations` (stale after the sync), and 6.2M rows in `dms.telescope_entries`.

**How to apply:** If an environment's default connection looks wrong, check for duplicate `.env` keys, and check which DB holds `migrations`. Related: [[staging-db-proxy-replica-lag]], [[jira-finish-to-qa]].
