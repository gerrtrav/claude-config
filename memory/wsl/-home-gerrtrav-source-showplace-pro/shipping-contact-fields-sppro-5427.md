---
name: shipping-contact-fields-sppro-5427
description: "SPPRO-5427 epic decisions — 5429 relabel/require number (E.164); 5428 quote modal saves blanks to any account address incl. Default"
metadata:
  node_type: memory
  type: project
  originSessionId: 5cc10c88-b999-4ba0-a793-2e1cdb0119cb
  modified: 2026-12-01T21:38:30.921Z
---

Epic SPPRO-5427 (shipping address data cleanup). SPPRO-5429 went to Ready for QA on 2026-12-01 (commits 49ea55ce9, 2637538dd).

User decisions on 5429:
- No new fields: the existing `addresses.adcontact` / `adphone` (both BLOB) are relabeled "Shipping Contact Name" / "Shipping Contact Number".
- Only the Add and Edit Address forms; the quote form's shipping section is NOT changed.
- Number required on both add AND edit ("force the number to be updated whether it is new or edit").
- Format = profile phone format: normalized to E.164 (`+1` + 10 digits) before validation, like `UserProfileEdit`.
- Flag `ShippingContactFieldsFeature` / `FEATURE_SHIPPING_CONTACT_FIELDS_ENABLED` (single toggle): on in staging's shared .env (backup `prodev:~/env.bak-20261201-SPPRO-5429`), off in prod.
- Ticket description was rewritten to match these decisions.

SPPRO-5428 (commit 780f7c7b0; QA fixes on 2026-12-03: 6dcb72a1e shows phone/email without a contact name, flag-gated; 83ce5dee6 wraps a long email in the summary, unflagged CSS; back in Ready for QA):
- Separate flag `ShippingContactPromptFeature` / `FEATURE_SHIPPING_CONTACT_PROMPT_ENABLED` so 5428 and 5429 ship independently.
- User decision: anyone who can edit the quote may save the contact from the modal onto any address on the quote's account, **Default included** (AddressPolicy blocks Default in the Address Book). Only blank adphone/adcontact are filled. Frontier `customerupload.php` doesn't overwrite adcontact/adphone on Default.
- Modal opens only on selecting a saved address with blank phone (not the order address, not addmyown); asks name only if blank, name optional. The order gets the phone on the next Save Shipping Information.

**Why:** Sarah's original ticket said "order screen" and "existing addresses save without errors"; the user narrowed and changed that.

**How to apply:** For SPPRO-5428 (phone modal) and SPPRO-5430 (Frontier Address 3, Jay), expect `+1XXXXXXXXXX` (12 chars) in adphone/mophone; Frontier field width is unconfirmed. Printed quotes show the raw `+1…` value. Turn the prod flag on at release (see [[prod-flags-release-261201]] for how flags are tracked).

SPPRO-5432 (confirm 3118 fixes wrong ZIPs), checked 2026-12-10: 3118 only fixes the ZIP when an autocomplete suggestion is picked; typed addresses are only checked for required/max 12. Moved 5432 to In Progress. User chose to build verification: SPPRO-5571 (Task under 5427, assigned to the user; sub-tasks 5572–5576; Relates to 5432 and 3118). Google Address Validation Pro: about 2,100–2,550 typed ship-to saves a month in prod (Sep–Nov), under the 5,000 free, so about $0. Open question on 5571 (comment 56506, Mayas + Sarah): save unconfirmed addresses as entered, or block them. 5432 can close once 5571 is done.

2026-12-10: SPPRO-5571 + sub-tasks 5572–5576 In Progress; built on branch `SPPRO-5571-address-verification` (plan docs/SPPRO-5571-plan.md). Decisions: Mayas (56515) chose save-as-entered with explicit "Use address as entered"/"Edit address" buttons; user chose to add "Keep as entered" (secondary) to the correction modal; saved-as-entered addresses aren't re-prompted while unchanged; on the quote/Intro Samples only typed or edited addresses are checked (saved/order address unchanged = no check). Needs a Google Cloud server key (`GOOGLE_MAPS_SERVER_KEY`, Address Validation API only) before staging testing. Sarah hadn't replied on 56506.
Outbound IPs for the Google server keys (checked 2026-12-10 with api.ipify.org): staging prodev 208.53.215.114 (may be the shared office connection), production proprod 45.79.43.29. One key per server, restricted to its IP and the Address Validation API only; the API was already enabled in the project.
2026-12-10 09:28: SPPRO-5571 landed (master 76a9b2bfa) and pushed to origin + prodev (staging release-20261210-092817-76a9b2bfa, migration ran). Staging shared .env has GOOGLE_MAPS_SERVER_KEY (user added) and FEATURE_ADDRESS_VERIFICATION_INTERNAL_ENABLED=true (backups ~/env.bak-20261210-SPPRO-5571 and ...-flag). Real API checked from prodev: wrong ZIP gives postal_code `replaced`, possibleNextAction CONFIRM, matching AddressVerifier. Prod: key in prod shared .env since 09:26 12-10 (backup ~/env.bak-20261210-SPPRO-5571; no config:cache run, the release caches it); no FEATURE_ADDRESS_VERIFICATION lines in prod (off). Tickets 5571–5576 stay In Progress until the user tries it on staging.
2026-12-10 09:31: user tried it on staging (worked). QA comment 56517 (@Sawyer) posted; SPPRO-5571 Send to QA (851) → Ready for QA, stayed assigned to the user; sub-tasks 5572–5576 → Done (3). No TT mirror. SPPRO-5432 can close once 5571 passes QA. Prod rollout at release: internal flag first, then all-users after a week of clean logs.
