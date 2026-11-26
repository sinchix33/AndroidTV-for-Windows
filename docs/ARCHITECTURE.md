# Proposed Architecture

## Design principle

The PS4 port is a reference for the Android TV userspace and application experience, not a directly portable Windows executable. Its Orbis-specific launcher, payload flow, kernel, and boot integration must be replaced.

## Proposed layers

1. **Windows host application**
   - Lightweight native desktop UI.
   - Start / Stop / Restart controls.
   - Runtime configuration and log viewer.
   - Fullscreen display mode.

2. **Runtime supervisor**
   - Starts and monitors the guest environment.
   - Manages virtual disk files, memory limits, networking, and shutdown.
   - Captures logs and reports failures clearly.

3. **PC-compatible guest boot**
   - A PC-compatible Linux kernel and initramfs.
   - A minimal virtualization or machine-runtime backend appropriate for Windows 10.
   - No reuse of the PS4 kernel.

4. **Android TV guest**
   - Android TV userspace assets sourced from a legally obtained upstream image.
   - Writable persistent data kept separate from immutable system assets.
   - Input, graphics, audio, and networking integration added incrementally.

## Runtime backend

No backend has been selected or proven yet. Candidate approaches must be evaluated against:
- Windows 10 LTSC compatibility.
- The Atom x5-Z8350 hardware and available memory.
- Graphics/display support.
- Disk footprint and startup time.
- Licensing and redistribution requirements.

The project should avoid depending on the full Android Studio Emulator stack. A lightweight virtual machine backend may still be necessary because a Linux kernel cannot run as an ordinary Windows process.

## Asset handling

The upstream Android TV 16 package is PS4-oriented. Before using it:
- Verify the original package checksum.
- Inspect its contents and provenance.
- Identify the Android system image, kernel/initramfs, firmware, and PS4-specific files.
- Keep PS4-specific components out of the Windows boot path.
- Review licenses before including assets in this repository or distributing builds.

## Resource strategy

The initial proof-of-concept should use conservative, configurable memory and disk settings. The target device has approximately 4 GB RAM and limited free storage, so a fixed 32 GB guest data allocation is unsuitable without further validation. Do not promise usable performance until measured on the target hardware.

## Current state

This document describes a proposal. No layer has been implemented or validated on Windows yet.
