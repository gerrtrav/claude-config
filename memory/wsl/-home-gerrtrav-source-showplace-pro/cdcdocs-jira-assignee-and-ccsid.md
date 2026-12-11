---
name: cdcdocs-jira-assignee-and-ccsid
description: CDCDOCS new tickets → assign to Travis (two admins); CDCDOCS-99 children are Sub-tasks; CCSID 37 write errors (CDCDOCS-152)
metadata:
  node_type: memory
  type: project
  originSessionId: 3a7247ae-1db2-48d9-9d49-b90e19a60089
  modified: 2026-12-08T18:47:40.244Z
---

- CDCDOCS project Administrators role holds Mayas Knaizeh and Travis Gerry. Asked once (2026-12-08); the user chose
  Travis for a new ticket. Ask again if the work looks like Mayas's, otherwise default to Travis and say so.
- CDCDOCS-99 (report fixes) is a Task, so its children (CDCDOCS-148, 149, 152) are `Sub-task`s; creating a Task under
  it fails with "Please select a valid parent issue".
- Design Services free-text columns are VARCHAR CCSID 37. On PHP 8.5 an INSERT/UPDATE with a long dash or curly
  quotes fails with `CWBNL0107` (500). Not driver-related (bwicompanies and easi-power build the same DSN). Tracked as
  CDCDOCS-152; prod likely affected since its PHP 8.5 move on 2026-12-03 (CDCDOCS-144).

Related: [[cdcdocs-finish-to-in-review]], [[frontier-odbc-php85-ccsid]].
