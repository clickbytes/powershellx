<#
.SYNOPSIS
  Copy this repository's results/*.json into the parent paper's research/results/.

.DESCRIPTION
  By default the target is the paper that contains this repository as the submodule
  modules/powershellx. Existing files are overwritten only with -Force. Supports -WhatIf.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$Target = (Join-Path $PSScriptRoot '..\..\..\research\results'),
    [switch]$Force
)
$ErrorActionPreference = 'Stop'

$source = Join-Path $PSScriptRoot '..\results'
if (-not (Test-Path $Target -PathType Container)) {
    throw "Target '$Target' not found. Run from the submodule inside the paper, or pass -Target."
}

$files = Get-ChildItem $source -Filter *.json -File -ErrorAction SilentlyContinue
if (-not $files) { Write-Host 'No results to export.'; return }

foreach ($f in $files) {
    $dest = Join-Path $Target $f.Name
    if ((Test-Path $dest) -and -not $Force) {
        Write-Warning "Skipped $($f.Name): exists in the target (use -Force)."
        continue
    }
    if ($PSCmdlet.ShouldProcess($dest, "Copy $($f.Name)")) {
        Copy-Item $f.FullName $dest -Force
        Write-Host "Exported $($f.Name)"
    }
}
