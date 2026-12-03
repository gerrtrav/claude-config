---
name: blade-compile-race-after-activation
description: Livewire RootTagMissing right after a prod release = non-atomic Blade compile race in the shared views dir; fix is view:cache before the symlink switch (SPPRO-5317)
metadata:
  node_type: memory
  type: project
  originSessionId: c343cbf2-02f0-47e8-85b3-c66b41d46ec2
  modified: 2026-11-17T13:21:37.381Z
---

All releases share `shared/storage/framework/views`. Each compiled file name is a hash of the full view path, and that path includes the release folder, so every view is recompiled on the fly after activation. Laravel 11's BladeCompiler writes with a non-atomic `put()`, so a concurrent request can load an empty compiled view. Livewire then throws RootTagMissingFromViewException (Nightwatch #496 and #505, account menu, both within minutes of a release).

SPPRO-5317 was created 2026-11-17 to fix this. The fix is to add `(cd "$TARGET" && sudo -u www-data "$PHP" artisan view:cache)` before `ln -sfn` in `showplace-pro-activate` on both proprod and prodev. That's a sudo change and the script isn't in the repo.

**How to apply:** If a "missing root tag" or other blank-view error shows up right after an activation, check whether SPPRO-5317 has been applied before debugging the view. Resolve #496 and #505 once a prod release has run with the change. Related: [[deploy-scripts-locations]].
