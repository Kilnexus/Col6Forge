# Publish docs/wiki/*.md to the GitHub wiki of this repository.
#
# GitHub creates the wiki git repository ("<owner>/<repo>.wiki.git") only after the
# first page has been created once through the web UI. If the push below fails with
# "Repository not found", open https://github.com/Kilnexus/Col6Forge/wiki, create a
# page named "Home" (any content), and run this script again; it overwrites it.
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

$wikiUrl = "https://github.com/$Repo.wiki.git"
$work = Join-Path $root "tmp/wiki-publish"
if (Test-Path $work) { Remove-Item -Recurse -Force $work }

$token = & gh auth token 2>$null
if (-not $token) { throw "gh is not authenticated; run 'gh auth login' first" }

# Non-interactive credentials: gh's credential helper is bypassed explicitly.
$gitAuth = @(
    "-c", "credential.helper=",
    "-c", "http.extraheader=AUTHORIZATION: bearer $token"
)

Write-Host "syncing $($pages.Count) pages from $src to $wikiUrl"
& git @gitAuth clone --quiet $wikiUrl $work
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Could not clone the wiki repository." -ForegroundColor Yellow
    Write-Host "GitHub only creates it after the first page exists:" -ForegroundColor Yellow
    Write-Host "  1. open https://github.com/$Repo/wiki" -ForegroundColor Yellow
    Write-Host "  2. create a page named 'Home' with any placeholder text" -ForegroundColor Yellow
    Write-Host "  3. re-run this script" -ForegroundColor Yellow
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
        exit 0
    }
    if ($DryRun) {
        Write-Host "dry run: would commit and push"
        & git status --short
        exit 0
    }
    & git -c user.name="Col6Forge Wiki" -c user.email="wiki@col6forge.invalid" commit --quiet -m "docs(wiki): sync from docs/wiki"
    & git @gitAuth push --quiet origin HEAD:master
    if ($LASTEXITCODE -ne 0) { throw "push failed" }
    Write-Host "wiki published: https://github.com/$Repo/wiki"
} finally {
    Pop-Location
}