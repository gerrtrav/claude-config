---
name: staging-pro-api-differs-from-submodule
description: "Staging pro-api (/var/www/pro on prodev, not git, owned jaylee) runs Jay's develop and can differ from resources/pro-api; md5-compare files before trusting the submodule"
metadata:
  node_type: memory
  type: project
  originSessionId: 4afd2fe3-78ac-4162-9892-6538498682db
  modified: 2026-11-17T14:25:25.943Z
---

Staging's pro-api lives at `/var/www/pro/2020/...` on `prodev` (not a git checkout, files owned by jaylee, copied by hand). It runs Jay's `origin/develop`, which can be ahead of the `resources/pro-api` submodule (`docker-changes`). Prod's `/var/www/pro` on `proprod` is separate and usually older.

**Why:** SPPRO-5296 (2026-11-17) failed QA on staging. The app fix relied on `proPricingMD.php` clearing `oliconfig` with `!=`, but Jay's develop commit 33877bd1 (species SKU validation, SPPRO-5191 work, on staging since 11-11) changed it to `= 'Metal Doors Must Be Configured.'`, so "Missing Metal Door …" messages never clear. The submodule and prod still had `!=`.

**How to apply:** When a pro-api-backed fix behaves differently on staging, run `md5sum` on the relevant files locally vs `ssh prodev /var/www/pro/2020/<file>`, and `git fetch` in the submodule to diff against `origin/develop`. Never edit pro-api; send the fix to Jay. Related: [[species-check-pending-api]], [[update-pro-api-submodule-script]].

SPPRO-5320 (2026-11-17): every Save and Continue on staging showed "couldn't reach our ordering system" (globalsExit response null in 0.1s). Cause: Jay's develop commit aad4435c, copied to staging at 11:19, had a PHP parse error (`)y;` in proPricing.php returnSkuValidate). First check for this: `ssh prodev 'php -l /var/www/pro/2020/includes/<file>'` on files changed today (`find /var/www/pro -newermt <date>`).
