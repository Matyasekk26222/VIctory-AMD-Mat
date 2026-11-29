# Performance notes

## Test machine

- AMD Radeon RX 9060 XT 16 GB
- AMD Ryzen 5 9600X, 6 cores and 12 threads
- 48 GB DDR5
- Windows 11 x64
- 1920x1080 output, Series S rendering path, ray tracing disabled

## Live observations

These measurements were collected during interactive runs and are not a
deterministic benchmark:

- Lighter cutscene: approximately 25-26 FPS at roughly 1,400-1,800 draws.
- Outdoor boat gameplay: approximately 18-23 FPS at roughly 2,700-4,100 draws.
- A previous light 1080p scene reached approximately 26-29 FPS.
- An older lightweight boot/loading experiment reached approximately 539 FPS
  with a 1.750 ms host presentation interval.

Loading FPS is intentionally reported separately. It does not measure world
rendering, simulation, streaming, or heavy shader workloads. The 1.750 ms
interval is no longer the gameplay default: a later boat-scene run showed
100% CPU utilization, about 9% GPU utilization, and 143-287 ms total frame
times despite only about 25 ms of GPU time. The current profile restores a
16.667 ms host interval to reduce CPU-side pacing pressure.

## Why the profile is conservative

The profile waits for texture refresh completion and uses copied CBVs for
frequently rewritten skinning matrices. More aggressive no-wait and in-place
CBV modes can show a higher counter but have caused stale textures, flicker, or
full-screen clothing geometry artifacts.

The submit thread remains CPU-bound in heavy scenes. Lowering internal
resolution helps GPU cost but does not remove translation, descriptor, draw
submission, or texture-streaming work on the CPU.

## Rejected experiments

- A native-title upscaler path repeatedly failed pipeline deserialization,
  consumed more than 21 GB of working set, and crashed.
- Bounded worker-pool experiments avoided part of the memory pressure but
  regressed gameplay to roughly 10 FPS.
- A later RDNA4 V4 profile produced black output and approximately 1 FPS.
- A 40 FPS target profile froze the host PC during loading.

These experiments are not part of this branch.
