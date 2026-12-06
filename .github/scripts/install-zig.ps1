param([string] $Version = '0.17.1')

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'

if ([string]::IsNullOrWhiteSpace($env:RUNNER_TEMP) -or
    [string]::IsNullOrWhiteSpace($env:GITHUB_PATH)) {
    throw 'RUNNER_TEMP and GITHUB_PATH must be set.'
}

$index = Invoke-RestMethod -Uri 'https://ziglang.org/download/index.json'
$release = $index.PSObject.Properties[$Version]
if ($null -eq $release) {
    throw "Zig version '$Version' was not found."
}

$target = $release.Value.PSObject.Properties['x86_64-windows']
if ($null -eq $target) {
    throw "Zig version '$Version' has no x86_64-windows archive."
}

$url = [uri] $target.Value.tarball
$expectedHash = ([string] $target.Value.shasum).Trim()
$archiveName = [IO.Path]::GetFileName($url.AbsolutePath)
$archivePath = Join-Path $env:RUNNER_TEMP $archiveName
$zigDir = Join-Path $env:RUNNER_TEMP ([IO.Path]::GetFileNameWithoutExtension($archiveName))
$zigExe = Join-Path $zigDir 'zig.exe'

if (-not (Test-Path -LiteralPath $zigExe -PathType Leaf)) {
    Invoke-WebRequest -Uri $url -OutFile $archivePath
    $actualHash = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash
    if (-not [string]::Equals($actualHash, $expectedHash, [StringComparison]::OrdinalIgnoreCase)) {
        Remove-Item -LiteralPath $archivePath -Force
        throw "SHA256 mismatch for '$archiveName'."
    }

    Expand-Archive -LiteralPath $archivePath -DestinationPath $env:RUNNER_TEMP -Force
    if (-not (Test-Path -LiteralPath $zigExe -PathType Leaf)) {
        throw "Zig executable was not found after extracting '$archiveName'."
    }
}

$existingPaths = if (Test-Path -LiteralPath $env:GITHUB_PATH -PathType Leaf) {
    @(Get-Content -LiteralPath $env:GITHUB_PATH)
} else {
    @()
}
if ($zigDir -notin $existingPaths) {
    [IO.File]::AppendAllText(
        $env:GITHUB_PATH,
        $zigDir + [Environment]::NewLine,
        [Text.UTF8Encoding]::new($false)
    )
}
