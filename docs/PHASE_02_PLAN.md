# Phase 02 — PC Boot Proof-of-Concept Plan

**Status:** IN PROGRESS — preparation and test design only  
**Last updated:** 2026-11-27

## Objective

Determine whether the Android TV 16 userspace from the upstream PS4 project can be booted on a PC-compatible x86_64 guest stack. This phase is a technical proof-of-concept, not the Windows launcher implementation.

## Important separation

The upstream PS4 package is not a PC bootable image. Its PS4 kernel, Orbis integration, payload loader, and console-specific firmware must not be passed to a PC VM as if they were generic PC components.

The proof-of-concept must use:
- a PC-compatible x86_64 kernel and boot configuration;
- a compatible initramfs / Android boot arrangement;
- Android TV userspace assets extracted from a verified upstream package;
- a disposable, separately stored writable data image.

## Proposed test sequence

### Test 2.1 — Acquire and verify the upstream package

Use the Android TV 16 v0.1 package from the upstream release page. Verify the SHA-256 before extraction.

Expected upstream package SHA-256:

`7a930b70d4eef5c9c3e48db7e18db5e803a43d190b4176bb41120da7d7a1ad2f`

PowerShell:

```powershell
$Pkg = "D:\AndroidTV\Android-TV-for-PS4-16-v0.1.pkg"
Get-FileHash -Algorithm SHA256 $Pkg
```

The displayed hash must match exactly. If it does not, stop and reacquire the package.

### Test 2.2 — Extract and inventory

Follow the upstream extraction instructions and use the upstream verification script. These commands are intended for a Linux x86-64 environment with the upstream toolchain available; they are not Windows PowerShell commands.

```bash
export ATV_PKG="/path/to/Android-TV-for-PS4-16-v0.1.pkg"
python3 releases/android16/scripts/verify-release.py --pkg "$ATV_PKG"
"$ATV_SDK/bin/linux/PkgTool.Core" pkg_extract "$ATV_PKG" build/extracted
python3 releases/android16/scripts/verify-release.py --assets build/extracted/uroot/assets
```

Record:
- extracted file list and sizes;
- location and format of the Android system image;
- kernel and initramfs files;
- firmware and PS4-only components;
- license / provenance notes for each asset intended for reuse.

Do not upload copyrighted upstream binaries or full disk images into this repository unless redistribution permission is established.

### Test 2.3 — Identify the PC boot path

The upstream PS4 kernel is excluded. Evaluate a PC-compatible x86_64 kernel and Android boot configuration that can mount the extracted Android system image.

Required evidence before attempting a boot:
- kernel architecture and configuration;
- initramfs contents and mount strategy;
- system image filesystem and partition layout;
- required firmware and device nodes;
- graphics mode supported by the virtual machine.

No exact QEMU boot command is approved yet because the PC kernel, initramfs, and system-image layout have not been identified.

### Test 2.4 — QEMU backend evaluation

QEMU with WHPX is a candidate backend, not yet selected. Current QEMU documentation describes WHPX as its Windows hardware-acceleration backend and documents testing on x86_64 from Windows 10 version 2004 onward. The target Windows 10 LTSC 21H2 version is within that OS generation, but this alone does not prove that the target hardware or guest will work.

Reference: https://www.qemu.org/docs/master/system/whpx.html

A software-emulation fallback may be useful for diagnosis but is not expected to provide acceptable interactive performance on a low-power Atom device.

### Test 2.5 — Boot acceptance criteria

A successful proof-of-concept requires recorded evidence for all of the following:
1. Guest kernel starts without using PS4-specific boot components.
2. Android init reaches a stable userspace state.
3. Android TV launcher or a clearly identified Android TV home activity appears.
4. Input works sufficiently to navigate the home screen.
5. Guest can shut down cleanly and restart at least once.
6. Logs and exact launch configuration are saved in the phase report.

A kernel splash or partial boot log alone is not a pass.

## Target-device constraints

Reported test device:
- Intel Atom x5-Z8350, 4 cores / 4 threads;
- approximately 4 GB RAM;
- approximately 14.3 GB free storage at the last inspection;
- Windows 10 Enterprise LTSC 21H2, 64-bit.

These constraints make storage footprint and memory pressure first-class test criteria. Do not preallocate the upstream 32 GiB persistent-data size on this device. Start with a small dynamically allocated test disk, subject to Android's actual minimum requirements.

## Deliverables

- package hash verification output;
- extraction inventory;
- PC kernel/initramfs selection note;
- reproducible launch command;
- boot logs and screenshots;
- updated `PHASE_02_REPORT.txt`;
- updated `PROJECT_PROGRESS.md`.

## Current result

No package has been downloaded or extracted in this development session. No PC kernel has been selected, and no boot attempt has been performed. Phase 02 remains in progress.
