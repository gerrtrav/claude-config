---
name: confluence-tech-docs-lean-pass
description: "Showplace Pro technical docs in Confluence (SHOPRO): page ids, ~/schema-export, lessons; lean pass and deeper dive both done (2026-11-03)"
metadata:
  node_type: memory
  type: project
  originSessionId: 3bdc5363-056a-485d-adb9-2aef797e167b
  modified: 2026-12-10T16:10:56.310Z
---

The lean pass (2026-10-27/28) and the 6-session deeper dive (finished 2026-11-03) are both done. Pages are kept current per [[confluence-update-tech-docs-on-feature-change]]; the repo copy is in `docs/confluence/` ([[confluence-docs-repo-sync]]). The problems found were filed as SPPRO bugs (5182–5188, 5199–5207, 5216–5220, 5229–5234, 5255, 5256).

Space: cloudId 1a029e5d-adb5-44de-af2d-72c337978d83, spaceId 2195458 (URL key SHOPRO, CQL key SHO). Parent page "Showplace Pro Technical Documentation" 681377793 ([[confluence-showplace-pro-folder]]).

Page ids (children of 681377793 unless noted):
- Overview: Architecture Overview 681410561, Tech Stack 681181186, Local Development Setup 681443329, Repository Layout 681476097, Glossary 689242115; deploy pages 641073153 / 667549699; Fail2Ban 643072003.
- Quotes and Orders 681771009 → Quote Lifecycle End to End 688914437 (→ Building and Pricing 689045531, Scheduling and Submitting 689111105, Order Change Uploads 689668097), Rep Approvals 689733670, Acknowledgement Email Recipients 692879378.
- Auth, Users and Permissions 680984578 → Registration and User Profiles 692813832, Navigation Menus 691306521, Roles and Permissions Matrix 695402498.
- Admin 681246732 → Ship-Week Capacity Administration 689733651, Address Book / Dealer Holds / Order Processing 691994639.
- Reports 681803777, Config Area 681836545, Electronic Catalog 681869313, DMS 689733634, Delivery Schedule 689766401, Display Signs 689733686, Marketing (alerts, promotions, intro samples, resources) 692879361, Message Center / Warranty / Feedback 692027406.
- Integrations 682852355 → Frontier 682983429, Documents and Change Uploads 682885124, Email and SMS 683343878.
- Operations: Queues, Workers and Scheduler 683606025, Feature Flags 683376643, Runbooks 688979972 (8 children: deploy/rollback, queue backlog, failed jobs, Graph mail, scheduler, Frontier/pro-api down, Typesense reindex, staging permission errors).
- Data Model 683638788 → 7 domain pages, incl. Unused and Legacy Tables 693272608.
- Reference: Configuration Reference 695664641, Testing Guide 695173125, Services Index 695238659.

Production schema export: `~/schema-export` (exported 2026-10-27 with the read-only login, [[production-readonly-db]]): `sppro.sql`, `electronic_catalog.sql`, `dms.sql` (no data), `columns.tsv`, `foreign_keys.tsv` (only 61 FKs, so relationships come from the models). Use it instead of querying prod; re-export only if migrations have shipped since (zsh: pass dump options as an array).

**How to apply:** verify claims against code before publishing; every page gets an "In plain language" section ([[jira-ticket-plain-language-section]]); no real dealer/customer data. Other sessions edit these pages too, so check the page version before overwriting. Write cross-links only after sibling page ids exist. On big pages, reading the whole page to get data-local-id for `edits` costs more than it saves.
