[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
Push-Location -LiteralPath $repoRoot
try {
    if (-not $IsWindows) {
        throw 'This fork is maintained on Windows.'
    }

    $requiredFiles = @(
        'AGENTS.md',
        'FORK.md',
        'NOTICE.md',
        'README.en.md',
        'ROADMAP.md',
        'docs/fork/UPSTREAM.md',
        'docs/fork/DECISIONS.md',
        'tools/upstream_baseline.json',
        'tools/check_upstream_updates.py',
        '.github/workflows/windows-ci.yml',
        '.github/workflows/upstream-check.yml',
        '.github/workflows/codeql.yml',
        '.github/workflows/dependency-freshness.yml',
        '.github/dependabot.yml',
        'tools/check_dependency_freshness.py'
    )
    foreach ($file in $requiredFiles) {
        if (-not (Test-Path -LiteralPath $file -PathType Leaf)) {
            throw "Missing fork file: $file"
        }
    }

    foreach ($manifest in @('package/ego-browser/package.json', 'plugins/ego/package.json')) {
        $package = Get-Content -LiteralPath $manifest -Raw -Encoding utf8 | ConvertFrom-Json
        if ($package.os.Count -ne 1 -or $package.os[0] -ne 'win32') {
            throw "Windows-only platform setting missing from $manifest"
        }
    }

    $origin = git remote get-url origin
    if ($LASTEXITCODE -ne 0 -or $origin -notmatch 'github\.com[:/]SanHsien/ego-lite(\.git)?/?$') {
        throw 'origin must point to SanHsien/ego-lite.'
    }

    if ($env:GITHUB_ACTIONS -ne 'true') {
        $upstream = git remote get-url upstream
        if ($LASTEXITCODE -ne 0 -or $upstream -notmatch 'github\.com[:/]citrolabs/ego-lite(\.git)?/?$') {
            throw 'upstream must point to citrolabs/ego-lite.'
        }
        $defaultRepo = gh repo set-default --view
        if ($LASTEXITCODE -ne 0 -or $defaultRepo -ne 'SanHsien/ego-lite') {
            throw 'Set the default repository to SanHsien/ego-lite.'
        }
    }

    foreach ($workflow in @('.github/workflows/windows-ci.yml', '.github/workflows/upstream-check.yml', '.github/workflows/codeql.yml', '.github/workflows/dependency-freshness.yml')) {
        $content = Get-Content -LiteralPath $workflow -Raw -Encoding utf8
        if ($content -notmatch '(?m)^\s*runs-on:\s*windows-latest\s*$') {
            throw "Windows runner missing from $workflow"
        }
        if ($content -match '(?m)^\s*runs-on:\s*(ubuntu|macos)-') {
            throw "Unexpected non-Windows runner in $workflow"
        }
    }

    & (Join-Path $PSScriptRoot 'test-ego-repo-update.ps1')
    Write-Output 'Windows fork maintenance check passed.'
} finally {
    Pop-Location
}
