---
name: ec-internal-means-internal-tables
description: "In the Electronic Catalog, \"internal\" notes/images = the internal_* tables, not all images or links"
metadata:
  node_type: memory
  type: feedback
  originSessionId: b091c1ca-39df-439f-a374-02f9693be01b
  modified: 2026-11-24T15:47:42.879Z
---

When the user says to leave out "internal notes, links, or images" from an EC export or page, they mean the content in the `internal_*` tables (`internal_notes`, `internal_sections_note`, `internal_images`, `internal_sections_images`, `internal_note_types`). Regular `section_notes`, `images` and links in note text stay in.

**Why:** On SPPRO-5367 (2026-11-24) I read it as "no images or links at all", blanked the Image/Chart columns and stripped hyperlinks from notes; the user said "nope… tables prefixed with internal_ … should be excluded".

**How to apply:** Exclude by source table, and pin it with a test that seeds `internal_*` rows. Also on that ticket: don't derive codes from `catalogs.part_prefix`; take items from the section's linked parts (`part_section`) and mods (`mod_section`).
