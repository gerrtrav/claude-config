---
name: env-grep-exact-names
description: When reading a server .env, grep exact variable names, never a prefix like ^DMS_ that also matches *_PASSWORD
metadata:
  type: feedback
---

On 2026-11-30 (SPPRO-5407) `grep -E "^(DMS_|APP_TIMEZONE)"` on prodev's shared .env also matched `DMS_PASSWORD`, so the staging DMS DB password appeared in session output. I told the user, who may rotate it.

**Why:** org policy says secret values must never appear in chat or logs; prefixes like DMS_, DB_, MAIL_ and the *_HOST/_USERNAME/_PASSWORD connection groups mix settings with credentials.
**How to apply:** grep an explicit list of names (e.g. `^(DMS_ALLOW_REQUESTS|DMS_CURRRENT_PROGRAM_YEAR)=`), or pipe through `grep -viE "PASSWORD|SECRET|TOKEN|KEY"` when a prefix is unavoidable. Applies to prodev, proprod and any .env. Related: [[production-config-cached]].
