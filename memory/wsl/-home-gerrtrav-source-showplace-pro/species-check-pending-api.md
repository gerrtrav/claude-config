---
name: species-check-pending-api
description: "Prod sppro.restrictions created EMPTY 12-11 (ITHD-4060); SPPRO-5193 (Problem: ECM96/120 itemcomments note removal, asked Jay 12-08) species check is merged and on staging but flag-off, waiting on Jay's pro-api skuValidate (SPPRO-5191); Confluence tech docs update deferred to go-live"
metadata:
  node_type: memory
  type: project
  originSessionId: 58497b83-e38e-4bae-a421-38cd790f9e90
  modified: 2026-11-02T22:22:23.305Z
---

SPPRO-5193 (epic SPPRO-5189, species exceptions for moldings and accessories; go-live 2026-11-30) was merged on 2026-11-02 (2e8f23f14..804a44f31) and pushed to origin and prodev. On staging, `FEATURE_SPECIES_CHECK_ENABLED` and `FEATURE_SPECIES_CHECK_INTERNAL_ENABLED` were appended to the shared .env as false (backup `prodev:~/env.bak-SPPRO-5193`). SPPRO-5193 stays In Progress, and its mirror TT-858 is in Waiting on Others. The API contract (`data[partsku]`, success/message) is in a comment on SPPRO-5191 for Jay. On 2026-11-04, at Jay's request, the element was renamed from `speciesCheck` to the generic `skuValidate` (af8c49fdb, on staging); class/flag names stayed SpeciesCheck*.

On 2026-11-10 the user set `FEATURE_SPECIES_CHECK_INTERNAL_ENABLED=true` on staging (backup `prodev:~/env.bak-SPPRO-5193-on`); all-users flag still false; SPPRO-5191 still In Progress then. Same day the user had SPPRO-5193 sent to Ready for QA ("Send to QA" 851, QA comment 54201 notes it depends on SPPRO-5191/5190, fails open until then); stayed assigned to the user; TT-858 then moved to Done (41) at the user's request. Later 2026-11-10 the user said Jay's side is done: staging pro-api `/var/www/pro/2020/jsonBase/orderEntry/skuValidate.php` (reads partsku via appkeycheck `extract($data)`, matches contract; queries sppro `restrictions` partsku/species, ~4.7k rows) ; QA comment 54201 edited to drop the dependency caveat. Remaining at go-live: all-users flag, prod .env, Confluence docs.


On 2026-11-17 Sawyer passed the check but moved the ticket to Problem to remove the hand-typed "Available in…" note from ECM96/ECM120. That note is data: `sppro.itemcomments` icid 1456, linked through `icparts` (prod icpid 15665/15666). icid 1460 is an unused copy. On 2026-12-08 comment 56239 mentioned Jay with SQL to delete the links and comments, asking whether he or we run it on staging. On prod, run it only when the all-users flag goes on. Both prod flags were still false on 12-08. At the user's request the SQL was run on staging on 2026-12-08: links and comment 1456 removed (staging had no 1460). Prod is still pending, for go-live. Same day: re-test comment 56262 for Sawyer, then Problem → "QA Test Again" (801) → Ready for QA.

**Why:** the pro-api endpoint (SPPRO-5191) and the exception table (SPPRO-5190) didn't exist yet. The user chose to build against the contract behind a flag, and to block parts only when they're added, not in search results.

**How to apply:** when SPPRO-5191 lands on staging, check it against the contract, turn on the internal switch on staging, browser-test, then send SPPRO-5193 to QA (see [[jira-finish-to-qa]]). The user said to wait until go-live before updating the Confluence technical docs page ([[confluence-update-tech-docs-on-feature-change]]); do it then.

2026-12-11 (ITHD-4060): Jay copied his develop proPricing.php/proPricingMD.php to prod pro-api on 12-10 15:50; `returnPrice()` now always calls `returnSkuValidate()` (reads `sppro.restrictions`), so with no table every SKU add on prod failed. The user created `sppro.restrictions` on prod by hand, **empty** (07:44:41; app DB login likely lacks CREATE), which stops the error and blocks nothing. Go-live = load staging's rows (4,726; drop junk species "No translation found for  Stone Green TM") — that turns on species blocking in pro-api for everyone regardless of our flags. Prod skuValidate.php endpoint not yet copied.
