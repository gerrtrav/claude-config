---
name: tt-ticket-mirrors-sppro
description: TT ("Travis's Tasks") tickets mirror SPPRO tickets (summary ends "- SPPRO-NNNN", linked Relates); Done = transition 41
metadata:
  type: project
---

The user keeps a personal TT project ("Travis's Tasks") with a ticket mirroring each SPPRO ticket: same description, summary suffixed "- SPPRO-NNNN", linked with "Relates". Statuses: To Do (21), Next (4), Waiting on Others (3), Done (41).

On SPPRO-4988 (2026-10-15), once the SPPRO ticket went to Quality Audit, the user asked to move the linked TT ticket (TT-823) to Done; transition 41 worked directly from Next.

**Why:** TT tracks the user's own work; it's done when their part is handed to QA.
**How to apply:** After sending an SPPRO ticket to QA, offer to close its linked TT ticket (see [[jira-finish-to-qa]]).

Not every SPPRO ticket has a TT mirror: SPPRO-4333 (2026-10-19) had none (its ITHD source ticket had TT-500, already Done). Search TT first (summary ~ "SPPRO-NNNN" or linkedIssues); if none exists, say so. The user declined creating one after the fact.

TT can also close before QA: on SPPRO-4249 (2026-11-24, assigned to Lane), once the user had answered Lane's question on the ticket, they asked to move TT-953 to Done. Close the TT ticket once the user's own part is handed back, whoever owns the SPPRO ticket.

One SPPRO ticket can have several TT mirrors, one per round of work (SPPRO-3548 had TT-962, TT-963, TT-968, created after each round of Q&A). When asked to close "the TT ticket", close the newest open one, then offer to close older open ones; on 2026-12-01 the user said yes to closing the stale one too.
