[CmdletBinding()]
param(
    [switch]$GitOnly
)

$ErrorActionPreference = 'Stop'
$utf8 = [System.Text.UTF8Encoding]::new($false)
[Console]::InputEncoding = $utf8
[Console]::OutputEncoding = $utf8
$OutputEncoding = $utf8

$issues = New-Object 'System.Collections.Generic.List[string]'

function Add-Issue([string]$Message) {
    $issues.Add($Message)
}

function Test-PathWithin([string]$Path, [string]$Root) {
    $fullPath = [IO.Path]::GetFullPath($Path)
    $fullRoot = [IO.Path]::GetFullPath($Root).TrimEnd('\', '/')
    return $fullPath.Equals($fullRoot, [StringComparison]::OrdinalIgnoreCase) -or
        $fullPath.StartsWith($fullRoot + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)
}

function Get-RepoRelativePath([string]$Path) {
    return [IO.Path]::GetFullPath($Path).Substring($repo.Length + 1).Replace('\', '/')
}

$repo = (& git rev-parse --show-toplevel 2>$null | Out-String).Trim()
if (-not $repo) {
    throw 'Not inside a Git worktree.'
}
$repo = [IO.Path]::GetFullPath($repo).TrimEnd('\', '/')
$rootName = 'selfwiki'

Push-Location $repo
try {
    if (-not (Test-Path -LiteralPath $rootName -PathType Container)) {
        Add-Issue "missing local documentation root: $rootName/"
    }
    $tracked = @(& git ls-files -- $rootName)
    if ($LASTEXITCODE -ne 0) { throw "git ls-files failed for $rootName" }
    if ($tracked.Count -ne 0) {
        Add-Issue "$rootName/ contains tracked index entries: $($tracked -join ', ')"
    }

    $staged = @(& git diff --cached --name-only --diff-filter=ACMR -- $rootName)
    if ($LASTEXITCODE -ne 0) { throw "git diff --cached failed for $rootName" }
    if ($staged.Count -ne 0) {
        Add-Issue "$rootName/ contains staged entries: $($staged -join ', ')"
    }

    $ignored = @(& git ls-files --others --ignored --exclude-standard -- $rootName)
    if ($LASTEXITCODE -ne 0) { throw "ignored-file query failed for $rootName" }
    if ($ignored.Count -ne 0) {
        Add-Issue "$rootName/ contains ignored entries: $($ignored -join ', ')"
    }

    & git check-ignore -q --no-index -- $rootName
    if ($LASTEXITCODE -eq 0) {
        Add-Issue "$rootName/ itself is ignored"
    }

    if (-not $GitOnly -and (Test-Path -LiteralPath $rootName -PathType Container)) {
        $strictUtf8 = [System.Text.UTF8Encoding]::new($false, $true)
        $selfwikiRoot = [IO.Path]::GetFullPath((Join-Path $repo $rootName))
        $archiveRoot = Join-Path $selfwikiRoot 'archive'
        $rootReadme = Join-Path $selfwikiRoot 'README.md'
        $archiveReadme = Join-Path $archiveRoot 'README.md'

        $allowedTopLevel = @('README.md', 'architecture', 'development', 'governance', 'status', 'archive')
        foreach ($item in @(Get-ChildItem -LiteralPath $selfwikiRoot -Force)) {
            if ($allowedTopLevel -notcontains $item.Name) {
                Add-Issue "unexpected SelfWiki top-level entry: $($item.Name)"
            }
        }

        if (-not (Test-Path -LiteralPath $archiveRoot -PathType Container)) {
            Add-Issue 'selfwiki/archive/ is missing'
        }
        if (-not (Test-Path -LiteralPath $rootReadme -PathType Leaf)) {
            Add-Issue 'selfwiki/README.md is missing'
        }
        if (-not (Test-Path -LiteralPath $archiveReadme -PathType Leaf)) {
            Add-Issue 'selfwiki/archive/README.md is missing'
        }

        $allFiles = @(Get-ChildItem -LiteralPath $selfwikiRoot -File -Recurse -Force)
        foreach ($file in $allFiles) {
            $bytes = [IO.File]::ReadAllBytes($file.FullName)
            $relative = Get-RepoRelativePath $file.FullName
            if ($bytes.Length -ge 3 -and $bytes[0] -eq 0xEF -and $bytes[1] -eq 0xBB -and $bytes[2] -eq 0xBF) {
                Add-Issue "$relative has a UTF-8 BOM"
            }
            try {
                $text = $strictUtf8.GetString($bytes)
            } catch {
                Add-Issue "$relative is not strict UTF-8"
                continue
            }
            if ($text -match '[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]') {
                Add-Issue "$relative contains forbidden control characters"
            }
            if ($bytes -contains 13) {
                Add-Issue "$relative is not LF-normalized"
            }
            if ($bytes.Length -eq 0 -or $bytes[$bytes.Length - 1] -ne 10) {
                Add-Issue "$relative has no final newline"
            }
        }

        $activeMarkdown = @(
            Get-ChildItem -LiteralPath $selfwikiRoot -File -Filter '*.md' -Recurse -Force |
                Where-Object { -not (Test-PathWithin $_.FullName $archiveRoot) }
        )
        foreach ($file in $activeMarkdown) {
            $relative = Get-RepoRelativePath $file.FullName
            $text = [IO.File]::ReadAllText($file.FullName, $strictUtf8)
            if ($text -notmatch '(?m)^\u72B6\u6001\uFF1A[^\r\n]+$') {
                Add-Issue "$relative has no status field"
            }

            $dateMatch = [regex]::Match($text, '(?m)^(?:\u6700\u8FD1\u6838\u9A8C|\u6838\u9A8C\u65E5\u671F)\uFF1A(\d{4}-\d{2}-\d{2})\s*$')
            if (-not $dateMatch.Success) {
                Add-Issue "$relative has no YYYY-MM-DD verification date"
            } else {
                $parsedDate = [datetime]::MinValue
                $validDate = [datetime]::TryParseExact(
                    $dateMatch.Groups[1].Value,
                    'yyyy-MM-dd',
                    [Globalization.CultureInfo]::InvariantCulture,
                    [Globalization.DateTimeStyles]::None,
                    [ref]$parsedDate
                )
                if (-not $validDate) {
                    Add-Issue "$relative has an invalid verification date: $($dateMatch.Groups[1].Value)"
                }
            }

            if ($file.BaseName -match '(?i)addendum') {
                Add-Issue "$relative is an addendum in the current documentation layer"
            }
        }

        $indexedPages = [Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        if (Test-Path -LiteralPath $rootReadme -PathType Leaf) {
            $readmeText = [IO.File]::ReadAllText($rootReadme, $strictUtf8)
            foreach ($match in [regex]::Matches($readmeText, '\[[^\]]*\]\(([^)]+)\)')) {
                $target = $match.Groups[1].Value.Trim('<', '>')
                if ($target -match '^(https?|mailto):' -or $target.StartsWith('#')) { continue }
                $pathPart = ($target -split '#', 2)[0]
                if (-not $pathPart) { continue }
                try {
                    $resolved = [IO.Path]::GetFullPath((Join-Path $selfwikiRoot $pathPart))
                } catch {
                    continue
                }
                if ((Test-PathWithin $resolved $selfwikiRoot) -and [IO.Path]::GetExtension($resolved) -eq '.md') {
                    $null = $indexedPages.Add($resolved)
                }
            }
        }

        $requiredIndexTargets = @($activeMarkdown | Where-Object {
            -not $_.FullName.Equals($rootReadme, [StringComparison]::OrdinalIgnoreCase)
        })
        if (Test-Path -LiteralPath $archiveReadme -PathType Leaf) {
            $requiredIndexTargets += Get-Item -LiteralPath $archiveReadme
        }
        foreach ($file in $requiredIndexTargets) {
            if (-not $indexedPages.Contains($file.FullName)) {
                Add-Issue "selfwiki/README.md does not index $(Get-RepoRelativePath $file.FullName)"
            }
        }

        $linkFiles = @($activeMarkdown)
        if (Test-Path -LiteralPath $archiveReadme -PathType Leaf) {
            $linkFiles += Get-Item -LiteralPath $archiveReadme
        }
        foreach ($file in $linkFiles) {
            $text = [IO.File]::ReadAllText($file.FullName, $strictUtf8)
            $relative = Get-RepoRelativePath $file.FullName
            foreach ($match in [regex]::Matches($text, '\[[^\]]*\]\(([^)]+)\)')) {
                $target = $match.Groups[1].Value.Trim('<', '>')
                if ($target -match '^(https?|mailto):' -or $target.StartsWith('#')) { continue }
                if ($target -match '^/?[A-Za-z]:[\\/]' -or $target.StartsWith('/')) {
                    Add-Issue "$relative uses an absolute local link: $target"
                    continue
                }
                $pathPart = ($target -split '#', 2)[0]
                if (-not $pathPart) { continue }
                try {
                    $resolved = [IO.Path]::GetFullPath((Join-Path $file.DirectoryName $pathPart))
                } catch {
                    Add-Issue "$relative has an invalid link target: $target"
                    continue
                }
                if (-not (Test-PathWithin $resolved $repo)) {
                    Add-Issue "$relative has a link outside the repository: $target"
                    continue
                }
                if (-not (Test-Path -LiteralPath $resolved)) {
                    Add-Issue "$relative has a missing link target: $target"
                }
            }
        }
    }

    if ($issues.Count -ne 0) {
        foreach ($issue in $issues) {
            [Console]::Error.WriteLine("SelfWiki guard: $issue")
        }
        throw 'Col6Forge SelfWiki validation failed.'
    }

    $mode = if ($GitOnly) { 'git invariants' } else { 'git, layout, metadata, encoding, index, and active links' }
    Write-Output "Col6Forge SelfWiki OK ($mode)."
    $global:LASTEXITCODE = 0
} finally {
    Pop-Location
}
