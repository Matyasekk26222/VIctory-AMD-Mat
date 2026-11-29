# Building from source

## Prerequisites

- Windows 10 or 11 x64
- Visual Studio Build Tools with the Desktop development with C++ workload
- The Rust toolchain selected by rust-toolchain.toml
- Git
- A Direct3D 12 driver supporting Shader Model 6.6

## Build commands

Open a Developer PowerShell and run:

    cargo build --locked --profile diag -p victory --features diagnostics

The default launcher expects:

    target\diag\victory.exe

For a normal optimized release build, use:

    cargo build --locked --release -p victory

## Tests

Run the library tests serially when validating global renderer state:

    cargo test --workspace --locked -- --test-threads=1

The build and unit tests do not prove that every title scene renders correctly.
A live rendering test is still required after each shader, resource-lifetime,
queue-synchronization, or texture-streaming change.

## FidelityFX runtime

The repository does not redistribute proprietary or prebuilt runtime DLLs.
Obtain the signed runtime from an official AMD source, keep it outside the
repository, and pass its directory to Start-AMD-1080p.ps1.

Never replace an AMD display-driver DLL. The RDNA4 fix in this branch changes
the generated DXIL rather than patching amdxc64.dll.
