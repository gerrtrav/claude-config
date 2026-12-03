---
name: tailwind-3-baseline-onedrive
description: SPPRO-4683 Tailwind 3 upgrade (LIVE on prod since release-261120) — Phase 0 baseline screenshots + v2 CSS live in OneDrive 1.Documentation/QA/SPPRO-4684 Tailwind 3 baseline; Phase 1 branch status
metadata:
  node_type: memory
  type: reference
  originSessionId: b3eca2e3-173e-4d25-a9c8-81911fcf9f39
  modified: 2026-11-18T21:14:06.549Z
---

Tailwind 2→3 upgrade (epic SPPRO-4683) visual-QA baseline is in the user's OneDrive:
`1.Documentation/QA/SPPRO-4684 Tailwind 3 baseline` (drive b!pqcj83bAkkWGBKmvkTMXu3zQcks0tWFAjAJ2lm3SWlmR0d9xkOcYTIbeH2meB1Kg).
- Subfolders 800 / 1024 / 1280 / 1400 = full-page PNGs per custom breakpoint (sm/md/lg/xl), taken 2026-10-15 on staging as Super Administrator, Debugbar hidden; mobile-nav-open.png only at 800/1024.
- `app-v2-after-sppro-4684.css` = v2 `yarn run dev` build after the Phase 0 config fixes; diff Tailwind 3 builds against it. `README.txt` and `shots.log` describe the capture.

**How to apply:** Phase 3 (SPPRO-4687) compares against these screenshots; don't retake a baseline.

Status 2026-11-18: Phase 0 (SPPRO-4684) Done on master. Phase 1 (SPPRO-4685, In Progress) committed on local branch `SPPRO-4685-tailwind-3-cutover` (b8b998cca, c2f2b1fc0), not pushed; it must not merge to master until Phase 3 visual QA passes. Phase 2 (SPPRO-4686, In Progress) committed on the same branch 2026-11-18 (d881512f6 grow/shrink, 36a86059f transform helpers; transform kept on modal .inner, new-user landing modal, mitered edge picker as containing block for fixed children; opacity slash syntax skipped as optional). Phases 3–4 continue on the same branch. Prod CSS 3.0 MB → 270 KB. Known v3 differences to QA: custom `@layer utilities` classes (utilities.scss) now get !important; typography 0.5 `:where()` prose; modal shadow-lg values. Phase 3 (SPPRO-4687, In Progress) 2026-11-18: local A/B (master Blade + saved v2 CSS via Playwright route vs branch) on 20 pages x 4 widths — 61/80 identical; diffs all from newly working v3 classes (text-nowrap, min-h-[..]) or 1-2px prose/Preflight button font inheritance; fix 390784e32 keeps darkMode off (`['class', '.tw-dark-mode']`; v3 default media enabled vendor pagination dark:). Tests 3117 pass (2 known account-key flakes pass on rerun), Dusk 12/12. Quote editor A/B done on local test quote 2100023896 ('Claude test tailwind 3', 1 line B15): fix c2ebffaee restores theme grays via --tw-prose-* vars (0.5 uses stock palette; table-details bullets now via --tw-prose-bullets since 0.5 uses ::marker); rest ~2px shifts + intended min-h-32 on shipping address. Not yet checked: Part/Section Notes line-clamp/prose (no local notes) — check on staging. Master build can't run with v3 node_modules (mix-tailwindcss missing) — use the CSS route override. LANDED 2026-11-18: master b8b998cca..c2ebffaee (6 commits) fast-forwarded, branch deleted, pushed to prodev only (not origin); staging release-20261118-165031-c2ebffaee live after the user upgraded prodev to Node 22 and I re-ran the hook. Pushed origin too; SPPRO-4687 Ready for QA (comment 54862); SPPRO-4685 and 4686 moved to Done 2026-11-18 at the user's request. Part/Section Notes still to check on staging. Next: Phase 4 SPPRO-4688 (prod release). LIVE ON PROD in release-261120 (2026-11-20; confirmed 11-23 prod app.css = tailwindcss v3.4.19, 270 KB). SPPRO-4684..4687 Done; Phase 4 SPPRO-4688 still Parking Lot and epic SPPRO-4683 In Progress as of 11-23. Related: [[internal-screenshots-onedrive]], [[deploy-scripts-locations]], [[jira-parking-lot-to-in-progress]].
