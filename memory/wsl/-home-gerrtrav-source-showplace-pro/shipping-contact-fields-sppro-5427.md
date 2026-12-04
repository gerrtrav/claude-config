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
