---
name: dms-2027-staging-year-and-prod-flag
description: SPPRO-5399 left staging DMS on program year 2027; prod flag must go on by 2027-01-01
metadata:
  node_type: memory
  type: project
  originSessionId: f30f5e6d-2fad-4acb-a16a-c60be942a766
  modified: 2026-12-08T21:19:24.988Z
---

SPPRO-5399 (DMS 2027: all 2% dealers can request every category) went to Ready for QA on 2026-11-25.

- Staging shared .env: `DMS_CURRRENT_PROGRAM_YEAR` changed 2026 → 2027 (user chose this so QA could test the picker) and `FEATURE_DMS_ALL_CATEGORIES_ENABLED=true` added. Backup: `prodev:~/env.bak-20261125-SPPRO-5399`. Switch the year back after QA unless the 2027 rollover makes it moot.
- Round 2 (2026-11-30): QA bounced it (banner notes + no 2027 balance). Fixed banners (a13000108), back to Ready for QA. Staging changes: `DMS_ENROLLMENT_END_DATE` 2026-11-30 → 2026-12-15 (backup `prodev:~/env.bak-20261130-SPPRO-5399`); test rows: sppro.dms_enrollments id 5964 (AL5558, 2026, option 1) and dms.dms_transactions ids 18094/18095 (balance loads dated 2027-01-01, $5,000, AL5558/CA4932, notes "QA test data for SPPRO-5399"). Remove these after QA if no longer wanted. Why it's needed: the dashboard uses the calendar year for enrollment, but `startingBalance` uses `DMS_CURRRENT_PROGRAM_YEAR`.
- Production: the flag stays off until the 2027 program launch (due 2027-01-01). Add `FEATURE_DMS_ALL_CATEGORIES_ENABLED=true` then `config:cache` + `queue:restart` (see [[production-config-cached]]).
- The enrollment FAQ is DB text now (SPPRO-5561), so it doesn't follow the flag. On 2026-12-08 the user chose to put the President's Club labels back in prod `dms_faqs` id 5 (the qualifying-expenses table): 12 rows (Billboards…Houzz, Photography) say "PRESIDENT'S CLUB DEALERS ONLY". When the prod flag goes on, those 12 must change back to "ALL DEALERS": ticket SPPRO-5565 (Hannah Gebauer, due 2027-01-01, under SPPRO-4905).
- Hannah Gebauer confirmed reimbursement rates (50/75/90%) don't change for 2027.

**Why:** both are open follow-ups that aren't visible in the code.
**How to apply:** mention when SPPRO-5399 passes QA or when preparing the 2027 DMS launch/release.
