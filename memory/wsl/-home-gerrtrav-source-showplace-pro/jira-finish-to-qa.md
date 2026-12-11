---
name: jira-finish-to-qa
description: "When work on a showplace-pro Jira ticket is finished and merged, add QA instructions and move it to Quality Audit instead of closing it"
metadata:
  node_type: memory
  pinned: false
  originSessionId: bef6db53-cf89-49a6-8973-9d1b327ab482
  modified: 2026-10-13T14:56:23.249Z
---

When the work on a showplace-pro (SPPRO) Jira ticket is finished and merged, do not transition the parent ticket to Done, even if the user says "close" it. The user corrected this after a finished parent ticket was moved straight to Done: merged work is verified in QA before it is closed.

Instead, add a comment headed **QA instructions**, written for a tester rather than a developer, as a general overview of what to test rather than exact steps (see [[qa-instructions-general-overview]]): a short summary of what changed and what should (or should not) look different, then the areas/scenarios to cover and what to expect, plus things that should still work as before. Don't write click-by-click steps, exact data setup or long numbered check sections (that older SPPRO-4578 shape was too exact).

Before posting the QA instructions, the code must be deployed to staging: land it on `master` and `git push prodev master` (and push origin) first, since QA tests on staging (user rule, 2026-10-07). See [[staging-remote-prodev]].

Then move the ticket to the QA status, which in this Jira workflow is named "Quality Audit". From In Progress the normal path is "Submit for Review" (Code Review) and then on to Quality Audit; on SPPRO-4662 (2026-09-29) In Progress also offered a direct "Ready for QA" transition (id 491) to Quality Audit, so check the available transitions first. SPPRO-4667, SPPRO-4668 (2026-09-30), SPPRO-4689, SPPRO-4643, SPPRO-4693, SPPRO-4694 (2026-10-01), SPPRO-4680 (2026-10-02) Bug SPPRO-4690 (2026-10-05) Bug SPPRO-4774 and Bug SPPRO-4775 (2026-10-05), Bug SPPRO-4780, Bug SPPRO-4782, Bug SPPRO-4797 and Bug SPPRO-4806 (2026-10-06), Bug SPPRO-4827, Bug SPPRO-4846, Bug SPPRO-4850, Bug SPPRO-4851, Bug SPPRO-4854 and Bug SPPRO-4848 (2026-10-07), Bug SPPRO-4855, Bug SPPRO-4876, Bug SPPRO-4878, Bug SPPRO-4879, Bug SPPRO-4877 and Bug SPPRO-4882 (2026-10-08), Bug SPPRO-4885 (2026-10-09), Bug SPPRO-4901 and Bug SPPRO-4911 (2026-10-13), Bug SPPRO-4929 (2026-10-14, entered via Followed Up → Hotfix → Start Work) also offered "Ready for QA" (id 491) directly from In Progress. On SPPRO-4548 (2026-09-30) In Progress offered only "Submit for Review" (id 721) to Code Review, and from there "Passed Code Review" (id 491) to Quality Audit. Improvements SPPRO-4591, SPPRO-4777, SPPRO-4778 (2026-10-05) SPPRO-4779, SPPRO-4796, SPPRO-4800, SPPRO-4781, SPPRO-4801, SPPRO-4590, SPPRO-4589, SPPRO-4588 and SPPRO-4587 (2026-10-06), SPPRO-4586, SPPRO-4834, SPPRO-4836, SPPRO-4845, SPPRO-4856 (2026-10-07) also offered only Submit for Review (721) → Passed Code Review (491). On Task SPPRO-4760 (2026-10-05) In Progress offered no "Ready for QA"; it offered "Hotfix" (id 851) straight to Quality Audit, but the Submit for Review (721) → Passed Code Review (491) path was used instead, since "Hotfix" was only approved for leaving Parking Lot. Task SPPRO-4874 (2026-10-08, entered In Progress via "In Progress (1)" id 3) offered neither 491 nor 721 from In Progress; its only route was "Send to QA" (id 851) straight to Quality Audit, which was used. Improvement SPPRO-4585 (2026-10-08, also entered via "In Progress (1)" id 3, from Triage) likewise offered only "Send to QA" (851), which was used. Improvement SPPRO-4584 (2026-10-08, Triage → "In Progress (1)" id 3) also used "Send to QA" (851); its sub-tasks went To Do → In Progress via "Start Work" (id 5). Improvement SPPRO-4582 (2026-10-09, Triage → "In Progress (1)" id 3) also used "Send to QA" (851); its four sub-tasks went To Do → In Progress via "Start Work" (id 5) and to Done via id 3. Improvement SPPRO-3588 (2026-10-09) and Improvement SPPRO-4894 and Improvements SPPRO-4794, SPPRO-4793, SPPRO-4792, SPPRO-4791, SPPRO-4790, SPPRO-4789, SPPRO-4788, SPPRO-4787, SPPRO-4786, SPPRO-4785, SPPRO-4784 and SPPRO-4783 (2026-10-12, flag removals the user chose to send to QA), Improvement SPPRO-4900, Improvement SPPRO-4897, Improvement SPPRO-4896, Improvement SPPRO-4902 and Improvement SPPRO-4904 (2026-10-12), all Parking Lot → "In Progress (1)" id 3 directly, also used "Send to QA" (851). Improvement SPPRO-4594 (2026-10-13, Triage → "In Progress (1)" id 3) also used "Send to QA" (851); its sub-tasks SPPRO-4633/4634 went To Do → "Start Work" (5) → Done via id 3. Improvement SPPRO-4595 (2026-10-12, Triage → "In Progress (1)" id 3) also used "Send to QA" (851); its sub-tasks SPPRO-4635/4636/4637 went To Do → "Start Work" (5) → Done via id 3. Improvement SPPRO-4583 (2026-10-08, Triage → "In Progress (1)" id 3) also used "Send to QA" (851); its sub-tasks offered "Start Work" (5) at first, but once one had moved, the others offered only "Mark as Done" (id 3, straight from To Do), which closed them. List transitions with executeRead `listJiraIssueTransitions`. Sub-tasks under the parent can be moved to Done once their code is merged, since QA happens on the parent. Sub-tasks use a different workflow from parents: from In Progress the Done transition is named "Go Directly to Jail" (id 3; id 591 is rejected), the other option being "Send to Review" (id 6) (SPPRO-4615/4616/4617, 2026-10-05). A sub-task's own branch may be named after its parent (e.g. branch sppro-4581 held sub-tasks 4616/4617), and a branch named after a sub-task (sppro-4615) means the QA comment and Quality Audit move go on its parent (SPPRO-4580) once all sibling sub-tasks are merged.

If the user explicitly asks for Done after the ticket is already in Quality Audit, do it: on SPPRO-4697 (2026-10-01) they asked to push master and move the ticket to Done right after it went to QA (transition "Done", id 591, applied with no extra fields). Same on SPPRO-4796 (2026-10-06, a feature-flag removal): "No need for QA. move it to done." Done left the ticket assigned to the QA tester that Quality Audit had auto-assigned; the user wanted it reassigned to themselves afterwards, so when skipping QA, reassign to the user after moving to Done. SPPRO-4795 (2026-10-06, also a flag rollout, even though it changed dealer login behavior) was likewise sent straight to Done from In Progress (id 591) with a short developer-facing comment listing the changes and post-deploy steps (pennant:purge, remove env lines). For these feature-flag rollout tickets, still ask QA vs Done rather than assuming. Bug SPPRO-4833 (2026-10-07, a scheduler-only change moving a Frontier sync out of the 11pm-4am maintenance window) also skipped QA at the user's request: short developer-facing comment, then Done (591) straight from In Progress; it stayed assigned to the user. Moving to Quality Audit auto-reassigned the ticket to the QA tester.

If part of the ticket is still unfinished (for example waiting on production data), the user prefers to move the unfinished part to a new follow-up SPPRO ticket (same parent epic, linked with "Relates") and send the parent to Quality Audit with QA instructions covering only what's merged, rather than holding the ticket or adding sub-tasks (chosen on SPPRO-4654 → SPPRO-4666, 2026-09-30). Creating an SPPRO issue requires the "Update Type" field (`customfield_10051`, e.g. `{"id": "10022"}` for Release Update); copy the value from the original ticket (e.g. `{"id": "10137"}` for Hotfix, used for SPPRO-4746/4747 on 2026-10-02).

That split isn't automatic: on SPPRO-4548 (2026-10-01), with QA's slowness report still open, the user chose to send the ticket to Quality Audit with QA instructions covering only the merged loading-screen fix, and no follow-up ticket. When part of the work is unfinished, ask which they want.

On SPPRO-4694 (2026-10-01) the ticket also reported an unrelated scheduling error (ship-week dropdown missing on first try) that the fix didn't cover; the user chose QA only, no follow-up ticket, with a one-line "Not covered here" note at the end of the QA instructions. Still ask each time.

Improvement SPPRO-4593 (2026-10-13, migrations adding DB indexes only, no behavior change): after it was sent to Quality Audit, the user said "This ticket does not need to go to QA. mark it done." From Quality Audit, "Done" (591) worked; then reassigned to the user. For pure index/performance-only migrations, ask QA vs Done before sending to QA.

Exception for tickets with no code change (pure data/ops requests, e.g. resetting staging passwords on SPPRO-4776, 2026-10-05): the user chose to skip Quality Audit, post a short developer-facing comment saying what was done, and move straight to Done (transition "Done", id 591, from In Progress, no extra fields). Don't put requested passwords in the comment.

Improvement SPPRO-4592 (2026-10-13, a timeout-default change; most of the ticket was already done by earlier tickets): after I asked QA vs Done, the user said "No need for QA, move it to done and close the subtasks." Parent went In Progress → Done (591) with a developer-facing comment; sub-tasks went To Do → "Start Work" (5) → Done (id 3), with a note on the sub-task explaining why the remaining work wasn't needed. master was not pushed, because the user didn't ask for it.

New Feature SPPRO-4318 (2026-10-14, Parking Lot → "In Progress (1)" id 3) also used "Send to QA" (851); it stayed assigned to Nathaniel Lee (no auto-reassign to the QA tester).

Bug SPPRO-4976 (2026-10-14, entered via 651 → 721 → 181) also used "Ready for QA" (491) from In Progress. Its prodev push was first rejected because a teammate had pushed SPPRO-4812; fetch, rebase master onto origin/master, rerun the affected tests, then push.

Bug SPPRO-4977 (2026-10-14, entered via 651 → 721 → 181) also used "Ready for QA" (491) from In Progress; it stayed unassigned (no auto-reassign to the QA tester).

Bug SPPRO-4978 (2026-10-14, entered via 651 → 721 → 181) also used "Ready for QA" (491) from In Progress.

Bug SPPRO-4980 (2026-10-14, entered via 651 → 721 → 181) also used "Ready for QA" (491) from In Progress; it stayed unassigned.

Bug SPPRO-4797 (2026-10-14, QA bounced it back to status "Problem"; "In Progress" by name was rejected, used "Start Work" id 181) then "Ready for QA" (491) after the fix was pushed.

Task SPPRO-4987 (2026-10-15, Parking Lot → id 3 directly) also used "Send to QA" (851) from In Progress.

Task SPPRO-4987 (2026-10-15, PHP 8.5 config deprecation fix): after it went to Quality Audit (auto-assigned to the QA tester), the user said "move sppro-4987 to done"; Done (591) from Quality Audit, then reassigned to the user. Config-only/no-behavior-change fixes like this one may not need QA; consider asking QA vs Done first.

Task SPPRO-4988 (2026-10-15, Parking Lot → id 3 "Fast-track") also used "Send to QA" (851) from In Progress; it stayed unassigned.

Story SPPRO-4684 (2026-10-15, Parking Lot → id 3) used "Send to QA" (851) from In Progress; the target status is now named "Ready for QA" (id 10074), not "Quality Audit". It stayed unassigned. No TT ticket mirrored it.

Bug SPPRO-5005 (2026-10-15, entered via 651 → 721 → 181): "Ready for QA" (491) from In Progress now lands in a status named **"Ready for QA"** (id 10074), not Quality Audit. From there the only onward transitions are "Start QA" (7, the tester's step → QA In Progress), Done (591) and Parking Lot (4), so Ready for QA is the correct hand-off; leave it there.

Improvement SPPRO-5060 (2026-10-15, Parking Lot → id 3 directly) used "Send to QA" (851) → "Ready for QA"; stayed unassigned. QA comment included a "Production deploy step (developer)" section for the one-off artisan command.

Bug SPPRO-5006 (2026-10-15, entered via 651 → 721 → 181): "Ready for QA" (491) → status Ready for QA; stayed unassigned. Priority "P2 - High" (id 10001) set via editJiraIssue fields {"priority":{"name":"P2 - High"}}.

Bug SPPRO-2141 (2026-10-15, came back from Problem via 4 → 651 → 721 → 181): "Send to QA" (491) from In Progress → Ready for QA; stayed assigned to the user.

Bug SPPRO-3807 (2026-10-15, came back from Problem via 4 → 651 → 721 → 181): "Ready for QA" (491) from In Progress → Ready for QA; stayed assigned to the user.

Bug SPPRO-3463 (2026-10-15, Parking Lot → 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user (assigned via editJiraIssue fields {"assignee":{"accountId":...}} before).

Bug SPPRO-5062 (2026-10-19, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-4333 (2026-10-19, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5064 (2026-10-19, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Improvement SPPRO-5069 (2026-10-19, Parking Lot → id 3 directly): "Send to QA" (851) → Ready for QA; stayed assigned to the user. No TT mirror.

Task SPPRO-1930 (2026-10-20, Parking Lot → id 3 directly): "Send to QA" (851) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5089 (2026-10-20, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5090 (2026-10-20, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5091 (2026-10-20, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Before pushing, origin had 2 new teammate commits: rebased master onto origin/master (hashes in earlier ticket comments changed), reran affected tests, then pushed prodev + origin.

Bug SPPRO-5070 (2026-10-20, second round after QA found the cabcount field hidden; ticket was In Progress): "Send to QA" (491) → Ready for QA; stayed assigned to the user. Pushed from a worktree (rebased onto origin/master, pushed HEAD:master) because master is checked out in the main checkout.

New Feature SPPRO-3471 (2026-10-20, Triage → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. No TT mirror.

New Feature SPPRO-4518 (2026-10-20, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. No TT mirror.

When landing after a rebase that picked up a teammate migration, run `sail artisan migrate` before rerunning tests (else every DB test fails with "pending migrations"). Never chain `artisan test | tail && git push`: the pipe hides the test exit code, so the push runs even when tests fail (happened on SPPRO-4518; the failure was only the unrun migration).

Improvement SPPRO-288 (2026-10-20, Parking Lot → id 3 "Fast-track"): In Progress offered "Send to QA" (851), which now lands in a status named "Ready for QA" (id 10074), not "Quality Audit"; ticket stayed assigned to the user.

Story SPPRO-503 (2026-10-20, Triage → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user.

New Feature SPPRO-257 (2026-10-20, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. User wanted the new report off in production: prod .env has no toggle and the flag defaults off, so no prod change was needed; staging got FEATURE_..._ENABLED=true.

New Feature SPPRO-960 (2026-10-20, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5093 (2026-10-20, id 3 rejected from Parking Lot; entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Improvement SPPRO-2095 (2026-10-20, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5094 (2026-10-21, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Its data-side follow-up (why the API sent no choices) went to Task SPPRO-5095 for Nathaniel Lee (accountId 5aeb1c31d5c9632c3013ceaf), linked Relates, at the user's request.

Task SPPRO-4861 (2026-10-21, Parking Lot → id 3): "Send to QA" (851) → Ready for QA (the call timed out but applied; user confirmed); stayed assigned to the user.

Task SPPRO-4392 (2026-10-22, Parking Lot → id 3; the first MCP call timed out without applying): "Send to QA" (851) → Ready for QA, done over REST after MCP timeouts; stayed assigned to the user. No TT mirror. Permission-only seeder change: after the prodev push, `sg www-data -c "... artisan db:seed --class=RolesPermissionsSeeder --force"` worked; `permission:cache-reset` still printed "Unable to flush cache", but tinker showed the role already had the new permission (syncPermissions resets the Spatie cache).

Improvement SPPRO-4490 (2026-10-22, Problem → "In Progress (1)" id 3) used "Send to QA" (851); the MCP call timed out but applied, and the ticket landed in status "Ready for QA" (still assigned to the user).

Bug SPPRO-5133 (2026-10-22, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Rebased onto a teammate commit with a migration first (migrated, reran affected tests).

Bug SPPRO-5070 (2026-10-22, third round from Problem via 4 → 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment @mentioned Sawyer via HTML.

Bug SPPRO-5101 (2026-10-22, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. The fix is production-only (chat button renders only under @production), so the user still chose Ready for QA, with QA instructions to check on production after the next release.

Bug SPPRO-5135 (2026-10-22, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5222 (2026-10-30, DMS year-end job fix, already run on staging): user said "No need for QA. move it to Done." Ready for QA → Done (591); stayed assigned to the user.

New Feature SPPRO-5180 (2026-11-02, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. Staging flag via shared .env append (backup ~/env.bak-SPPRO-5180).

Improvement SPPRO-5209 (2026-11-02, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. The QA comment call timed out but had posted; read back with listJiraIssueComments before retrying.

Bug SPPRO-4752 (2026-11-02, second round): "Ready for QA" (491) → Ready for QA; stayed assigned to Sarah Kirchner.

Improvement SPPRO-5209 (2026-11-02, second round, mod-search fix): "Send to QA" (851) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5233 (2026-11-02, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Task SPPRO-5250 (2026-11-02, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. Seeder-only staging step (new permission) was run by the user before posting QA instructions, so QA did not start on an unseeded staging.

Bug SPPRO-5252 (2026-11-02, id 3 rejected from Parking Lot; entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5218 (2026-11-03, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5200 (2026-11-03, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5186 (2026-11-03, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5231 (2026-11-03, second round from Problem via 4 → 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5183 (2026-11-03, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. User chose no feature flag for the SubmitQuoteJob retry/alert change.
Then the user said it "cannot be tested in staging so move it to Done": Ready for QA → Done (591); TT-881 → Done (41). Connection-failure/background-job fixes that QA cannot trigger on staging may skip QA; consider asking QA vs Done up front.

Bug SPPRO-5221 (2026-11-03, second round from Problem via 4 → 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment @mentioned Sawyer via HTML.

Bug SPPRO-5256 (2026-11-04, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. TT-882 mirrors it.
Then the user said "move this one and tt-882 to done" (config-only fix, no QA): Ready for QA → Done (591), TT-882 → Done (41); stayed assigned to the user.

Bug SPPRO-5267 (2026-11-05, second round from Problem): 4 → 651 → 721 → 181 worked; then "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment @mentioned Sawyer via HTML.

Improvement SPPRO-4591 (2026-11-09, second round from Problem → "Fast-track" id 3): "Send to QA" (851) → Ready for QA; stayed assigned to Sawyer. QA comment @mentioned Sawyer via HTML.

Improvement SPPRO-5272 (2026-11-09, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. TT-897 mirrors it.

Bug SPPRO-5229 (2026-11-09, second round from Problem): Problem now offers "QA Test Again" (id 11) straight to Ready for QA, so no 4 → 651 → 721 → 181 detour was needed; stayed assigned to the user. QA comment @mentioned Sawyer via HTML.

Bug SPPRO-5279 (2026-11-10, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Push was first rejected (another session had pushed SPPRO-4671..4674, prodev one commit ahead of origin); rebased onto prodev/master, migrated, reran tests, pushed both, which also carried that commit to origin.

Improvement SPPRO-4595 (2026-11-11, QA'd while still In Progress and assigned to Sawyer): In Progress offers no route to "Ready For Testing" (only Done 591, Send to QA 851, Parking Lot, Hold). Once Sawyer confirmed it passed, the user chose Done (591) in one step instead of going through Ready for QA; it stayed assigned to Sawyer. TT-900 → Done (41).

Bug SPPRO-5286 (2026-11-11, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment @mentioned Sawyer with an open question (count cabinets+mods vs cabinets only). TT-902 mirrors it.

Improvement SPPRO-5290 (2026-11-11, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. Staging flag appended to shared .env (backup ~/env.bak-SPPRO-5290).

Bug SPPRO-5298 (2026-11-11): "Send to QA" (491) from In Progress → Ready for QA; stayed assigned to the user.

Bug SPPRO-5296 (2026-11-11, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Staging flag FEATURE_METAL_DOOR_REPRICE_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5296).

Bug SPPRO-5297 (2026-11-11, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Staging flag FEATURE_METAL_DOOR_DELETE_CONFIRM_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5297). TT-908/TT-910 mirror it.

Bug SPPRO-5301 (2026-11-12, supervisor startretries, config-only): 651 → 721 → 181 to start; user chose Done over QA when asked; In Progress → Done (591) with a developer comment. The prodev deploy hook's activate step ran supervisorctl reread/update itself, so no manual server step was needed (same on proprod per its activate script).

Bug SPPRO-5090 (2026-11-12, round 2 after QA Problem): from Problem, "Start Work" (181) is now rejected; only 4/591/11/12 are offered. Used 4 (Parking Lot) → 651 → 721 → 181 to reach In Progress, then "Ready for QA" (491) after pushing; stayed assigned to the user.

Task SPPRO-5305 (2026-11-12, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. QA comment 54433 includes an M365 outage note (EX1550543) and the prod steps.

Bug SPPRO-5304 (2026-11-12/13, entered via 651 → 721 → 181 over REST while the MCP connector was down): "Send to QA" (491) → Ready for QA; stayed assigned to the user. Staging flag FEATURE_QUEUED_PASSWORD_RESET_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5304).

Bug SPPRO-5311 (2026-11-13, entered via 651 → 721 → 181 over REST): "Send to QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54492 @mentioned Sawyer (ADF mention node over REST).

Task SPPRO-4548 (2026-11-17, retest request from Problem, no code change): on Tasks, Problem's "QA Test Again" is id 801 (id 11 is rejected; 11 is the Bug id). Posted a retest comment @mentioning Sarah, then 801 → Ready for QA; stayed assigned to the user.

Bug SPPRO-5298 (2026-11-17, retest request from Problem after a data fix, no code change): retest comment @mentioning Sarah, then "QA Test Again" (id 11) → Ready for QA; stayed assigned to the user.

Bug SPPRO-5315 (2026-11-17, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54659 @mentioned Sawyer. Staging flag FEATURE_UNSET_PASSWORD_LOGIN_MESSAGE_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5315); config:show via sg www-data confirmed true.

Bug SPPRO-5312 (2026-11-17, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54662 @mentioned Sawyer. Staging flag FEATURE_UPLOAD_FILE_NAME_LENGTH_CHECK_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5312); config:show via sg www-data confirmed true. origin had a new commit from another session, so master was rebased onto origin/master before pushing origin then prodev.
Bug SPPRO-5264 (2026-11-17, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54670 @mentioned Sawyer; staging folder move + flag done before posting.
Bug SPPRO-5223 (2026-11-17, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54693 @mentioned Sawyer. Staging flag FEATURE_DMS_APPROVAL_RULES_ENABLED appended to shared .env (backup ~/env.bak-SPPRO-5223); config:show via sg www-data confirmed true. origin had SPPRO-5308 from another session; rebased, reran affected tests, pushed origin then prodev.
Bug SPPRO-5223 (2026-11-18, round 2 after QA Problem: Move Funds cents spacing): 4 → 651 → 721 → 181 to In Progress, then "Ready for QA" (491) → Ready for QA; retest comment 54770 @mentioned Sawyer; stayed assigned to the user.
Story SPPRO-4684 (2026-11-18, round 2 after QA Problem, Customer Notes alignment): on Stories, Problem offers "QA Test Again" id 801 (same as Tasks) → Ready for QA, no detour; retest comment 54785 @mentioned Sawyer; stayed assigned to Sawyer.
Improvement SPPRO-288 (2026-11-18, round 2 after QA Problem, excluded dealers could still enroll): Problem offers "QA Test Again" id 801 on Improvements too (11 is Bug only) → Ready for QA; retest comment 54809 @mentioned Sawyer; stayed assigned to Sawyer. Staging TD4445 2027 test enrollment (dms_enrollments 5961, selections 388) cleanup statement given to the user to run.

Bug SPPRO-5322 (2026-11-18, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. Lesson: special characters (EN SPACE etc.) typed into an MCP comment body arrive as plain ASCII spaces, so don't give testers a "copy this" sample of invisible characters; tell them to copy from a real PDF/email.

Story SPPRO-4687 (2026-11-18, Tailwind 3 Phase 3): "Send to QA" (851) from In Progress → Ready for QA; stayed unassigned. QA comment 54862 @mentioned Sawyer. Pushed origin after prodev (the user asked for staging first).

Bug SPPRO-5338 (2026-11-19, entered via 651 → 721 → 181): "Ready for QA" (491) → Ready for QA; stayed assigned to the user. QA comment 54920 @mentioned Sawyer. TT-935 mirrors it.

Bug SPPRO-4682 (2026-11-24, round 2 after QA Problem: DMS wizard stray "{", Cancel, Enroll/Done labels): 4 → 651 → 721 → 181, then "Ready for QA" (491) → Ready for QA; retest comment 55262 @mentioned Sawyer; stayed assigned to Sarah Kirchner. TT-951 mirrors it.

Task SPPRO-3118 (2026-12-01, address autocomplete + PO Box block): "Send to QA" (851) → Ready for QA; QA comment 55529 @mentioned Sawyer; the user then asked to assign it to Sawyer (editJiraIssue assignee accountId). Staging PO Box flag appended to shared .env (backup ~/env.bak-SPPRO-3118). Two TT mirrors (TT-838, TT-842) → Done (41).

Task SPPRO-5330 (2026-12-01, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. QA comment 55544 @mentioned Sawyer. Add-only index migration ran via the prodev deploy hook ("Running migrations."). TT-931 mirrors it.
SPPRO-5330 had sub-tasks 5331/5332 that the compact getJiraIssue view did not show; I only found them via the TT description after QA. When starting a ticket, check for sub-tasks with JQL `parent = KEY` (and move them to In Progress with the parent). Closed them after QA hand-off: To Do → "Start Work" (5) → Done (3).

Task SPPRO-5330 (2026-12-01, QA bounced it to Problem): Problem offered "QA Test Again" (id 801) straight to Ready for QA, so no 4 → 651 → 721 → 181 round trip was needed after the fix was pushed; check for 801 first. Stayed assigned to the user.

Task SPPRO-3118 (2026-12-01, round 2 after QA Problem): Problem → "In Progress (1)" id 3, then from In Progress "Send to QA" (851) → Ready for QA; retest comment 55632 @mentioned Sawyer; stayed assigned to Sawyer. The user chose to keep military (APO/FPO/DPO, PSC/CMR/Unit Box) addresses blocked by PoBoxDetector, even though Mayas had asked to drop them.
Improvement SPPRO-3548 (2026-12-03, round 3 after QA Problem: DMS approval display fixes): Problem → id 3, then "Send to QA" (851) → Ready for QA; QA comment 55820 @mentioned Sawyer; stayed assigned to the user. TT-971 → Done (41).

Task SPPRO-5409 (2026-12-03, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. QA comment 55845 @mentioned Sawyer. TT-964 → Done (41).

Task SPPRO-5423 (2026-12-03, EVO/Overlay export layout): "Send to QA" (851) from In Progress → Ready for QA; QA comment 55872 first @mentioned Sawyer; the user then had it assigned to Sarah Kirchner and the mention switched to her (edited the comment). Code was already on origin + prodev and staging .env had FEATURE_EC_EVO_EXPORT_ENABLED=true. TT-969 → Done (41).

2026-12-09 (SPPRO-3548, reopened from Done for a follow-up): Done offers no QA transition; used Fast-track (3) → Send to QA (851). The user said only "move it back to QA", and the auto-mode check blocked the QA instructions comment as an action not asked for. When the request is just a move, ask before posting QA instructions or include them in the approval question.

Task SPPRO-5571 (2026-12-10, Parking Lot → id 3): "Send to QA" (851) → Ready for QA; stayed assigned to the user. QA comment 56517 @mentioned Sawyer. Sub-tasks 5572–5576: Start Work (5) → Done (3). No TT mirror.
