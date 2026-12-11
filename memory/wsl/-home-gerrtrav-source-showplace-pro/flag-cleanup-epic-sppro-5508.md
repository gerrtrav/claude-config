---
name: flag-cleanup-epic-sppro-5508
description: SPPRO-5508 epic removes flags fully on in prod; which flags the user chose to keep as permanent switches
metadata:
  node_type: memory
  type: project
  originSessionId: b109a7d4-2a73-435c-b65c-c51c30b70b1c
  modified: 2026-12-07T16:38:19.939Z
---

Epic SPPRO-5508 (created 2026-12-07, assigned to the user) removes the 41 feature flags that were on for all users in prod at release-261207. Tasks SPPRO-5509..5514, one sub-task per flag (SPPRO-5515..5555). Related links: SPPRO-5187, 4939, 4973, 4844.

The user chose to **keep as permanent on/off switches** (do not remove): LineLog, PublicP3OrderFiles, OrderFileServing, `feature_scheduler_background_tasks_enabled`, LegacyAssetsThroughApp, LegacyNewUserRedirect, LegacyDealerFeed. Flags turned on 2026-12-01 were included on purpose.

2026-12-10: legacy retirement finished, so the user moved the four legacy flags into the epic: Task SPPRO-5577 (sub-tasks 5578 OrderFileServing, 5579 LegacyAssetsThroughApp + API_IMAGES_PATH, 5580 LegacyNewUserRedirect, 5581 LegacyDealerFeed). Still kept as switches: LineLog, PublicP3OrderFiles, scheduler background tasks. Epic description updated 12-10 to match.

**Why:** these act as kill switches, or legacy retirement isn't finished ([[legacy-site-retirement]]).
**How to apply:** when working the epic or a later flag cleanup, leave those switches alone; after each release, remove the matching FEATURE_* lines from the prodev/proprod .env (see [[production-config-cached]]).

How to check which flags are on in prod (read-only): on proprod, `php8.5 -r` that requires `vendor/autoload.php` and then `bootstrap/cache/config.php`, and print `$c["features"]`. Flags that resolve from `app.env` or a role (ElectronicCatalog, RoleAssignmentEnhancements, ...) aren't in that list.
