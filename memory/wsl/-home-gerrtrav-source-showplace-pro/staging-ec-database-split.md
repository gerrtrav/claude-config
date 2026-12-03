---
name: staging-ec-database-split
description: "Staging SPPRO reads electronic_catalog on 192.168.124.113, not EC staging's local DB; the user syncs EC changes across with their own sync utility"
metadata:
  node_type: memory
  type: project
  originSessionId: 8703220c-7f17-48c4-9846-63374523d514
  modified: 2026-11-23T14:37:20.051Z
---

On staging, the two apps use different `electronic_catalog` databases (checked 2026-11-23, SPPRO-5374):
- EC staging (`test` = swp-app-nginx-test, 192.168.127.100) writes `DB_HOST=localhost`.
- SPPRO staging (`prodev` = pro-staging) reads `DB_HOST=192.168.124.113`.

So catalog edits made in EC staging don't appear on SPPRO staging by themselves. The user pushes them to staging with their own sync utility; don't propose SQL writes for QA data unless asked.

**How to apply:** When QA on SPPRO staging depends on EC data (notes, sections, catalogs), remind the user to run their sync after the EC change, and check the SPPRO staging DB has the needed columns. See [[ec-admin-changes-in-both-repos]] and [[staging-db-proxy-replica-lag]].
