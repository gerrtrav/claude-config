---
name: staging-remote-prodev
description: "\"Dev\" and \"staging\" both mean the prodev git remote; `git push prodev master` auto-deploys"
metadata:
  node_type: memory
  type: reference
  originSessionId: 032c4602-d5f2-4e00-ad6d-a376f83de5b9
  modified: 2026-10-07T14:37:17.790Z
---

In showplace-pro, "staging" and "dev" both mean the `prodev` git remote (`prodev:/srv/git/showplace_pro.git`, moved from `~travisgerry/repos/` on 2026-10-07 so all developers in the `www-data` group can push), not a branch. There is no `staging` branch anywhere. `git push prodev master` triggers a post-receive hook that deploys the pushed commit and restarts supervisord ("post-receive: deployed <sha>"). Confirmed 2026-10-05 when the user said "push to staging as well" right after pushing master to origin.

Pushing is normally the user's job (see [[git-workflow-preferences]]). Only push to origin or prodev when they ask, or when they ask to move a ticket to QA: the code must be on prodev before the QA instructions are posted (see [[jira-finish-to-qa]]).

The user confirmed on 2026-10-05 that "dev" means prodev too (they said "push to master and dev"), and asked for this to be written into AGENTS.md and `.github/copilot-instructions.md` for all agents. Ignore the stale `develop` branch on prodev (last commit Feb 2025).

The deployed dev/staging site is https://pro-staging.showplacewood.com/ (user gave this on 2026-10-05; use it as `APP_URL` when browser-testing on dev).

Prodev can be AHEAD of origin (2026-11-17, SPPRO-5290): Tyler (milltyle) pushed SPPRO-4676 (e2629dfb0) to prodev only, so `git push prodev master` was rejected non-fast-forward after origin succeeded. Don't push a teammate's prodev-only commit to origin or force-push over it; ask the user. Fetch BOTH remotes and compare `master..prodev/master` before pushing anything.

Resolved later on 2026-11-17 (SPPRO-5315): origin had the SPPRO-5290 commits, prodev had Tyler's e2629dfb0, so they had diverged. Rebasing onto prodev/master would have rewritten the 5290 commits already on origin, so I undid it. The user chose to **merge prodev/master into local master** (one merge commit) and fast-forward push prodev. Nothing was rewritten, and origin gets Tyler's commit on the next origin push. Offer this option first when the remotes diverge.
