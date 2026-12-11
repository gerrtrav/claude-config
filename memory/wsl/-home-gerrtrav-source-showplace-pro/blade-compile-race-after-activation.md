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

SPPRO-5317 (created 2026-11-17, worked 2026-12-07): the ticket's original plan (`artisan view:cache` before `ln -sfn`) was dropped because view:cache runs view:clear first, which empties the shared folder the live release uses. Instead the repo got `artisan view:precompile` (app/Console/Commands/PrecompileViewsCommand.php, compiles without clearing), landed and pushed to origin + prodev 2026-12-07 (115cd7acd; not in a prod release yet). Approach and patch posted as SPPRO-5317 comment 56095; the user applied the sudo patch on prodev and proprod 2026-12-07 (verified by diff). Left: confirm the step in the next staging push output; after the first prod release containing 115cd7acd, resolve Nightwatch #496/#505 and send the ticket to QA. The activate scripts need a root edit (inserted before the migrate comment, guarded by `artisan help view:precompile`); the patch script was handed to the user as `~/sppro-5317-apply.sh`, backup `showplace-pro-activate.bak-SPPRO-5317`. Never run view:cache/view:clear on the servers.

**How to apply:** If a "missing root tag" or other blank-view error shows up right after an activation, check whether SPPRO-5317 has been applied before debugging the view. Resolve #496 and #505 once a prod release has run with the change. Related: [[deploy-scripts-locations]].
