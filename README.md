# AndroidTV-for-Windows

A Windows-native launcher and lightweight runtime project intended to bring the Android TV 16 environment from [android-tv-ps4](https://github.com/odiecay/android-tv-ps4) to compatible Windows PCs.

## Project status

**Early research / proof-of-concept stage.** No Android image has yet been extracted or booted on Windows. The PS4 kernel and PS4-specific boot chain are not Windows-compatible and will not be reused as-is.

## Goals

- Provide a simple Windows desktop interface to start, stop, and configure the runtime.
- Reuse the Android TV userspace assets from the upstream release where licensing and technical compatibility permit.
- Use a PC-compatible Linux kernel and a minimal runtime/virtualization layer.
- Keep resource use configurable for low-spec Windows devices.
- Document every phase and verify claims with reproducible tests.

## Non-goals

- This is not an Android Studio Emulator distribution.
- This project does not run the PS4 kernel or Orbis binaries on Windows.
- No performance or hardware-compatibility guarantees are made before testing.

## Upstream reference

- Project: https://github.com/odiecay/android-tv-ps4
- Android TV 16 release: https://github.com/odiecay/android-tv-ps4/releases/tag/v0.1

The upstream Android TV 16 package includes PS4-specific components. The exact Android userspace image and its redistribution terms must be reviewed before bundling or distributing any extracted assets.

## Planned phases

1. Source and architecture review.
2. PC boot proof-of-concept using a legally obtained Android TV image.
3. Minimal Windows runtime.
4. Native Windows user interface.
5. Display, input, audio, and networking integration.
6. Resource and performance optimization.
7. Packaging and installer.
8. Compatibility testing and documentation.

See [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md) for verified progress and open blockers.
