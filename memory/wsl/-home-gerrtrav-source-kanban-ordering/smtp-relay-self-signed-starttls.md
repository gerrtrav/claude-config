---
name: smtp-relay-self-signed-starttls
description: "Internal relay smtp.showplacewood.com:25 offers STARTTLS with a self-signed cert (CN swp-smtp) → Laravel mail fails \"certificate verify failed\"; kanban uses MAIL_AUTO_TLS=false"
metadata:
  node_type: memory
  type: reference
  originSessionId: e6b1092d-8e65-4bca-a06e-c1b18074a7e0
  modified: 2026-11-17T22:23:43.548Z
---

`smtp.showplacewood.com:25` is an open internal relay (no login). It offers STARTTLS with a self-signed certificate
(CN/SAN `swp-smtp`, valid to 2031), so Symfony Mailer's automatic STARTTLS fails with "certificate verify failed".

kanban_ordering (EVOX-913, commit 6122fa1, 2026-11-17) fixed it with a `MAIL_AUTO_TLS` config option
(`mail.mailers.smtp.auto_tls`, passed to Symfony as the `auto_tls` DSN option); the user chose plain text over
pinning the cert. `MAIL_AUTO_TLS=false` is in the shared `.env` on both kanban servers (`test` and `app`); a test
email from `test` arrived 2026-11-17. Any other app using this relay will need the same.

Not reachable from the SPPRO servers — see [[no-smtp-relay-fallback]].
