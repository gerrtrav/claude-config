---
name: document-upload-test-deploy-hold
description: "Document Upload test site runs main (Laravel 13) since 2026-10-28; DU-13 is Done and its branch has nothing main still needs"
metadata:
  node_type: memory
  type: project
  originSessionId: c19e1e93-1de0-4488-a49b-31048cb24a2c
  modified: 2026-12-01T14:28:52.290Z
---

Since 2026-10-28 the Document Upload test site (swp-app-nginx-test, `test` remote, DU-16 push-to-deploy) runs `main` (Laravel 13, PHP 8.5, Vite), per the DU-16 ticket. The earlier rule "don't push main to test until DU-13 is merged" no longer applies.

DU-13 is Done in Jira. Checked 2026-12-01: the only commits on `feature/DU-13-new-field-for-webdocs-document-upl` that aren't in `main` are a Laravel 11 upgrade and a PHP 8.5 upgrade that was later reverted (`20f645f`..`4e33cfb`). `main` is already past both, so nothing from that branch needs merging. Don't raise DU-13 as open work.

**How to apply:** check `/srv/git/documentupload.git/DEPLOYED` before pushing to test.
