# Known issues

## Rendering

- Texture streaming can cause visible pop-in, flicker, or delayed mip levels.
- Trees, vegetation, signs, distant objects, clothing, hair, lighting, and
  transparent effects can be incomplete or incorrect.
- Some compute pipelines are refused by the AMD compiler or remain
  unsupported, so an effect may be missing.
- Ray tracing is experimental and disabled in the 1080p performance profile.

## Performance and stability

- Heavy scenes are CPU submission bound and can fall below 20 FPS.
- First-run shader and pipeline compilation can cause long stalls.
- Memory usage can be high. Stop the process if system commit approaches its
  limit or the desktop becomes unresponsive.
- Do not reuse shader or pipeline caches across different translator versions,
  GPU architectures, or incompatible drivers.

## Input and diagnostics

- The title expects XInput. A PlayStation controller may require a separately
  installed, trusted XInput bridge.
- F3 toggles the diagnostics HUD only while the game window has focus.
- Automatic Enter presses occur after 20 and 27 seconds unless ManualStart is
  selected.

## Reporting a problem

Include the source commit, GPU, driver version, CPU, RAM, exact profile,
resolution, a short scene description, and the relevant log excerpt. Never
upload game files, saves, keys, title DLLs, or proprietary assets.
