#requires -Version 5.1
<#
.SYNOPSIS
    Restore the project-local Zig toolchain under toolchain\zig\<version>.

.DESCRIPTION
    Col6Forge builds with a pinned Zig compiler that lives inside the checkout.
    This script copies a matching Zig distribution (zig.exe + lib) from a local
    installation into the project, then verifies `zig version`.

    Nothing is committed: toolchain\zig\ is ignored on purpose. Run this script
    once per clone (or after deleting the toolchain folder).

.PARAMETER Version
    Zig version to vendor. Must match build.zig.zon's minimum_zig_version.

.PARAMETER Source
    Directory that contains zig.exe and lib\ (a Zig distribution root).
    Defaults to the zvm install for this user, then to `zig` resolved on PATH.

.PARAMETER Force
    Re-copy even if a toolchain of the right version already exists.

.EXAMPLE
    powershell -NoProfile -File scripts\bootstrap-toolchain.ps1

.EXAMPLE
    powershell -NoProfile -File scripts\bootstrap-toolchain.ps1 -Source 'D:\zig\0.17.1' -Force
#>
[CmdletBinding()]
param(
    [string] $Version = '0.17.1',
    [string] $Source,
    [switch] $Force
)

$ErrorActionPreference = 'Stop'

$root = Split-Path -Parent $PSScriptRoot
$dest = Join-Path $root (Join-Path 'toolchain\zig' $Version)
$destExe = Join-Path $dest 'zig.exe'
$destLib = Join-Path $dest 'lib'

function Get-ZigVersion {
    param([string] $Exe)
    try {
        $output = & $Exe version 2>$null
        if ($LASTEXITCODE -ne 0) { return $null }
        return ($output | Select-Object -First 1).ToString().Trim()
    } catch {
        return $null
    }
}

if ((Test-Path $destExe) -and (Test-Path $destLib) -and -not $Force) {
    $found = Get-ZigVersion -Exe $destExe
    if ($found -eq $Version) {
        Write-Host "[toolchain] OK: $destExe (zig $found)"
        exit 0
    }
    Write-Host "[toolchain] existing toolchain reports '$found', expected '$Version'; use -Force to replace" -ForegroundColor Yellow
    exit 1
}

# Resolve a source distribution: explicit -Source, then zvm, then PATH.
$candidates = @()
if ($Source) {
    $candidates += $Source
}
if ($env:USERPROFILE) {
    $candidates += (Join-Path $env:USERPROFILE ".zvm\$Version")
}
$onPath = Get-Command zig -ErrorAction SilentlyContinue
if ($onPath -and $onPath.Source) {
    $candidates += (Split-Path -Parent $onPath.Source)
}

$resolved = $null
foreach ($candidate in $candidates) {
    if (-not (Test-Path $candidate)) { continue }
    $exe = Join-Path $candidate 'zig.exe'
    if (-not (Test-Path $exe)) { continue }
    if (-not (Test-Path (Join-Path $candidate 'lib'))) { continue }
    $candidateVersion = Get-ZigVersion -Exe $exe
    if ($candidateVersion -ne $Version) {
        Write-Verbose "[toolchain] skip $candidate (zig $candidateVersion)"
        continue
    }
    $resolved = $candidate
    break
}

if (-not $resolved) {
    throw "No Zig $Version distribution found. Pass -Source <dir containing zig.exe and lib>. Tried: $($candidates -join ', ')"
}

Write-Host "[toolchain] copying Zig $Version from $resolved -> $dest"
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
New-Item -ItemType Directory -Force -Path $dest | Out-Null

if (Get-Command robocopy -ErrorAction SilentlyContinue) {
    & robocopy $resolved $dest /E /XD doc /NFL /NDL /NJH /NJS /NP /R:1 /W:1 | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "robocopy failed with exit code $LASTEXITCODE" }
} else {
    Copy-Item -Path (Join-Path $resolved '*') -Destination $dest -Recurse -Force
    $doc = Join-Path $dest 'doc'
    if (Test-Path $doc) { Remove-Item -Recurse -Force $doc }
}

$found = Get-ZigVersion -Exe $destExe
if ($found -ne $Version) {
    throw "vendored toolchain verification failed: expected '$Version', got '$found'"
}

$sizeMb = [math]::Round(((Get-ChildItem $dest -Recurse -File | Measure-Object Length -Sum).Sum / 1MB), 1)
Write-Host "[toolchain] OK: $destExe (zig $found, $sizeMb MB)"
