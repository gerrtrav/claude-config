---
name: ec-lookup-only-cutover-plan
description: "EC editing moves to SPPRO via the SPPRO-5410 section page (plan docs/SPPRO-5410-plan.md); EC app code not changed; EC-20 lookup-only is separate"
metadata:
  type: project
---

Planned 2026-12-03: the Electronic Catalog app becomes lookup-only (EC-20: EC-80..99, separate track). Catalog editing and the `electronic_catalog` migrations move to SPPRO (epic SPPRO-3889; cutover tickets SPPRO-5440..5455).

Changed 2026-12-03 (later the same day): the cutover is now built on the **SPPRO-5410** one-page-per-section rebuild, not the current per-table admin. The items SPPRO-5410 listed as out of scope (Part Notes, part images, Door Style Exceptions, internal images/links/notes/types, Note Releases, section release dates) move **into** the new page. This plan makes no EC app changes; EC editing ends (EC-20 track) **before** the build starts, so staff edit in the current SPPRO forms until the new page ships (schema ownership + reindexing ship first, Phase 0). Reuse the existing `Edit Configuration Items` check: no new permission and no prod permission changes. EC app has no scheduled jobs. Mockup v2 (`EC-Section-Page-Mockup-v2.html`, grouped Browse menu + sidebar for 23 lists, Internal card, part notes/images, exceptions, release dates) attached to SPPRO-5410 on 2026-12-03. Sawyer reviewed; **v3** (section note release date as a calendar icon) attached 2026-12-07 and is now the spec (description, plan and a comment to Sawyer updated). Mockup source is only on Jira (and the user's Downloads); download the attachment to edit it. The user decided (2026-12-07) the header's section Release/Unpublish date fields stay full date inputs; only note rows use the icon. TT-994 (mirror of SPPRO-5410) moved to Done after Sawyer's mockup round. Plan: `docs/SPPRO-5410-plan.md` in showplace-pro. Jira updated 2026-12-03: new tasks SPPRO-5456 (part library/notes/images), 5457 (Internal card), 5458 (release dates + Note Releases), sub-tasks 5459–5467; 5441/5447/5448 reworded as parity check; 5452 closed; 5453/5454 are Phase 0.

**How to apply:** Until the cutover ships, [[ec-admin-changes-in-both-repos]] still holds. After it, schema changes and admin edits go in SPPRO only, and SPPRO is the only Typesense indexer.
