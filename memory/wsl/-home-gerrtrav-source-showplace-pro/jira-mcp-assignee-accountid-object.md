---
name: jira-mcp-assignee-accountid-object
description: editJiraIssue assignee as a bare accountId string silently does nothing; pass {"accountId": "..."} and read back
metadata:
  type: reference
---

Atlassian MCP `editJiraIssue` with `fields: {"assignee": "<accountId>"}` returned success but left the assignee empty
(DU-25, 2026-11-19). `fields: {"assignee": {"accountId": "<accountId>"}}` worked.

**Why:** the write reports success either way, so a silent no-op looks done.
**How to apply:** always pass the object shape for assignee and read the issue back to confirm. See [[jira-comment-mentions]] for account IDs.
