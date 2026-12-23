# Changelog

All notable changes to this tap are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.0.0/). The tap itself is not
versioned: entries are dated and name the formula or cask version they ship.
Release automation in the upstream repositories also bumps some formulas directly;
those bumps are recorded in git history.

## [Unreleased]

## 2026-12-23

### Changed
- `bulwark` formula and cask bumped to 0.13.0 (a stopped or disconnected `bulwark ssh` run stops the remote
  agent; `launch` starts with its default audit settings; macOS runs verify the gate's signature).

## 2026-11-20

### Changed
- `bulwark` formula and cask bumped to 0.12.0 (a dropped agent gets its own `HOME`, `USER` and
  `LOGNAME`; launcher descriptors are closed before the agent runs; macOS `install-root` verifies
  the gate's code signature).

## 2026-11-18

### Changed
- `bulwark` formula and cask bumped to 0.11.1 (macOS: `install-root` now leaves the whole gate
  bundle root-owned, so the installed engine starts its gate).

## 2026-11-17

### Changed
- `bulwark` formula and cask bumped to 0.11.0. The formula's caveats now tell users to run
  `install-root` once: from 0.11.0 bulwark refuses to run as root from the Homebrew prefix,
  because a non-root user can modify it.

## 2026-10-30

### Changed
- `bulwark` formula and cask bumped to 0.10.0. The macOS tarballs bundle a freshly
  built, signed and notarized Endpoint Security gate app; the cask installs the signed,
  notarized and stapled `.pkg`.

## 2026-10-27

### Changed
- `workledger` formula ships 0.61.0.

## 2026-10-25

### Changed
- `workledger` formula (0.60.1) takes the canonical shape the shared release publisher
  writes: it declares `license "Proprietary"`, requires `rbconfig` explicitly, and its
  description reads "System of record for AI-assisted work: work orders, claims,
  evidence, sign-off". Download URLs and checksums are unchanged.

## 2026-10-16

### Changed
- `bulwark` formula and cask bumped to 0.9.3 (security release). The macOS
  tarballs bundle the signed and notarized Endpoint Security gate app; the cask
  installs the signed, notarized and stapled `.pkg`.
