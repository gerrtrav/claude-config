---
name: no-smtp-relay-fallback
description: "ShowplacePro servers have no network route to the SMTP relay, so no Graph→SMTP failover mailer"
metadata:
  node_type: memory
  type: project
  originSessionId: 9420c831-019e-4df3-9edd-eea41a4fb986
  modified: 2026-11-12T19:12:39.315Z
---

ShowplacePro (staging and prod) has no route to the Showplace SMTP relay, so a `failover` mailer from Microsoft Graph to SMTP (like PrintApp's `FailoverSafeTransport`, PRTAPP-151) is not an option. The user declined it for SPPRO-5305 on 2026-11-12.

**Why:** network routing, not code; the relay is unreachable from these servers.
**How to apply:** don't propose SMTP fallback for ShowplacePro mail; Graph is the only sending path.
