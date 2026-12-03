---
name: ec-admin-changes-in-both-repos
description: "Electronic Catalog admin changes go in BOTH the EC app (live) and SPPRO's unreleased EC admin; EC Jira project + ~/source/electronic-catalog"
metadata:
  node_type: memory
  type: project
  originSessionId: 8703220c-7f17-48c4-9846-63374523d514
  modified: 2026-11-23T13:27:04.880Z
---

The Electronic Catalog admin that staff use is still the separate EC app (`~/source/electronic-catalog`, branch `develop`, Jira project **EC**). The copy of the admin inside showplace-pro (`app/Http/Livewire/ElectronicCatalog/`) isn't released yet. So any EC admin change has to be made in both places: an EC ticket for the live app plus an SPPRO mirror ticket. The EC app owns the shared `electronic_catalog` DB migrations, and SPPRO mirrors them guarded with `Schema::hasColumn`.

**Why:** The user said this on 2026-11-23 while SPPRO-5372 (stage EC content before launch) was being set up: "we are not yet ready to release the admin in sppro".

**How to apply:** When planning or ticketing EC admin work, create EC-project issues (priorities are plain Highest/High/Medium/Low/Lowest, sub-task type is `Sub-task`) and link them "Relates" to the SPPRO mirror. Example: EC-65 ↔ SPPRO-5373 under epic SPPRO-5372. See [[sppro-update-type-required]].
