---
name: mod-dialog-short-list-sppro-5298
description: Empty Add Modification dialog = modSearchList returned <=50 mods (Longview MODLV25 = 33 distinct); dialog only renders search; SPPRO-5298 flag ModSearchForShortModListsFeature
metadata:
  type: project
---

SPPRO-5298 (2026-11-11): Longview quotes showed an empty Add Modification dialog (heading + "Done adding modifications" only), from the mod icon and when adding a line with mods.

pro-api `modSearchList` ignores the parent SKU: it lists `orderlists` rows for `'MOD'.substr(ohmaincat,-4)` (PCABPRICELV25 → MODLV25). MODLV25 has 318 rows but only 33 distinct items (one row per price column); OV/IN/FA have 700–1000. At <=50, `AddModificationForm::addMod()` filled `$products` instead of setting `mustSearch`, and the view stopped rendering `$products` in ee10ddf37 (Dec 2025 NewSearchFeature purge). Unexplained: quote 690604 (also PCABPRICELV25) added mods via the dialog on 2026-10-15, so MODLV25 probably shrank in an early-November load (pro-api admin side, Jay).

Fix: `ModSearchForShortModListsFeature` (single toggle) always sets mustSearch; Typesense catalogs 4/5 have 135 LV mods incl. the new LV.FTB*.

**Why:** if another catalog's mod list gets trimmed, the same empty dialog will appear.
**How to apply:** for an empty mod dialog, count distinct `olitem` for the quote's MOD catalog on prod first.

**Follow-up 2026-11-12 (Configure Line has no options for new LV SKUs):** data, not code. lineConfigure builds fields from `icpip` (part → option type); the new SKUs (LV.2W39xx, LV.2W3021, LV.2B39, LV.2UB*, LV.2OCU*, LV.2TV*, ...) have no icpip rows (prod: 189 of 965 LV parts missing, many are mods/accessories that legitimately have none). icpip is filled from Frontier PIP by pro-api `2020/tech/updateConfigItemMap.php` → `updateConfiguratorPIP.php` (+ `updateConfigurator.php`), run by hand; it was not run after the November SKU load. Fix = someone runs that load on prod; can't check Frontier PIP from here (no read-only Frontier login).

**2026-11-17:** Jay's icpip load reached prod (all flagged new LV SKUs have rows; LV parts without icpip 189 → 120, all mods/accessories/trim/samples). Retest comment 54654 to Sarah; Problem → "QA Test Again" (11) → Ready for QA.

**2026-11-18:** Sarah still saw the empty dialog on prod because the flag was never turned on there (code shipped in release-261112, but the prod .env had no FEATURE_MOD_SEARCH_FOR_SHORT_MOD_LISTS_ENABLED line). The user added it and re-cached config; prod cache verified true. Retest comment 54748. Lesson: when a fix ships behind a flag, check the prod .env and bootstrap/cache/config.php before telling QA it's live.
