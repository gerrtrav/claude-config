---
name: evox-workflow-mark-ready
description: "In the EVOX Jira workflow, Backlog items reach \"In Progress\" via the \"Mark Ready\" transition (id 3)"
metadata:
  node_type: memory
  type: reference
  originSessionId: ba3e2f09-2633-4171-b1ed-8398a254704a
  modified: 2026-10-28T20:59:12.528Z
---

EVOX (EVO Expansion) items in Backlog have no transition named "In Progress". The "Mark Ready" transition (id 3)
moves them from Backlog straight to the In Progress status. Use it when the global rule says to move a ticket to
In Progress when starting work. Other Backlog transitions: Park (2), Drop (4), Send to Parking Lot (29), Move to
Done (30), Won't Implement (28).
