---
name: linelog-reason-codes-evox-938
description: "EVOX-938 linelog reason codes: on origin+staging, partial release-261203 tagged (user pushes proprod); grant script proprod:~/evox-938-linelog-grants.sh; drop old tables later"
metadata:
  node_type: memory
  type: project
  originSessionId: 9957bfad-8446-4ede-8e7c-9548ebe5002f
  modified: 2026-12-03T15:29:10.168Z
---

EVOX-938 (TT-977 mirrors it) pushed to origin and staging 2026-12-03 (b01e8c99c, c9251c0d6). Partial release `release-261203` (e5e666960 = release-261201 + those two, cherry-picked) tagged and on origin; the user pushes it to proprod. The next full release must first `git merge -s ours release-261203`. The user chose **no feature flag**: the /linelog form and Line Downtime report switch over when deployed.

- New tables `line_reason_codes`, `line_downtime_entries`. Old `line_events`, `line_responsible_parties`, views `line_event_sequence`/`line_downtime` are unused and are to be dropped in a later release (migrations add-only rule).
- Grant script on prod: `proprod:~/evox-938-linelog-grants.sh` (sudo mariadb on the local primary; grants every linelog@host). Staging has no LINELOG_DB_USERNAME, so no staging grant. After the migration runs, the `linelog` DB user needs `INSERT, SELECT` on `line_downtime_entries` and `SELECT` on `line_reason_codes`, otherwise /linelog errors. A person runs the GRANT.
- Machine codes (QR `?equip=`): WS R1 R2 WG RB1 RB2 CVM2 SB WN1 WN2 CVM4 CVM5 BS OF. "Other" (requires Issue) only where Finley's spreadsheet has it.

Status 2026-12-03: deployed to prod, grants run by the user, Jira version release-261203 in EVOX (10235) on EVOX-938, release email drafted, comment for Finley posted (asks whether more machines need "Other"), TT-977 Done, EVOX-938 Done (component 10291, transition 30 from In Progress).

2026-12-07: Finley asked for "Other" on every machine; EVOX-938 back In Progress. Commit 810e90081 (data migration 2026_12_07_090000_add_other_reason_code_to_every_line_machine) pushed to origin + prodev. Partial tag release-261207 (89873aac9 = release-261203 + cherry-pick) deployed to prod 2026-12-07 and tag on origin; prod verified (all 14 machines end with Other). Finley comment posted, EVOX-938 Done, Jira version release-261207 (10236) on EVOX-938, email drafted (same To/CC as 261203). Next full release: `git merge -s ours release-261207`. No new grant needed.

**How to apply:** when pushing/deploying this, remind the user of the grant; offer the drop-old-tables follow-up in a later release.

Done 2026-12-09: full release-261209 (654008cfc) merged release-261208-3 with -s ours; no merge -s ours pending.
