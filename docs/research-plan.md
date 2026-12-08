# R6 research plan: the shell and the management surface

Baseline: the paper's (Windows 10 IoT Enterprise LTSC 2021, build 19044). Windows 11 is "not run"
until the same tools run there.

## Questions
1. How much of Windows administration is reachable only through PowerShell?
2. Can a typed, shell-neutral schema of management operations be extracted mechanically from
   what Windows already ships (cmdlet metadata, CDXML, WMI/CIM classes)?
3. What does the choice of shell cost and gain: startup, memory, length of everyday tasks?
4. Can a short-syntax shell reuse PowerShell's cmdlets as a backend at an acceptable cost per call?

## Preregistered hypotheses
| # | Hypothesis | Measurement | Result file |
|---|---|---|---|
| H1 | Most inbox modules are thin CDXML/WMI wrappers, so their schema can be extracted mechanically | inventory of every command: implementation kind | `mgmt-inventory-*.json` |
| H2 | Few cmdlets declare `OutputType`; adapters need runtime sampling | same inventory | `mgmt-inventory-*.json` |
| H3 | Some administrative operations are reachable only through PowerShell | catalog of operations and their entry points (cmdlet, native exe, WMI, GUI) | `mgmt-catalog-*.json` |
| H4 | `pwsh` starts ≥10× slower than `nu` and `cmd` | cold/warm start, N≥30, p50/p95, RSS | `shell-startup-*.json` |
| H5 | The same task in Nushell is ≥40 % shorter than full-syntax PowerShell and close to aliased PowerShell | task catalog, each variant checked for the same output | `shell-tasks-*.json` |
| H6 | Calling PowerShell from another shell costs much per call; a persistent host brings it below a few ms | prototype benchmark | `pwsh-backend-*.json` |
| H7 | Windows PowerShell 5.1 cannot be removed as a package (D3) | probe: files, servicing component | `ps51-probe-*.json` |

A hypothesis is reported as supported, refuted or not run. Thresholds above are fixed before
measuring and are not moved afterwards.

## Candidate capability cards (in the paper, all starting as `hypothesis`)
| Card | Expected level | Note |
|---|---|---|
| `shell.default-choice` | D1 | Windows Terminal default profile + winget at setup |
| `shell.pwsh7`, `shell.nushell` | D1 | file checks |
| `shell.ps51-optional` | D3 | system component serviced by Windows Update |
| `shell.startup-aot` | measured | shell start under 50 ms |
| `shell.remoting-ssh` | D0/D1 | OpenSSH client inbox, server optional |
| `shell.capabilities` | D3 | scripts declare what they may touch |
| `mgmt.schema` | D1 generated / D3 official | |
| `mgmt.adapters` | D1 | short commands over cmdlets, this prototype |
| `mgmt.structured-native` | D3 | `netsh`, `sc`, `reg` with JSON output |
| `family.no-shell-for-child` | D0/D1 | AppLocker / App Control: no shell on child accounts |

## Prior art to review
DSC v3 (resource manifests with JSON Schema), WMI/CIM schemas (`Get-CimClass`), PowerShell
Crescendo, libxo (FreeBSD), jc, Nushell, xonsh, Elvish, Murex, Oils/YSH, fish; AMSI, Constrained
Language Mode, sudo for Windows.

## Phases
0. Repository and submodule (this commit); R6 ADR and cards in the paper.
1. Inventory and startup benchmark (H1, H2, H4, H7).
2. Task and operation catalogs (H3, H5).
3. Prototype: Nushell commands generated from cmdlet metadata, persistent PowerShell host (H6).
4. A Dev recipe with shell choice, run on a clean VM (`recipe-tested`).
