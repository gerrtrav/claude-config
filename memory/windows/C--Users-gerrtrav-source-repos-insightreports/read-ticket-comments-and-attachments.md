---
name: read-ticket-comments-and-attachments
description: "When starting a Jira ticket, read its comments and attachments too, not just the compact view"
metadata:
  node_type: memory
  type: feedback
  originSessionId: 4b64678b-94b1-4fd5-b4fe-1d8f985260e1
  modified: 2026-11-30T15:40:18.297Z
---

When picking up a ticket, fetch its comments (`listJiraIssueComments`) and attachment list (`getJiraIssue`
with `fields: ["attachment"]`), and download relevant attachments via REST, before planning.

**Why:** On EVOX-935 I planned from the compact view only and missed Steve's attached Winstore XML export, which
defined the report's columns and showed Insight's Winstore copy was wrong. The user had to point it out.

**How to apply:** The compact view omits comments and attachments, so always make these extra reads at the start of
a ticket. Download attachments with the REST approach in [[jira-attachments-via-rest]], into a fresh scratchpad folder.
