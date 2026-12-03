---
name: livewire4-blur-and-alpine-sdk-proxy
description: Livewire 4 wire:model.blur no longer sends a request (use .live.blur); keep third-party SDK objects (Dynamsoft) out of Alpine reactive data
metadata:
  node_type: memory
  type: project
  originSessionId: b7ca0552-3182-4a0f-972a-bc1109e4beb2
  modified: 2026-11-19T14:18:14.017Z
---

Two gotchas found on document-upload DU-25 (2026-11-19, Livewire 4.4 Livewire/Alpine CS upload form):

- In Livewire 4, `wire:model.blur` only syncs the browser copy; nothing reaches the server, so `updatedX()` never runs. Use `wire:model.live.blur` for the Livewire 3 behaviour. Livewire::test() sets values server-side and won't catch it; check the rendered HTML or a browser.
- Storing a third-party SDK object (Dynamsoft WebTwain) in Alpine `x-data` wraps it in a reactive proxy and its calls silently fail (Open Documents did nothing). Keep it in a module-level variable; surface SDK errors on the page.

**Why:** both passed the feature tests and only failed on the test site.
**How to apply:** when writing Livewire 4 / Alpine code in any Showplace app (document-upload, showplace-pro), use `.live.blur` for lookups and never put SDK instances in Alpine data.
