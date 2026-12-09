# powershellx

> **Research prototype.** Hypothetical proposal; independent work, not affiliated with, endorsed by,
> or submitted to Microsoft. "Windows" and "PowerShell" name the products it is about.

`powershellx` is the reference implementation of research track **R6: the shell and the
management surface** of the *Windows AOT* working paper (`windows-aot-proposal`, where this
repository is mounted as the submodule `modules/powershellx`).

The paper asks what Windows would look like if every edition were composed ahead of time from a
small base and packages. R6 asks the same of the command line:

- **Choice, not lock-in.** A developer edition lets you pick the default shell at setup
  (PowerShell 7, Nushell, bash in WSL, …). Windows PowerShell 5.1 stays, as a compatibility
  package rather than the only door to system management.
- **One typed management surface.** Today most administration of Windows is reachable
  conveniently only through PowerShell cmdlets. R6 proposes a shell-neutral, typed schema of
  management operations (`mgmt.*`) from which commands for any shell, and bindings for any
  language, are generated, next to the paper's existing namespaces for settings (`settings.*`)
  and user decisions (`user.*`, `guardian.*`).
- **Measured, not claimed.** Every statement is a hypothesis until a tool in this repository
  measures it on the paper's baseline machine (Windows 10 IoT Enterprise LTSC 2021).

## Status

Nothing is built yet. The research plan and its preregistered hypotheses are in
[`docs/research-plan.md`](docs/research-plan.md); the decision that set up this repository is
[`docs/adr/0001-r6-reference-implementation.md`](docs/adr/0001-r6-reference-implementation.md).

## How it works with the paper

```text
windows-aot-proposal/              the paper: capability map, editions, compiler (aot)
  research/capabilities/shell.*    R6 capability cards cite evidence files ...
  research/results/                ... that this repository produces
  modules/powershellx/  ──────────  this repository
      results/*.json               raw results of the R6 tools
      scripts/export-results.ps1   copies them into the paper's research/results/
```

The paper's compiler (`aot paper check`) enforces that a card's evidence file exists, so a card
moves from `hypothesis` to `measured` only after a result from here has been exported.

## Repository

```text
docs/       research plan, decision records
results/    raw JSON results (tool version, OS build, never user names)
scripts/    export of results into the parent paper
```

## Licence

Public domain. Everything written for this project (text, data and code) is dedicated to the public domain under [CC0 1.0](LICENSE): no rights are claimed, and anyone may copy, change and use it for any purpose without asking. Third-party material keeps its own licence; it is listed in [`CREDITS.md`](CREDITS.md) and marked file by file in [`REUSE.toml`](REUSE.toml).

If you think I deserve a contribution, please put my name somewhere in credits list. That should warm my heart <3
