[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.UTF8Encoding]::new($false)
[Console]::InputEncoding = $utf8
[Console]::OutputEncoding = $utf8
$OutputEncoding = $utf8

$repo = (& git rev-parse --show-toplevel 2>$null | Out-String).Trim()
if (-not $repo) { throw 'Not inside a Git worktree.' }
$repo = [IO.Path]::GetFullPath($repo).TrimEnd('\', '/')
$gitDirText = (& git rev-parse --git-dir | Out-String).Trim()
if (-not $gitDirText) { throw 'Unable to locate .git directory.' }
$gitDir = if ([IO.Path]::IsPathRooted($gitDirText)) {
    [IO.Path]::GetFullPath($gitDirText)
} else {
    [IO.Path]::GetFullPath((Join-Path $repo $gitDirText))
}

$source = Join-Path $PSScriptRoot 'pre-commit'
$target = Join-Path $gitDir 'hooks/pre-commit'
$marker = 'col6forge-selfwiki-guard'
$legacyMarker = 'col6forge-local-context-guard'

if (-not (Test-Path -LiteralPath $source -PathType Leaf)) {
    throw "Missing hook template: $source"
}
if (Test-Path -LiteralPath $target -PathType Leaf) {
    $existing = Get-Content -LiteralPath $target -Raw -Encoding UTF8
    if (-not $existing.Contains($marker) -and -not $existing.Contains($legacyMarker)) {
        throw "Refusing to overwrite an unrelated hook: $target"
    }
}

Copy-Item -LiteralPath $source -Destination $target -Force
if ([Environment]::OSVersion.Platform -ne [PlatformID]::Win32NT) {
    & chmod +x $target
    if ($LASTEXITCODE -ne 0) { throw "chmod failed for $target" }
}

& (Join-Path $PSScriptRoot 'check-selfwiki.ps1') -GitOnly
Write-Output "Installed Col6Forge SelfWiki guard: $target"
