---
name: alpine-init-undeclared-props-shared
description: "Alpine x-data inside a Livewire page: a property first assigned in init() lands on the outermost scope, shared by every component instance; declare it in x-data"
metadata:
  node_type: memory
  type: project
  originSessionId: 9d8ada9d-0d1a-4e16-b61f-68866e352b63
  modified: 2026-11-19T20:57:40.862Z
---

In nested Alpine scopes (Livewire component root + table x-data + filter x-data), `this.foo = ...` in init() for a key NOT declared in the x-data object is written to the OUTERMOST scope (Alpine mergeProxies set falls back to the last object). Every instance of a component then shares the last one's value. Found 2026-11-19 on SPPRO-5338: the table filters' `repositionMenu` was shared, so after a Livewire re-render only the last filter's listener ran, which looked like "stale data after morph".

**Why:** cost a long debugging detour chasing a wrong Livewire-morph theory.
**How to apply:** when Alpine state seems stale or crossed between instances, check for undeclared properties assigned in init(); declare them as `foo: null` in x-data. Related: [[livewire4-blur-and-alpine-sdk-proxy]].
