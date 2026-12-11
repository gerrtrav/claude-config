---
name: dms-submission-details-sppro-5437
description: SPPRO-5437 back in QA 2026-12-07 after Per Page fix (2026-12-03 first QA); DmsSubmissionDetailsFeature on in staging only; voucher audits unflagged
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
- 2026-12-07: Sawyer passed all roles (comment 12/4) but asked why Pending vouchers weren't in DMS History; answered (only submitted orders list there, not invoiced) and told him to submit the quote to test Applied by / Amount changed by. TT-1000 (second mirror) closed.
- 2026-12-07 (second QA round, ticket went to Problem): fixed DMS History Per Page "All" divide-by-zero on an empty year (c22ec728c; shared pagination footer now hides "All" at 0 rows) and added a net-vs-list note to the Apply DMS window (515fe0e9e). Both pushed to origin + prodev; ticket back to Ready for QA via "QA Test Again" (801). Header Pending staying $0 for 1% vouchers is existing behavior (voucher saved as Approved on apply); user chose explain-only, no change.
- Customer Service Administrator has no DMS permissions in prod; the user said not to grant any (CR = Customer Service role).

**Why:** the prod flag must be turned on when this releases, and the audit history only starts with the release.
**How to apply:** at the release that includes a9a656981, offer to add the prod flag line (see [[production-config-cached]]); see [[prod-flags-release-261201]] for the flags pattern.
