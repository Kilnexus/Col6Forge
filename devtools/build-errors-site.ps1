# Build the static "CF error code lookup" site served by GitHub Pages.
#
# Inputs (all public):
#   docs/errors.md                      generated catalog: code, stage, default message
#   tests/diagnostic_golden/*.diag      golden diagnostic text (examples)
#   tests/diagnostic_golden_cc/*.diag   cc-driver golden diagnostic text
#
# Output:
#   artifacts/errors-site/index.html    self-contained page, no external assets
#
# Use -Publish to force-push the generated site to the gh-pages branch.
param(
    [switch]$Publish,
    [string]$Repo = "Kilnexus/Col6Forge",
    [string]$OutDir = "artifacts/errors-site"
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$errorsDoc = Join-Path $root "docs/errors.md"
$outPath = Join-Path $root $OutDir
if (-not (Test-Path $errorsDoc)) { throw "missing $errorsDoc" }

# --- catalog ---------------------------------------------------------------
$entries = @()
$current = $null
foreach ($line in Get-Content $errorsDoc) {
    if ($line -match '^##\s+(CF\d{4})\s*$') {
        if ($current) { $entries += $current }
        $current = [ordered]@{ code = $Matches[1]; stage = ""; message = ""; examples = @() }
        continue
    }
    if (-not $current) { continue }
    if ($line -match '^- Stage:\s*(.+)$') { $current.stage = $Matches[1].Trim(); continue }
    if ($line -match '^- Default message:\s*(.+)$') { $current.message = $Matches[1].Trim(); continue }
}
if ($current) { $entries += $current }
if ($entries.Count -eq 0) { throw "no CF codes parsed from $errorsDoc" }

$byCode = @{}
foreach ($e in $entries) { $byCode[$e.code] = $e }

# --- examples from golden diagnostics -------------------------------------
$goldenDirs = @("tests/diagnostic_golden", "tests/diagnostic_golden_cc")
foreach ($dirRel in $goldenDirs) {
    $dir = Join-Path $root $dirRel
    if (-not (Test-Path $dir)) { continue }
    foreach ($diagFile in Get-ChildItem $dir -Filter *.diag -File) {
        $first = (Get-Content $diagFile.FullName -TotalCount 1) -as [string]
        if ($first -notmatch 'error\[(CF\d{4})\]') { continue }
        $code = $Matches[1]
        $entry = $byCode[$code]
        if (-not $entry) { continue }

        $sourcePath = $null
        foreach ($ext in @(".f90", ".f03", ".f08", ".f95", ".f", ".for")) {
            $candidate = Join-Path $dir ($diagFile.BaseName + $ext)
            if (Test-Path $candidate) { $sourcePath = $candidate; break }
        }
        if (-not $sourcePath) { continue }

        $sourceLines = Get-Content $sourcePath
        $sourceText = ($sourceLines | ForEach-Object { $escaped = [System.Net.WebUtility]::HtmlEncode($_); $escaped }) -join "`n"
        $diagText = Get-Content $diagFile.FullName -Raw
        $entry.examples += [ordered]@{
            kind    = $dirRel
            file    = Split-Path $sourcePath -Leaf
            source  = $sourceText
            diag    = ([System.Net.WebUtility]::HtmlEncode($diagText.TrimEnd()))
        }
    }
}

# --- render ---------------------------------------------------------------
$stamp = (Get-Date -Format "yyyy-MM-dd HH:mm 'UTC'").ToString()
$commit = (& git -C $root log -1 --pretty=%h 2>$null)
$payload = @{
    generated = $stamp
    commit    = "$commit".Trim()
    codes     = $entries
} | ConvertTo-Json -Depth 6 -Compress

New-Item -ItemType Directory -Force $outPath | Out-Null
$template = @'
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Col6Forge CF error codes</title>
<style>
  :root {
    color-scheme: light dark;
    --bg: #fbfbfa; --fg: #1c1c1c; --muted: #5f6368; --line: #e3e3e0;
    --accent: #0b62c4; --chip: #eef2f8; --code-bg: #f4f4f2; --warn: #8a4b00;
  }
  @media (prefers-color-scheme: dark) {
    :root { --bg: #16181b; --fg: #e8e8e6; --muted: #a2a6ab; --line: #2c2f33;
            --accent: #6aa9ff; --chip: #1f2a38; --code-bg: #1b1e22; --warn: #f0b45c; }
  }
  * { box-sizing: border-box; }
  body { margin: 0; background: var(--bg); color: var(--fg);
         font: 15px/1.55 -apple-system, BlinkMacSystemFont, "Segoe UI", Roboto, Helvetica, Arial, sans-serif; }
  header { position: sticky; top: 0; z-index: 5; background: var(--bg);
           border-bottom: 1px solid var(--line); padding: 14px 20px; }
  .brand { display: flex; align-items: baseline; gap: 10px; flex-wrap: wrap; }
  .brand h1 { font-size: 18px; margin: 0; font-weight: 650; letter-spacing: -0.01em; }
  .brand a { color: var(--accent); text-decoration: none; font-size: 13px; }
  .search { margin-top: 10px; display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
  .search input { flex: 1 1 320px; padding: 9px 12px; font-size: 14px; color: var(--fg);
                  background: var(--code-bg); border: 1px solid var(--line); border-radius: 8px; outline: none; }
  .search input:focus { border-color: var(--accent); }
  .meta { color: var(--muted); font-size: 12px; }
  main { max-width: 1060px; margin: 0 auto; padding: 18px 20px 60px; }
  .entry { border: 1px solid var(--line); border-radius: 10px; padding: 14px 16px; margin: 12px 0;
           scroll-margin-top: 110px; }
  .entry:target { border-color: var(--accent); box-shadow: 0 0 0 2px color-mix(in srgb, var(--accent) 25%, transparent); }
  .entry-head { display: flex; gap: 10px; align-items: center; flex-wrap: wrap; }
  .code { font: 600 15px/1 ui-monospace, SFMono-Regular, Consolas, monospace; }
  .stage { font-size: 12px; color: var(--muted); background: var(--chip); border-radius: 999px; padding: 3px 9px; }
  .msg { margin: 8px 0 0; }
  .examples { margin-top: 12px; border-top: 1px dashed var(--line); padding-top: 10px; }
  .examples h3 { font-size: 13px; margin: 0 0 6px; color: var(--muted); font-weight: 600; text-transform: uppercase; letter-spacing: .04em; }
  details { margin: 6px 0; }
  summary { cursor: pointer; font-size: 13px; }
  pre { background: var(--code-bg); border: 1px solid var(--line); border-radius: 8px;
        padding: 10px 12px; overflow: auto; font: 12.5px/1.5 ui-monospace, SFMono-Regular, Consolas, monospace; }
  .empty { color: var(--muted); padding: 30px 0; text-align: center; }
  footer { max-width: 1060px; margin: 0 auto; padding: 0 20px 40px; color: var(--muted); font-size: 12px; }
  a.anchor { color: var(--muted); text-decoration: none; font-size: 12px; }
  a.anchor:hover { color: var(--accent); }
</style>
</head>
<body>
<header>
  <div class="brand">
    <h1>Col6Forge &middot; CF error codes</h1>
    <a href="https://github.com/Kilnexus/Col6Forge">repository</a>
    <a href="https://github.com/Kilnexus/Col6Forge/wiki/Diagnostics">wiki</a>
    <a href="https://github.com/Kilnexus/Col6Forge/blob/master/docs/errors.md">errors.md</a>
  </div>
  <div class="search">
    <input id="q" type="search" placeholder="Filter by code, stage or message (e.g. CF4138, select, parser)" autofocus>
    <span class="meta" id="count"></span>
  </div>
</header>
<main id="list"></main>
<footer>
  Generated from <code>src/common/error_catalog.zig</code> at __GENERATED__ (commit __COMMIT__).
  Examples come from the diagnostic golden corpus. Deep links: <code>#CF4138</code>.
</footer>
<script id="catalog" type="application/json">__PAYLOAD__</script>
<script>
(function () {
  const data = JSON.parse(document.getElementById("catalog").textContent);
  const list = document.getElementById("list");
  const q = document.getElementById("q");
  const count = document.getElementById("count");
  const esc = (s) => s.replace(/[&<>"]/g, (c) => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;" }[c]));

  const cards = data.codes.map((entry) => {
    const el = document.createElement("article");
    el.className = "entry";
    el.id = entry.code;
    const examples = entry.examples.length === 0
      ? ""
      : '<div class="examples"><h3>Example' + (entry.examples.length > 1 ? "s" : "") + '</h3>' +
        entry.examples.map((ex) =>
          '<details><summary><code>' + esc(ex.file) + '</code></summary>' +
          '<pre>' + esc(ex.source) + '</pre>' +
          '<pre>' + esc(ex.diag) + '</pre></details>').join("") + '</div>';
    el.innerHTML =
      '<div class="entry-head"><span class="code">' + entry.code + '</span>' +
      (entry.stage ? '<span class="stage">' + esc(entry.stage) + '</span>' : "") +
      '<a class="anchor" href="#' + entry.code + '">link</a></div>' +
      '<p class="msg">' + esc(entry.message) + '</p>' + examples;
    list.appendChild(el);
    return { el, text: (entry.code + " " + entry.stage + " " + entry.message).toLowerCase() };
  });

  function render() {
    const needle = q.value.trim().toLowerCase();
    let shown = 0;
    for (const card of cards) {
      const hit = needle === "" || card.text.includes(needle);
      card.el.style.display = hit ? "" : "none";
      if (hit) shown++;
    }
    count.textContent = shown + " / " + cards.length + " codes";
    const empty = document.getElementById("empty");
    if (shown === 0 && !empty) {
      const p = document.createElement("p");
      p.id = "empty"; p.className = "empty";
      p.textContent = "No code matches that filter.";
      list.appendChild(p);
    } else if (shown !== 0 && empty) {
      empty.remove();
    }
  }

  q.addEventListener("input", render);
  window.addEventListener("hashchange", () => {
    if (q.value !== "") { q.value = ""; render(); }
    const target = document.querySelector(location.hash);
    if (target) target.scrollIntoView({ block: "start" });
  });
  render();
  if (location.hash) {
    const target = document.querySelector(location.hash);
    if (target) target.scrollIntoView({ block: "start" });
    else { q.value = location.hash.slice(1); render(); }
  }
})();
</script>
</body>
</html>
'@

$html = $template.Replace("__GENERATED__", $stamp).Replace("__COMMIT__", "$commit".Trim()).Replace("__PAYLOAD__", $payload)
$indexPath = Join-Path $outPath "index.html"
[System.IO.File]::WriteAllText($indexPath, $html, (New-Object System.Text.UTF8Encoding($false)))
Write-Host ("wrote {0} ({1} codes, {2} examples)" -f $indexPath, $entries.Count, (($entries | ForEach-Object { $_.examples.Count }) | Measure-Object -Sum).Sum)

if (-not $Publish) {
    Write-Host "preview: open $indexPath"
    return
}

# --- publish to gh-pages ---------------------------------------------------
$token = (& gh auth token 2>$null | Out-String).Trim()
if (-not $token) { throw "gh is not authenticated; run 'gh auth login'" }
$env:GIT_TERMINAL_PROMPT = "0"
$env:GIT_CONFIG_GLOBAL = if ($IsWindows) { "NUL" } else { "/dev/null" }

$work = Join-Path $root "tmp/errors-site-publish"
if (Test-Path $work) { Remove-Item -Recurse -Force $work }
New-Item -ItemType Directory -Force $work | Out-Null
Copy-Item (Join-Path $outPath "index.html") (Join-Path $work "index.html") -Force
Set-Content (Join-Path $work ".nojekyll") -Value "" -NoNewline

Push-Location $work
try {
    & git init --quiet
    & git add --all
    & git -c user.name="Col6Forge Pages" -c user.email="pages@col6forge.invalid" commit --quiet -m "docs(pages): publish CF error code lookup"
    $url = "https://x-access-token:$token@github.com/$Repo.git"
    & git push --quiet --force $url HEAD:gh-pages
    if ($LASTEXITCODE -ne 0) { throw "push failed" }
    Write-Host "published: https://kilnexus.github.io/Col6Forge/"
} finally {
    Pop-Location
}