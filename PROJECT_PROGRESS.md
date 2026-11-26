# Project Progress

Last updated: 2026-11-27

## Overall status

**Current phase: 1 / 8 — Source and architecture review**

The upstream repository and Android TV 16 v0.1 release metadata have been reviewed. This is a research milestone only; no runtime build, image extraction, or Windows boot test has been completed.

## Phase tracker

| Phase | Description | Status |
|---|---|---|
| 1 | Source and architecture review | Research review completed; implementation not started |
| 2 | PC boot proof-of-concept | Not started |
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
- The PS4 release uses a PS4-specific boot chain and kernel; these cannot be used directly as a Windows runtime.
- The package contains Android runtime assets, but extraction and exact asset validation have not yet been performed.
- The upstream release documents limitations, including software-based video decoding and some restart/display edge cases.

## Current blockers / decisions

1. Obtain the upstream package locally and verify its checksum before extraction.
2. Review upstream licenses and provenance before copying or redistributing any assets.
3. Select and validate a PC-compatible kernel/runtime approach.
4. Establish whether the target device can boot the proof-of-concept within its storage and memory limits.

## Evidence policy

A phase is marked complete only after its stated tests have actually been run and their outputs recorded. Planned work is never described as verified work.
