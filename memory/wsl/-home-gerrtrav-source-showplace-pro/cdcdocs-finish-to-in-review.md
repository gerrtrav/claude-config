---
name: cdcdocs-finish-to-in-review
description: "CDCDOCS (Design Services) ticket done + deployed to test → developer comment, transition \"In Review\" (id 31)"
metadata:
  node_type: memory
  type: project
  originSessionId: b4ac84a7-8498-4ac5-b31b-20a6eec5b6bc
  modified: 2026-12-07T20:56:42.231Z
---

CDCDOCS workflow transitions: 11 To Do, 21 In Progress, 31 In Review, 41 Done, 2 Won't Implement.
When a CDCDOCS ticket is landed on master and deployed to test (`git push test master`), post a developer-facing
comment and move it to In Review (31), as done for CDCDOCS-135 and CDCDOCS-41 (2026-12-07). Done comes after the
production release (release-* tag to `prod`).

**Why:** the user confirmed "update jira" meant this once the change was on test.
**How to apply:** pushing to `test` and `origin` are separate approvals; say in the comment exactly which remotes have
which commit.

Prod release: annotated `release-YYYY.MM.DD` tag on master, `git push --atomic prod master <tag>` (remote `app`,
atomic deploy with boot check; no optimize/migrate configured). release-2026.12.08 (3f78a9b, Laravel 13) shipped
2026-12-08. deployment.md updated to match (24a8b07, local master).
