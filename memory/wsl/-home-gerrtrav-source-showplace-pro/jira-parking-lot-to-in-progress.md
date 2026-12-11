---
name: jira-parking-lot-to-in-progress
description: "SPPRO/EC transition ids by status and issue type (start, to QA, close); Hotfix step pre-approved"
metadata:
  node_type: memory
  type: reference
  modified: 2026-12-10T16:56:58.577Z
  originSessionId: 7744f6d8-4097-425e-abfc-9b671881b602
---

Start work (call transitions by id; names vary):
- Task/Improvement/Story/New Feature, from Parking Lot, Triage or Problem: `3` "In Progress (1)"/"Fast-track".
- Bug (incl. Collector Bug), Parking Lot: `651 → 721 → 181` (Scope → Hotfix → Start Work). `3` usually 400s. Call 181 right after 721, before coding.
- Bug in Problem: `4 → 651 → 721 → 181` (4 = back to Parking Lot).
- Epic: `3` 400s; the user moves epics. Closing an epic: Parking Lot offers only `651` → Triage, and Triage only `661` "Request Approval" → Scope Review (an approval chain), so there's no API close path. `591` 400s. Leave epic closes to the user (SPPRO-5343, 2026-11-25: I moved it to Triage before finding this out). From In Progress, an epic offers only `2` "Get Sign-Off" → PM Review (auto-reassigns to Mayas) or `841` Hold; no Done. With the user's OK, `2` is the close step (SPPRO-5235, 2026-12-10).

To QA: `851` "Send to QA" (non-Bug, also EC) or `491` "Ready for QA" (Bug) → status Ready for QA; assignee unchanged. In Problem, "QA Test Again" (11/801) goes straight back to QA; never "Re-test" (12/831 → Ready For Testing = passed).

- Sub-task in To Do: `5` "Start Work" → In Progress (SPPRO-5400, 2026-11-25).
- Sub-task In Progress → Done: `6` (targetStatus "Done" is ambiguous: `6` and `3` both land on Done; SPPRO-4998, 2026-12-10).

Close: `591` Done (Parking Lot/In Progress/Ready for QA/Hold — Hold worked on SPPRO-4655, 2026-12-10); add `{"resolution": {"name": "Won't Do"|"Duplicate"}}` when needed. Sub-task To Do → Done: `6` (rejects a resolution field). Sub-task Done has no transition back to To Do (only "Issue found" `2` → Problem), so closing one can't be undone through the API: confirm bulk sub-task closes first.

On a 400: list transitions (REST `/issue/KEY/transitions`) and pick by name. Some tickets use newer ids (Parking Lot 751, QA Test Again 801, Re-test 831).

**Why:** No direct Bug → In Progress transition; the user approved using "Hotfix" (721) on the way, so don't ask. `transitionJiraIssue` is on the allow list (`~/.claude/settings.json`).
**How to apply:** Use when starting or finishing SPPRO/EC work; see [[jira-finish-to-qa]], [[sppro-ready-for-testing-means-passed]].

