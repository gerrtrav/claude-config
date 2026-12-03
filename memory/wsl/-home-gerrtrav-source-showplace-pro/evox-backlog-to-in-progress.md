---
name: evox-backlog-to-in-progress
description: "EVOX Jira tasks go Backlog → In Progress via \"Mark Ready\" (id 3); EVOX epics reject it (400), user moves them; tasks in Parking Lot await approvals"
metadata:
  node_type: memory
  type: project
  originSessionId: 4a430116-0446-42f6-95da-ba4769751f5d
  modified: 2026-11-17T18:57:30.119Z
---

EVOX workflow: new tickets sit in Parking Lot until their Approvals are done, then land in Backlog. From Backlog,
transition "Mark Ready" (id 3) goes straight to In Progress (Task EVOX-869, 2026-11-17). "In Progress" by name is
not a transition there. Epic EVOX-868 rejected id 3 with a 400 from Backlog, so the user moves epics themselves.

**Why:** the user said to leave EVOX tickets alone until their approvals are done (2026-11-17, EVOX-868 epic).
**How to apply:** only start work on (and transition) an EVOX ticket once its approval shows approved / it is in
Backlog; compare [[jira-parking-lot-to-in-progress]] for SPPRO.

Closing: "Move to Done" (id 30) works straight from Backlog but needs Components set, and the transition screen
can't set it. Set components with editJiraIssue first (e.g. the parent's component), then transition (EVOX-927, 2026-11-23).
The same works from In Progress: EVOX-938 (sub-task, 2026-12-03) took component 10291 via editJiraIssue, then id 30 → Done (In Progress too).
