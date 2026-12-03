---
name: catalog-2020-private-sppro-5264
description: SPPRO-5264 private 2020 catalogs: on prodev (f8919fd22) with folder moved + flag ON 11-17; origin pushed, Ready for QA; prod mv + flag still to do
metadata:
  type: project
---

SPPRO-5264 landed on local master 2026-11-17 (55a430ac0..f8919fd22), pushed to prodev and origin; Ready for QA 11-17 (QA comment 54670 has the prod steps). Staging done 11-17: user ran the sudo cp -al backup (shared/storage/app/2020Catalogs.bak-SPPRO-5264, deleted by me 11-17 at the user's request) + mv into shared/storage/app/private/resource_documents/2020Catalogs; I appended the flag to shared .env (backup ~/env.bak-SPPRO-5264) and queue:restart. Verified: old URLs 404, route 302s to login logged out, PDF 200 inline, zip Range 206, BL53 404. The staging dealer login fails on the bluestemdealers. host (driver timeout), so the Bluestem page links were checked only by tests. Flag `FEATURE_CATALOG_2020_PRIVATE_ENABLED` (single toggle, not user-scoped) switches the catalog folder to `CATALOG_2020_PRIVATE_DIRECTORY` (default `<RESOURCE_DOCUMENTS_ROOT>/2020Catalogs`) and the page links to `resources.catalog-2020.download`.

User decisions 11-17: ship PHP streaming (BinaryFileResponse) with optional `CATALOG_2020_ACCEL_REDIRECT_PREFIX` for nginx later; do NOT check for outside direct links, just break them.

**Why:** rollout is decoupled from deploy: deploy flag off → per server hard-link backup, `mv` 2020Catalogs into the private folder, flag on, config:cache, queue:restart.
**How to apply:** server steps are for the user to run; related [[resource-documents-private-plan]], [[catalog-2020-sharepoint-publish]], [[production-config-cached]].

2026-11-20: LIVE on prod. Shipped in release-261120; the user moved 2020Catalogs to <RESOURCE_DOCUMENTS_ROOT>/2020Catalogs (backup at backup-SPPRO-5264-2020Catalogs on the media volume), flag on, config cached, queues restarted. Verified old URL 404, route 302 to login. Delete the backup once dealers confirm downloads work.
