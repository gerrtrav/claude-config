---
name: dms-submission-details-sppro-5437
description: SPPRO-5437 in QA (2026-12-03); DmsSubmissionDetailsFeature on in staging only; voucher audits unflagged
metadata:
  node_type: memory
  type: project
  originSessionId: fa18d167-3008-4192-82ad-6171c64c6400
  modified: 2026-12-03T18:33:36.618Z
---

SPPRO-5437 (DMS submission details eye icon) was landed on master and pushed to origin and prodev on 2026-12-03, then sent to Ready for QA; TT-981 closed.

- `FEATURE_DMS_SUBMISSION_DETAILS_ENABLED=true` was added to the staging shared .env (backup `~/env.bak-20261203-SPPRO-5437` on prodev). Production has no line, so the feature is off there until someone adds it after QA passes.
- Not flagged, live with the next release: voucher apply/change/remove quote audits (`voucher_applied`, `voucher_amount_changed`) and the wider `viewFiles` access (View Dms Request permissions open files).
- Vouchers applied before that release show "Not recorded" (user's choice).
- Customer Service Administrator has no DMS permissions in prod; the user said not to grant any (CR = Customer Service role).

**Why:** the prod flag must be turned on when this releases, and the audit history only starts with the release.
**How to apply:** at the release that includes a9a656981, offer to add the prod flag line (see [[production-config-cached]]); see [[prod-flags-release-261201]] for the flags pattern.
