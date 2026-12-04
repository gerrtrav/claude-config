---
name: evo-export-numeric-sort-pending
description: SPPRO-5425 / EC-79 numeric catalog sort; on staging/EC test 2026-12-01; ec-sync from EC prod would wipe the imported numbers
metadata:
  node_type: memory
  type: project
  originSessionId: 664a1549-8353-4ddd-b0d5-901159087511
  modified: 2026-12-01T18:48:18.953Z
---

SPPRO-5425 (epic SPPRO-5366, TT-970 mirrors it) and EC-79 add a numeric catalog order:
- `sections.catalog_sort`
- `part_section.item_sort`
- `mod_section.item_sort`

It also adds the `ec:import-catalog-sort {file} --catalog= [--write]` command (SPPRO only), and the "Showplace Data" export now orders by these numbers. The user decided on **numeric only**: no Avatar page codes are stored.

**State on 2026-12-01:**
- SPPRO master is pushed to prodev and origin (12f3bc5ec, including the docs on running the import in the EC app).
- EC develop is pushed to origin and test (2657dfe, with the import command).
- EC-79 is in Ready for QA.
- Staging import ran with `--write` (EVO 453/4,277, Overlay 661/5,301; sheets in `~/catalog-sort/` on prodev). SPPRO-5425 is in Ready for QA (QA comment 55628 @Sawyer); TT-970 is Done.
- Two questions went to Jeremy (Avatar) as a reply-all with Sarah on it:
  - whether EasyCatalog treats these fields as numbers or text (zero-pad if text);
  - the order for repeated page slots, such as Overlay B0155.

**Sync risk:**
- `~/bin/ec-sync` does a full mysqldump of `electronic_catalog` from `app` (EC production) and loads it into the prodev/proprod copy.
- So any import written to SPPRO's copy is wiped by the next sync.
- Until EC-79 is on EC production, a sync also drops the new columns.
- Production order: deploy EC-79 to EC prod, run the import against EC prod's database (the source), then ec-sync.
- Decided 2026-12-01: the command was copied into the EC app (develop 2657dfe, pushed to origin and test). Production runs the EC app's copy on the EC prod server. Keep the two commands in step.

**2026-12-03 update:**
- Sawyer's QA bounced SPPRO-5425 (TT-976 mirrors this round). Fixes: restored `Part::$fillable`, and sections sharing a code are now one product group in the import and the export. SPPRO master 9ae1ee320 is pushed to prodev and origin; EC develop 583db41 is pushed to origin and test. Staging import was rerun (EVO 546/4,822, Overlay 701/5,519). Round-2 QA comment 55829 was posted, SPPRO-5425 is in Ready for QA, and TT-976 is Done.
- Jeremy answered: the sort fields are numeric, so no padding. Groups sharing a slot go top-left, bottom-left, top-right, bottom-right.
- 18 shared slots (11 EVO, 7 Overlay) were emailed to Sarah 2026-12-03 for the correct order. Sarah answered the same day; her order is recorded in SPPRO-5425 comment 55865 Applied on staging the same day by re-importing corrected sheets (`~/catalog-sort/{evo,overlay}-2026-12-03.xlsx` on prodev, also attached to SPPRO-5425); use these sheets for the production import in the EC app. FA.FAC isn't an EVO section on staging, so it gets no sort. Sarah confirmed (email 2026-12-03) the discontinuing item is Overlay A0125; recorded in SPPRO-5425 comment 55921. Removed the same day: its 10 rows taken out of `overlay-2026-12-03.xlsx` on prodev (old copy kept as `overlay-2026-12-03.before-a0125-removal.xlsx`; Jira attachment replaced), import rerun (Overlay 700/5,519), and section 6's catalog_sort set to NULL by hand. **The import never clears numbers**: on production, a section dropped from the sheet keeps any old sort unless it is NULLed too (EC prod has no earlier import, so this only matters on reruns).

Rules come from the 2026-11-24 Avatar meeting (transcript in Downloads, attached to SPPRO-5425).

**Why:** Avatar re-sorts the export by hand today. The meeting agreed the order should live in the Electronic Catalog.
**How to apply:** Don't run `ec-sync prodev` while staging QA depends on the imported numbers. Settle how the production import runs before release. See [[ec-sync]], [[ec-admin-changes-in-both-repos]], [[staging-ec-database-split]].
