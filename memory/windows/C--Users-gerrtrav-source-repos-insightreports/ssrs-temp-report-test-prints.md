---
name: ssrs-temp-report-test-prints
description: "How sample tags for Jira are printed — \"<Report> <KEY> TEMP\" copies on the prod SSRS server, uploaded via SOAP, rendered via URL access"
metadata:
  node_type: memory
  type: reference
  originSessionId: eabba7e6-eab5-4660-b4e2-f84ba1cd561d
  modified: 2026-11-30T22:10:17.919Z
---

Sample PDFs for EVOX tickets come from a "<Report Name> <ISSUE-KEY> TEMP" copy at the root of the production
report server (http://insightdb.showplacewood.com/reportserver), not the live report. Uploading over that TEMP copy
needs the user's OK each time (remote write).

- Upload: the REST v2.0 PATCH of `Content` returns success but silently ignores the new definition. Use SOAP
  `ReportService2010.asmx` `CreateCatalogItem('Report', name, '/', $true, bytes, ...)` via `New-WebServiceProxy
  -UseDefaultCredential`. The "shared data source DataSource1 not published" warning is harmless; the overwrite keeps
  the `/Data Sources/insightDB` binding (check with `GetItemDataSources`).
- Render: `<server>/reportserver?/<path>&rs:Format=PDF&olnID=..&olnIDInstance=..&itmID=..&itmIDInstance=..&conID=..&icnID=..`
  (Production Sheet parameters; the values come from dbo.ItemContainer) with `-UseDefaultCredentials`.
- EVOX workflow: there's no direct move from "Waiting on Info" to In Review. Go through "Resume Work" (In Progress),
  then "Request Review".

- Promotion after approval: back up the live definition (`GetItemDefinition`), upload with the same
  `CreateCatalogItem` call to name 'Production Sheet', compare bytes with the repo file and the TEMP copy, then
  `DeleteItem` the TEMP copy. Auto mode blocked both the live upload and the TEMP delete until the user approved each
  one explicitly (2026-11-30, EVOX-922), so ask for each by name up front.

Related: [[jira-attachments-via-rest]]
