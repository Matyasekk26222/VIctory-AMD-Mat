# VIctory-AMD-Mat

An experimental Windows compatibility-layer package tuned for AMD RDNA4 GPUs.
This project is based on Belobug's AMD port and preserves its Git history and
GPL-3.0 license.

> Experimental software. It is not a finished emulator, a game download, or a
> performance guarantee.

## What is included

- Source code for the compatibility layer and shader translator.
- An AMD 1080p profile using the Series S rendering path and the PC
  FidelityFX upscaler.
- A workaround for an RDNA4 shader-compiler crash caused by reused DXIL buffer
  size-query handles. The AMD driver DLL is not replaced or modified.
- Conservative texture refresh and copied constant-buffer views to reduce
  stale textures and stretched clothing geometry.
- Optional diagnostics HUD, toggled with F3.
- Automatic Enter presses for the initial menu, which can be disabled.

## Observed performance

The following are informal live observations, not a sealed benchmark:

| Hardware | Profile | Observed result |
| --- | --- | --- |
| Radeon RX 9060 XT 16 GB, Ryzen 5 9600X, 48 GB RAM | 1920x1080 output, Series S path, ray tracing off | about 25-26 FPS in a lighter cutscene and about 18-23 FPS in heavier outdoor/boat gameplay |
| Same system | lightweight boot/loading presentation in an older experimental profile | up to about 539 FPS after the presentation clock was unlocked |

Earlier light gameplay samples reached approximately 26-29 FPS, while heavy
scenes can fall below 20 FPS. Loading-screen FPS does not represent gameplay
performance. The 1.750 ms loading unlock is not enabled in the current
gameplay profile because a later live run showed 100% CPU use, only 9% GPU
use, and 143-287 ms frame times. Results depend on the scene, shader cache, driver, memory
pressure, and title version. Generated frames are not counted as real rendered
frames.

## Known limitations

- Texture streaming can pop, flicker, or arrive late.
- Some translated compute pipelines are still refused or missing.
- Trees, vegetation, distant objects, lighting, clothing, and transparent
  effects can render incorrectly.
- First runs can stutter while shaders and pipelines are compiled.
- CPU submission remains the main bottleneck in heavy scenes.
- Experimental newer profiles caused black output, severe regressions, or a
  system-wide freeze and are deliberately not included.

See [KNOWN_ISSUES.md](KNOWN_ISSUES.md) and
[PERFORMANCE.md](PERFORMANCE.md) for details.

## Requirements

- Windows 10 or 11 x64.
- A CPU with AVX2.
- Direct3D 12 GPU with Shader Model 6.6 and mesh-shader support.
- Rust and the MSVC build tools.
- A legally obtained, user-supplied title dump. No title files are included.
- The official AMD FidelityFX upscaler runtime for the optional PC upscaling
  profile. Do not download DLL files from untrusted mirrors.

## Build

From PowerShell:

    git clone REPOSITORY_URL
    Set-Location .\VIctory-AMD-Mat
    cargo build --locked --profile diag -p victory --features diagnostics

Full instructions are in [BUILDING.md](BUILDING.md).

## Run the tested 1080p profile

Keep all game files outside the repository. Supply the executable path and the
directory containing the official AMD FidelityFX runtime:

    .\scripts\Start-AMD-1080p.ps1 `
      -GameExe 'D:\LegalDump\game_scarlett_master.exe' `
      -FidelityFxDir 'D:\AMD-FidelityFX\signedbin'

The launcher uses target\diag\victory.exe by default. Pass -VictoryExe to use
another locally built executable. Press F3 in the focused game window to hide
or show the diagnostics HUD. Use -ManualStart to disable automatic Enter
presses.

## Safety and legal notice

This repository intentionally contains no game executable, title DLL, assets,
keys, saves, shader cache, pipeline cache, proprietary SDK binary, or bypass.
Users must supply legally obtained files and comply with the laws and license
terms that apply to them.

The project is not affiliated with, sponsored by, or endorsed by any game
developer, publisher, platform holder, or GPU vendor. No repository can be
guaranteed immune from a copyright complaint or takedown request. See
[DISCLAIMER.md](DISCLAIMER.md).

## License

GPL-3.0. Preserve the license, copyright notices, and source history when
redistributing modified versions.
