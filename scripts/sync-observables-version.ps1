#Requires -Version 7.0
<#
.SYNOPSIS
    Syncs the Observables version referenced by this repository.

.DESCRIPTION
    Updates the release variable in .vitepress/observables-version.ts.
    VitePress uses this value for the %%OBS_VERSION%% token in markdown.

    The Observables release workflow uses this script to open a bump PR
    after a stable release. The version drift workflow checks the result.

.EXAMPLE
    pwsh scripts/sync-observables-version.ps1 -Version 0.5.0
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Version
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

if ($Version -notmatch '^\d+\.\d+\.\d+(-[0-9A-Za-z.-]+)?$') {
    throw "Invalid version '$Version' (expected semver like 0.5.0 or 0.5.0-preview1)."
}

$repoRoot = Split-Path -Parent $PSScriptRoot
$sourceFile = Join-Path $repoRoot '.vitepress/observables-version.ts'
$sourceText = [System.IO.File]::ReadAllText($sourceFile)
$current = [regex]::Match($sourceText, "(?m)^export const observablesVersion\s*=\s*'([^']+)'").Groups[1]
if (-not $current.Success) {
    throw 'Could not read observablesVersion from .vitepress/observables-version.ts.'
}

if ($current.Value -eq $Version) {
    Write-Host "Already at $Version; nothing to do."
    return
}

$updated = $sourceText.Remove($current.Index, $current.Length).Insert($current.Index, $Version)
[System.IO.File]::WriteAllText($sourceFile, $updated, [System.Text.UTF8Encoding]::new($false))
Write-Host "Synced Observables version $($current.Value) -> $Version."
