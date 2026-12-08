# ADR 0001: powershellx is the reference implementation of track R6

**Status:** accepted · **Date:** 2026-12-08

## Context
The *Windows AOT* working paper (`windows-aot-proposal`) runs research tracks R1–R5 on a
Windows 10 IoT Enterprise LTSC 2021 baseline. Its Unified User Layer (R2) has a reference
implementation, SELF, inside the paper's repository.

The project owner's direction (2026-12-08):
- the command line on Windows (PowerShell's verbosity, its role as the only convenient door to
  administration) becomes a research track next to the paper, not a separate project;
- the two repositories must work together; this one is a submodule of the paper;
- PowerShell must stay as a compatibility layer;
- edition priority: Family first, then Dev (where shell choice belongs), then Desktop. Server is
  out of scope for now.

## Decision
- This repository is the reference implementation of **R6: the shell and the management
  surface**, mounted in the paper as `modules/powershellx`.
- The paper owns the claims: R6 capability cards live in the paper's `research/capabilities/`.
  This repository owns the tools, the prototype and the raw results.
- Results reach the paper only through `scripts/export-results.ps1`, as committed JSON files that
  the cards cite as evidence.
- The paper's rules apply here: tools are read-only unless a separate, confirm-gated script says
  otherwise; unreadable values are `null`, never zero; what was not run is reported as not run;
  shipped binaries stay Native AOT clean.
- One namespace across tracks: `settings.*` (R3), `user.*` and `guardian.*` (R2), `mgmt.*` (R6).
  An operation such as adding a child account is one typed operation, callable from a GUI, any
  shell or MDM.

## Consequences
- A change of the paper's card format or result conventions is a change here too.
- The prototype may host PowerShell (to reuse its cmdlets) but must not require it in editions
  that block shells, such as child accounts in the Family edition.
