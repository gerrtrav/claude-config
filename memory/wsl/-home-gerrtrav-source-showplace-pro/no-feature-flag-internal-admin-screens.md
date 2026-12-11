---
name: no-feature-flag-internal-admin-screens
description: Changes to internal admin screens ship without a Pennant feature flag
metadata:
  node_type: memory
  type: feedback
  originSessionId: 6cbb51f5-c384-43b3-b0ce-a641d16fefb6
  modified: 2026-12-07T12:43:51.596Z
---

Don't put changes to internal admin screens (e.g. /admin Ship Week Cutoff Dates) behind a Pennant feature flag, even though CLAUDE.md says to flag unreleased work on trunk.

**Why:** On SPPRO-5504 (2026-12-07) I flagged a new date filter on the Ship Week Cutoff Dates page; the user said "remove the feature. this is an internal admin screen".

**How to apply:** Flag dealer-facing or quote/order behavior changes as usual ([[single-feature-flag-for-fixes]]); for staff-only admin pages, ship unflagged. If unsure whether a screen counts as internal admin, ask.
