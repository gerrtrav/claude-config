---
name: ithd-escalate-to-project-ticket
description: "\"Escalate ITHD-x to a <project> ticket\" = new Task in that project, Relates link, public ITHD note, then assign ITHD to user and resolve"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 31426cdd-de8c-41c5-881a-544ccfc77bbb
  modified: 2026-12-07T20:26:43.115Z
---

When the user asks to escalate an ITHD ticket to a dev-project ticket (e.g. ITHD-3994 → QA-49 in the Quality Audit project, 2026-12-07):
1. Draft a Task (plain-language section, expected behavior, technical notes, done-when) and confirm before creating. QA project tickets go to the user.
2. Once approved: create it, link ITHD ↔ new ticket with "Relates", and post a short public comment on the ITHD ticket ("This has been moved to our development backlog as QA-49 and will be scheduled from there.").
3. The user then had the ITHD ticket assigned to themselves and resolved (761 "Resolve this issue", resolution Done).

**Why:** ITHD is the help desk intake; the real work is tracked in the dev project, so the ITHD ticket is closed once handed off.
**How to apply:** Each ITHD write still needs the user's explicit OK (see [[ithd-draft-comments-only]]). Ask about the link, comment and resolve, using this pattern as the suggested default.
