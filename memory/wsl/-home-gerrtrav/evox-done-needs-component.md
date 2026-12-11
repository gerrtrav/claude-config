---
name: evox-done-needs-component
description: "EVOX issues can't move to Done without a Component; Kanban/Winstore work uses \"Inventory Management\""
metadata:
  node_type: memory
  type: reference
  originSessionId: 19f36d98-08ca-4cee-a587-c5c38aa5c9de
  modified: 2026-12-11T13:05:02.771Z
---

In the EVOX Jira project, the "Move to Done" transition (id 30) fails with "Field Components is required" when the issue
has no Component, and that transition has no screen, so the field can't be set during it. Set Components first with
editJiraIssue, then transition. Kanban ordering / Winstore tickets (EVOX-512, 730, 874, 913, 915, 935) use
"Inventory Management".
