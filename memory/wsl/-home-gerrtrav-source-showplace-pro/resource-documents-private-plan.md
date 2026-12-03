---
name: resource-documents-private-plan
description: "SPPRO-5249 shipped in release-261120 (2026-11-20) WITHOUT the pre-activation prod steps; prod folder/env/move still pending (comment 54403); release 2 removes public/ fallback"
metadata:
  type: project
---

SPPRO-5249 (resource documents → private storage). Plan: comment 53607 (2026-11-04). Release 1 landed on master 2026-11-12 (bb2a871bb, 75ad3b324, 7d24df255), pushed to prodev (deployed release-20261112-101026-7d24df255), pushed to origin later that day. Staging move run by the user 11-12 (27 moved, 373 orphans, 122 rows missing because staging lacks their files); verified old URLs 404 and dealer downloads 200. QA instructions = comment 54407; moved to Ready for QA (491) on the user's explicit request after the classifier blocked an unasked attempt. Comment 54403 holds the exact server commands.

2026-11-20: shipped to prod in release-261120 but the pre-activation steps were missed (no private folder, no RESOURCE_DOCUMENTS_ROOT, 154/154 rows still public/; downloads OK via fallback). Remaining: steps 1-3 now, then config:cache + queue:restart, then the move commands. A pre-release check should have caught this: before tagging, grep shipped tickets' comments for "before activating".

Original next steps, in order: before the prod release the user creates the private folder on the volume, takes the hard-link backup and adds `RESOURCE_DOCUMENTS_ROOT` to prod shared .env (BEFORE activation, so prod never uploads into the default folder); then runs the command on prod. Release 2 (after every prod row moved): remove the `public/` fallback in `ResourceDocument::isOnPublicDisk()/fileDisk()/filePath()`.

Code shape: disk `resource_documents` in config/filesystems.php (env read there, not showplace.php: config can't read config while loading). Prod facts: 154 rows, 65 at the top of the folder (become empty path_to_file), none in 2020Catalogs, no shared files. Deleting a document still leaves its file (not in scope).

User decisions (unchanged): keep the Linode volume; quarantine orphans in `_orphans/`, never delete; the user checks access logs/legacy docroot and runs sudo steps; 2020 catalogs → SPPRO-5264.

**Why:** the user wants the plan followed step by step with server steps in their hands.
**How to apply:** for QA or prod, check that staging's move has run first, and push origin before prod. Related: [[catalog-2020-sharepoint-publish]], [[server-sudo-changes-shad]], [[production-config-cached]].

2026-11-20 later: the user did the prod steps after all (07:09-07:10); move ran, 0 rows public/, 64 empty paths. Next: release 2 (remove public/ fallback).
