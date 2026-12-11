---
name: unsubscribe-tracking-sppro-4249
description: SPPRO-4249 unsubscribe date/source columns on staging (flag on); prod flag needs turning on after next release
metadata:
  type: project
---

On 2026-12-08 SPPRO-4249 (Marketing picked Mayas's option 2) landed as 9e6f5cee0: `user_profiles.marketing_email_unsubscribed_at` and `marketing_email_unsubscribe_source` (`Profile Page`/`Email Link`), behind single toggle `FEATURE_MARKETING_UNSUBSCRIBE_TRACKING_ENABLED`. Pushed to origin and prodev; staging .env flag on (backup prodev:~/env.bak-SPPRO-4249). Jira comment told Mayas so the ticket goes back to Lane to map the fields.

**Why:** nothing is recorded until the flag is on, so every day the prod flag stays off loses real unsubscribe dates.
**How to apply:** after the next full prod release, offer to turn the flag on in prod right away (see [[prod-flags-release-261201]]). The ticket is a Sub-task; Lane does the mapping, so don't move it to QA/Done without asking.

2026-12-09: columns reached prod in release-261209; prod flag still OFF (user chose to leave it off). Mapping comment 56335 posted for Lane Smit (accountId 60999bef2009f10068024b69), promising a follow-up comment when the prod flag goes on. When the user turns it on, post that follow-up on SPPRO-4249.
