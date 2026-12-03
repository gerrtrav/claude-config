---
name: sppro-5232-flags-wait-for-4180
description: "Keep SPPRO-5232's three prod flags (dealer holds Frontier, registration decision emails, profile email confirmation) OFF until epic SPPRO-4180 Profile Management V1 is done"
metadata:
  node_type: memory
  type: project
  originSessionId: 04be8bd2-d78c-4784-9025-39f8be2a6c8f
  modified: 2026-11-12T14:07:23.241Z
---

The user turned SPPRO-5232's flags back off in prod on 2026-11-12, after I'd had them turned on that morning:
`FEATURE_DEALER_HOLDS_FRONTIER_ENABLED`, `FEATURE_REGISTRATION_DECISION_EMAILS_ENABLED` and
`FEATURE_PROFILE_EMAIL_CONFIRMATION_ENABLED` (plus their _INTERNAL toggles) are all false.

**Why:** the user said not to turn them on until the SPPRO-4180 epic (Profile Management V1, In Progress on 2026-11-12) is done.

**How to apply:** when listing flags that can go on in prod, put these three under "waiting" and give SPPRO-4180 as the reason, even though SPPRO-5232 itself is Done. Check SPPRO-4180's status before ever suggesting them. Related: [[production-config-cached]].
