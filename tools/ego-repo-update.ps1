#Requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateSet('Install','Run','Check','Status','Remove')]
    [string]$Action = 'Status'
)
$ErrorActionPreference = 'Stop'
$repo = 'SanHsien/ego-lite'
$homeDir = Join-Path $HOME '.local/share/ego-lite-updater'
$taskName = 'SanHsien-ego-lite-SDK'
$desktop = [Environment]::GetFolderPath('DesktopDirectory')
$launcher = Join-Path $desktop 'ego-lite 更新.cmd'
$marker = 'rem SanHsien ego-lite manual updater'
$stateFile = Join-Path $homeDir 'current.json'
$logFile = Join-Path $homeDir 'update.log'

function Invoke-Gh {
    param([string[]]$Arguments)
    $output = & $script:gh @Arguments
    if ($LASTEXITCODE) { throw "GitHub CLI failed with exit code $LASTEXITCODE" }
    $output -join [Environment]::NewLine
}
function Get-UpdatePlan {
    $script:gh = (Get-Command gh.exe -ErrorAction Stop).Source
    $sha = (Invoke-Gh @('api',"repos/$repo/commits/main",'--jq','.sha')).Trim()
    if ($sha -notmatch '^[0-9a-f]{40}$') { throw 'Invalid main commit' }
    $pages = Invoke-Gh @('api',"repos/$repo/actions/runs?head_sha=$sha&branch=main&event=push&per_page=100",'--paginate','--slurp') | ConvertFrom-Json
    $runs = @($pages | ForEach-Object { $_.workflow_runs } |
        Where-Object { $_.head_sha -eq $sha -and $_.head_branch -eq 'main' -and $_.event -eq 'push' } |
        Sort-Object created_at -Descending | Group-Object path | ForEach-Object { $_.Group[0] })
    $required = '.github/workflows/windows-ci.yml', '.github/workflows/codeql.yml'
    $missing = @($required | Where-Object { $_ -notin $runs.path })
    # The upstream-only CI job is skipped on this Windows fork.
    $blocked = @($runs | Where-Object {
        !($_.path -eq '.github/workflows/ci.yml' -and $_.conclusion -eq 'skipped') -and
        ($_.status -ne 'completed' -or $_.conclusion -ne 'success')
    } | ForEach-Object { $_.path })
    $status = Invoke-Gh @('api',"repos/$repo/commits/$sha/status") | ConvertFrom-Json
    $blocked += @($status.statuses | Where-Object { $_ -and $_.state -ne 'success' } | ForEach-Object { $_.context })
    $checks = Invoke-Gh @('api',"repos/$repo/commits/$sha/check-runs?per_page=100",'--paginate','--slurp') | ConvertFrom-Json
    $blocked += @($checks | ForEach-Object { $_.check_runs } | Where-Object {
        $_ -and $_.app.slug -ne 'github-actions' -and ($_.status -ne 'completed' -or $_.conclusion -ne 'success')
    } | ForEach-Object { $_.name })
    $windows = $runs | Where-Object path -eq '.github/workflows/windows-ci.yml' | Select-Object -First 1
    [pscustomobject]@{
        Commit = $sha
        Ready = ($missing.Count -eq 0 -and $blocked.Count -eq 0 -and $null -ne $windows)
        Missing = $missing
        Blocked = $blocked
        RunId = $windows.id
    }
}
function Write-UpdateLog {
    param([string]$Message)
    if (!(Test-Path -LiteralPath $homeDir)) { return }
    if ((Test-Path -LiteralPath $logFile) -and (Get-Item -LiteralPath $logFile).Length -gt 65536) {
        Move-Item -LiteralPath $logFile -Destination "$logFile.previous" -Force
    }
    Add-Content -LiteralPath $logFile -Value ("{0:o} {1}" -f (Get-Date), $Message)
}
function Remove-LegacyTask {
    $task = Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue
    if ($task) {
        $legacy = Join-Path $homeDir 'ego-auto-update.ps1'
        if (!($task.Actions | Where-Object { $_.Arguments -like "*$legacy*" })) {
            throw "Scheduled task does not belong to this updater: $taskName"
        }
        Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    }
}
function Assert-ManagedLauncher {
    if ((Test-Path -LiteralPath $launcher) -and
        !((Get-Content -LiteralPath $launcher -TotalCount 3) -contains $marker)) {
        throw "An unrelated desktop file already exists: $launcher"
    }
}
function Invoke-RepoUpdate {
    param([string]$Installer = (Join-Path $PSScriptRoot 'ego-sdk.ps1'))
    $lock = $null
    $temp = $null
    try {
        [void][IO.Directory]::CreateDirectory($homeDir)
        $lock = [IO.File]::Open((Join-Path $homeDir 'run.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
        $plan = Get-UpdatePlan
        if (!$plan.Ready) {
            Write-UpdateLog "Waiting for CI: $($plan.Commit)"
            "CI has not passed. Keeping the installed SDK. Commit: $($plan.Commit)"
            @($plan.Missing) + @($plan.Blocked) | ForEach-Object { "  $_" }
            return
        }
        $active = & $installer Status
        if ((Test-Path -LiteralPath $stateFile) -and [IO.File]::Exists($active)) {
            $state = Get-Content -LiteralPath $stateFile -Raw | ConvertFrom-Json
            if ($state.Commit -eq $plan.Commit -and (Get-FileHash -LiteralPath $active).Hash -eq $state.SdkHash) {
                'SDK already current.'
                return
            }
        }
        $temp = Join-Path ([IO.Path]::GetTempPath()) ('ego-lite-update-' + [guid]::NewGuid().ToString('N'))
        [void][IO.Directory]::CreateDirectory($temp)
        & $script:gh run download $plan.RunId -R $repo --name "ego-sdk-$($plan.Commit)" --dir $temp
        if ($LASTEXITCODE) { throw 'SDK artifact download failed' }
        if ((Get-Content -LiteralPath (Join-Path $temp 'commit.txt') -Raw).Trim() -ne $plan.Commit) { throw 'Artifact commit mismatch' }
        $sdk = Join-Path $temp 'index.js'
        $hash = (Get-FileHash -LiteralPath $sdk).Hash
        $latest = Get-UpdatePlan
        if (!$latest.Ready -or $latest.Commit -ne $plan.Commit -or $latest.RunId -ne $plan.RunId) {
            $notice = 'Main or CI changed during download. SDK unchanged. Run the updater again later.'
            Write-UpdateLog $notice
            $notice
            return
        }
        # A docs-only commit can have the same SDK. Verify the active router again.
        $active = & $installer Status
        $unchanged = [IO.File]::Exists($active) -and (Get-FileHash -LiteralPath $active).Hash -eq $hash
        if (!$unchanged) {
            & $installer Update -SdkPath $sdk
        }
        $state = @{ Commit = $plan.Commit; SdkHash = $hash; Updated = (Get-Date).ToString('o') } | ConvertTo-Json
        $stateTemp = Join-Path $homeDir 'current.tmp'
        Set-Content -LiteralPath $stateTemp -Value $state -Encoding utf8
        [IO.File]::Move($stateTemp, $stateFile, $true)
        $message = if ($unchanged) {
            "SDK unchanged. Verified $($plan.Commit)."
        } else {
            "SDK updated to $($plan.Commit)."
        }
        Write-UpdateLog $message
        $message
    } catch {
        Write-UpdateLog ("Update failed: " + $_.Exception.Message)
        throw
    } finally {
        if ($lock) { $lock.Dispose() }
        if ($temp) {
            $full = [IO.Path]::GetFullPath($temp)
            $parent = [IO.Path]::GetDirectoryName($full)
            if ($parent.TrimEnd('\','/') -eq [IO.Path]::GetTempPath().TrimEnd('\','/') -and
                [IO.Path]::GetFileName($full) -match '^ego-lite-update-[0-9a-f]{32}$') {
                Remove-Item -LiteralPath $full -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
    }
}

# Dot-source only to load commands for the isolated tests.
if ($MyInvocation.InvocationName -eq '.') { return }
if ($Action -eq 'Install') {
    if (!$desktop -or !(Test-Path -LiteralPath $desktop -PathType Container)) { throw 'Desktop folder not found' }
    Assert-ManagedLauncher
    [void][IO.Directory]::CreateDirectory($homeDir)
    foreach ($name in 'ego-repo-update.ps1','ego-sdk.ps1','EgoRouter.cs','ego-lite-update.cmd') {
        $source = Join-Path $PSScriptRoot $name
        $dest = Join-Path $homeDir $name
        if ([IO.Path]::GetFullPath($source) -ne [IO.Path]::GetFullPath($dest)) {
            Copy-Item -LiteralPath $source -Destination $dest -Force
        }
    }
    $pwsh = Get-Command pwsh.exe -All | Where-Object Source -NotMatch '\\WindowsApps\\' | Select-Object -First 1 -ExpandProperty Source
    if (!$pwsh) { $pwsh = Join-Path $PSHOME 'pwsh.exe' }
    $batch = (Get-Content -LiteralPath (Join-Path $PSScriptRoot 'ego-lite-update.cmd') -Raw).Replace('__PWSH__', $pwsh.Replace('%','%%'))
    $batch = $batch -replace '\r?\n', [Environment]::NewLine
    Remove-LegacyTask
    [IO.File]::WriteAllText($launcher, $batch, [Text.UTF8Encoding]::new($false))
    "Desktop launcher installed: $launcher"
    return
}
if ($Action -eq 'Remove') {
    Assert-ManagedLauncher
    Remove-LegacyTask
    if (Test-Path -LiteralPath $launcher) {
        [void][IO.Directory]::CreateDirectory($homeDir)
        $backup = Join-Path $homeDir ("disabled-" + [guid]::NewGuid().ToString('N') + '.cmd')
        [IO.File]::Move($launcher, $backup)
    }
    'Desktop launcher removed; installed SDK retained.'
    return
}
if ($Action -eq 'Status') {
    "Desktop launcher: $launcher"
    "Launcher present: $(Test-Path -LiteralPath $launcher)"
    if (Test-Path -LiteralPath $stateFile) { Get-Content -LiteralPath $stateFile }
    "Log: $logFile"
    return
}
if ($Action -eq 'Check') {
    Get-UpdatePlan | ConvertTo-Json -Depth 4
    return
}
Invoke-RepoUpdate
