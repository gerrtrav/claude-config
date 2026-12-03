---
name: globals-exit-double-reprice-sppro-5321
description: "Save and Continue slowness = pro-api globalsExit (reprices attached globals twice, ~284 queries/row); SPPRO-5321 for Jay; our side ~5 s Build Order re-render"
metadata:
  node_type: memory
  type: project
  originSessionId: 7ef25658-46f9-4d6a-a3ff-41037ad881b6
  modified: 2026-11-18T13:36:00.391Z
---

Profiled 2026-11-18 for SPPRO-4548 (Sarah's prod retest: single 13.4 s, multi-global 682886/682887 60 s).

- pro-api `globalsExit` loops over the parent and its attached globals, then GlobalsSaveService calls it again per attached global after the parent → attached rows repriced twice, sequentially. ~284 MariaDB queries per row; prod ~1 ms per query (Tailscale to 100.81.111.113) → most of the time. Asked Jay in SPPRO-5321 (created 2026-11-18, Parking Lot): option A `onlyThisOrder` (then we call all globals concurrently) or B (fix loop, we call parent only). Small showplace-pro change follows his choice.
- Our side: after the save, QuoteForm mounts the whole Build Order inline (3.1 MB HTML, ~173 line components, 5 s server, only ~580 queries → PHP render cost, not DB). Then 15 duplicate events (lineItemsCheck x2/global, refreshGrandTotals per global) cost ~1.5 s more. User declined a ticket for this (2026-11-18); SPPRO-4548 closed on the UI side (Ready For Testing, TT-926 Done).
- Profiling gotchas: local GLOBALS_SAVE_IN_BACKGROUND flag is off (save runs in-request); Debugbar locally adds a fake ~32 s browser freeze (see [[staging-debugbar-disabled]]); no local queue worker runs by default.
