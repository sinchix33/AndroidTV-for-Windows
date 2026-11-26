# Project Progress

Last updated: 2026-11-27

## Overall status

**Current phase: 2 / 8 — PC boot proof-of-concept (in progress)**

Phase 1 research review has been recorded. Phase 2 preparation and test design are underway. No Android image has been downloaded, extracted, or booted in this session.

## Phase tracker

| Phase | Description | Status |
|---|---|---|
| 1 | Source and architecture review | Research review recorded |
| 2 | PC boot proof-of-concept | In progress — test plan prepared; no boot test yet |
| 3 | Minimal Windows runtime | Not started |
| 4 | Native Windows UI | Not started |
| 5 | Display, input, audio, networking | Not started |
| 6 | Resource/performance optimization | Not started |
| 7 | Packaging and installer | Not started |
| 8 | Compatibility testing and documentation | Not started |

## Verified environment constraints

Target test device reported by the project owner:
- ASUS Transformer Book T101HA
- Windows 10 Enterprise LTSC 21H2, 64-bit
- Intel Atom x5-Z8350, 4 cores / 4 threads
- Approximately 4 GB RAM
- Approximately 14.3 GB free on C: at the time of inspection
- Intel integrated graphics
- 800 × 1280 display

These are reported device details, not a guarantee that the runtime will be compatible or performant.

## Upstream reference facts reviewed

- Upstream repository: https://github.com/odiecay/android-tv-ps4
- Android TV 16 v0.1 release: https://github.com/odiecay/android-tv-ps4/releases/tag/v0.1
- Expected Android TV 16 v0.1 package SHA-256:
  `7a930b70d4eef5c9c3e48db7e18db5e803a43d190b4176bb41120da7d7a1ad2f`
- The PS4 release uses a PS4-specific boot chain and kernel; these cannot be used directly as a Windows/PC runtime.
- Package extraction and exact asset validation have not yet been performed.
- The upstream release documents limitations, including software-based video decoding and some restart/display edge cases.

## Phase 2 plan

See:
- [docs/PHASE_02_PLAN.md](docs/PHASE_02_PLAN.md)
- [PHASE_02_REPORT.txt](PHASE_02_REPORT.txt)

QEMU/WHPX is currently only a candidate backend. QEMU documentation describes WHPX support on x86_64 Windows and says its Windows backend is tested from Windows 10 version 2004 onward. This is not proof of compatibility with the target hardware or Android guest.

Reference: https://www.qemu.org/docs/master/system/whpx.html

## Current blockers / decisions

1. Obtain the upstream package locally and verify its checksum before extraction.
2. Review licenses and provenance before copying or redistributing any assets.
3. Inspect the extracted Android system image and determine its filesystem/layout.
4. Select and validate a PC-compatible kernel/initramfs and boot strategy.
5. Establish whether the target device can boot the proof-of-concept within its memory and storage limits.

## Evidence policy

A phase is marked complete only after its stated tests have actually been run and their outputs recorded. Planned work is never described as verified work.
