---
name: graph-outage-failed-mail-triage
description: How to judge whether mail lost in a Graph outage needs resending; 2026-11-12 outage result (nothing resent)
metadata:
  node_type: memory
  type: project
  originSessionId: c343cbf2-02f0-47e8-85b3-c66b41d46ec2
  modified: 2026-11-17T12:57:55.551Z
---

Microsoft Graph outage 2026-11-12, about 11:00–21:00 CST, plus a short blip around 04:05 CST on 11-13. It left 168 failed `mail` queue jobs on prod (Nightwatch #497, #509–516). The decision on 2026-11-17 was that none needed resending:
- 157 SendEmailOTP: the codes had already expired, so resending would be pointless.
- 5 ReportExportReadyNotification and 6 SubmitQuoteInvalid/KaatSubmitFailedAlert: queued notifications create one job per channel. Only the `mail` job failed, so the in-app Message Center (`database` channel) notice still arrived.
- Invalid scheduled quotes are tried again every day at 04:00 and send a fresh invalid notice each time, so later emails covered them.

**Why:** A future outage will raise the same question about running `queue:retry`.
**How to apply:** Query `failed_jobs` read-only (see [[production-readonly-db]]), grouped by `payload->displayName` and channel. Check `quote_audits` for later activity before suggesting a retry. Leave OTPs out of any retry.
