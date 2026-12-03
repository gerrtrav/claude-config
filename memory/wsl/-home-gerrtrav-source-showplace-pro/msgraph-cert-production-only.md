---
name: msgraph-cert-production-only
description: SPPRO-5305 Graph certificate sign-in on staging and prod (one cert per server); local keeps MICROSOFT_GRAPH_CLIENT_SECRET
metadata:
  node_type: memory
  type: project
  originSessionId: 9420c831-019e-4df3-9edd-eea41a4fb986
  modified: 2026-11-12T19:24:20.965Z
---

SPPRO-5305 (2026-11-12): staging and production sign in to Microsoft Graph with a certificate, each server its own, in `/var/www/showplace_pro_deploy/shared/msgraph/` (root:www-data, key 0640), set via `MICROSOFT_GRAPH_CERTIFICATE` / `MICROSOFT_GRAPH_PRIVATE_KEY` in the shared .env. The user first said prod only, then allowed staging the same day. Local keeps `MICROSOFT_GRAPH_CLIENT_SECRET`.

- Prod cert: SHA-1 thumbprint 49:38:3F:AC…E8:D8:FD:13, expires 2028-11-11 19:18 GMT; Jira attachment 32567 on SPPRO-5305 (a wrong locally made cert, 32566, was deleted).
- Staging cert: SHA-1 thumbprint 6E:68:E2:C4:99:C5:8A:A7:88:45:0F:EC:46:9E:58:44:93:F5:C7:DD, expires 2028-11-11 19:22 GMT; matches the prodev key; Jira attachment 32568 (showplacepro-mail-staging.crt) on SPPRO-5305.
- OpenSSL 3 error `Algorithm (sha : 0) ... unsupported` = `-sha` typed without the `1`; use `-fingerprint -sha1`.

**Why:** client secrets expire; config/mail.php only adds `client_certificate` when the env var is set.
**How to apply:** don't delete the old secret in Azure until every server using the app registration has its certificate working. Related: [[no-smtp-relay-fallback]], [[production-config-cached]].
