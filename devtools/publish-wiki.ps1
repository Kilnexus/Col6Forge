# Publish docs/wiki/*.md to the GitHub wiki of this repository.
#
# GitHub creates the wiki git repository ("<owner>/<repo>.wiki.git") only after the
# first page has been created once through the web UI. If this script reports that
# the wiki repository does not exist, open
#   https://github.com/Kilnexus/Col6Forge/wiki
# create a page named "Home" (any content) and run the script again; it overwrites it.
#
# Credentials come from `gh auth token`; the system git credential manager and any
# URL rewrites are bypassed so the push cannot hang on a password prompt.
param(
    [string]$Repo = "Kilnexus/Col6Forge",
    [string]$Source = "docs/wiki",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root $Source
if (-not (Test-Path $src)) { throw "wiki source not found: $src" }

$pages = Get-ChildItem $src -Filter *.md -File
if ($pages.Count -eq 0) { throw "no wiki pages under $src" }

$token = (& gh auth token 2>$null | Out-String).Trim()
if (-not $token) { throw "gh is not authenticated; run 'gh auth login' first" }

$env:GIT_TERMINAL_PROMPT = "0"
$env:GIT_CONFIG_GLOBAL = if ($IsWindows) { "NUL" } else { "/dev/null" }
$wikiUrl = "https://x-access-token:$token@github.com/$Repo.wiki.git"
$work = Join-Path $root "tmp/wiki-publish"
if (Test-Path $work) { Remove-Item -Recurse -Force $work }

Write-Host "syncing $($pages.Count) pages from $src to https://github.com/$Repo.wiki.git"
& git clone --quiet $wikiUrl $work
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "The wiki repository does not exist yet." -ForegroundColor Yellow
    Write-Host "GitHub creates it only after the first page has been created in the web UI:" -ForegroundColor Yellow
    Write-Host "  1. open https://github.com/$Repo/wiki" -ForegroundColor Yellow
    Write-Host "  2. create a page named 'Home' with any placeholder text" -ForegroundColor Yellow
    Write-Host "  3. re-run this script (it overwrites the placeholder)" -ForegroundColor Yellow
    exit 1
}

foreach ($page in $pages) {
    Copy-Item $page.FullName (Join-Path $work $page.Name) -Force
}

Push-Location $work
try {
    & git add --all
    $status = & git status --porcelain
    if (-not $status) {
        Write-Host "wiki already up to date"
        return
    }
    if ($DryRun) {
        Write-Host "dry run: would commit and push"
        & git status --short
        return
    }
    & git -c user.name="Col6Forge Wiki" -c user.email="wiki@col6forge.invalid" commit --quiet -m "docs(wiki): sync from docs/wiki"
    & git push --quiet origin HEAD:master
    if ($LASTEXITCODE -ne 0) { throw "push failed" }
    Write-Host "wiki published: https://github.com/$Repo/wiki"
} finally {
    Pop-Location
}