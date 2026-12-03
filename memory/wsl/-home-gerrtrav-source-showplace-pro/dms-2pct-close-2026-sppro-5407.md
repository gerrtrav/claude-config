---
name: dms-2pct-close-2026-sppro-5407
description: DMS 2% form must close 2026-12-04 23:59 CT; SPPRO-5407 adds auto-close, else flip DMS_ALLOW_REQUESTS by hand
metadata:
  type: project
---

ITHD-3875 (Hannah Gebauer, resolved 2026-11-30): the DMS 2% submission form stays open until 11:59 PM CT Fri 2026-12-04 instead of the usual 11/30. The only shutoff today is `DMS_ALLOW_REQUESTS` in proprod shared .env (was `true` on 2026-11-30), followed by `config:cache` + `queue:restart` ([[production-config-cached]]).

SPPRO-5407 adds a `DMS_REQUESTS_CLOSE_AT` auto-close. It is LIVE in production since 2026-11-30 08:22 as partial release release-261130 (release-261125 + 80fcb009b + 813fde2b1 cherry-picked as 08fbf9ac4/6ec11bcdb; the docs commit was skipped). The proprod shared .env has `DMS_REQUESTS_CLOSE_AT="2026-12-04 23:59:59"` (backup ~/env.bak-SPPRO-5407), and the cached config shows it. Jira version release-261130 = id 10233. The user moved the ticket to Done the same day, skipping QA; the release email was sent. The next full release must first `git merge -s ours release-261130` (see [[release-tag-naming]]).

**Why:** the public reply on ITHD-3875 promises the form closes after 12/4, and nothing closes it automatically yet.
**How to apply:** after 2026-12-04, check that the button is gone on prod. For next year, change the date in the prod .env and run config:cache; the line can stay.
