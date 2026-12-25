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
$installedScript = Join-Path $homeDir 'ego-auto-update.ps1'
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
if ($Action -eq 'Install') {
    [void][IO.Directory]::CreateDirectory($homeDir)
    foreach ($name in 'ego-auto-update.ps1','ego-sdk.ps1','EgoRouter.cs') {
        $source = Join-Path $PSScriptRoot $name
        $dest = Join-Path $homeDir $name
        if ([IO.Path]::GetFullPath($source) -ne [IO.Path]::GetFullPath($dest)) {
            Copy-Item -LiteralPath $source -Destination $dest -Force
        }
    }
    $pwsh = Get-Command pwsh.exe -All | Where-Object Source -NotMatch '\\WindowsApps\\' | Select-Object -First 1 -ExpandProperty Source
    if (!$pwsh) { $pwsh = Join-Path $PSHOME 'pwsh.exe' }
    $taskAction = New-ScheduledTaskAction -Execute $pwsh -Argument ('-NoProfile -NonInteractive -File "{0}" -Action Run' -f $installedScript)
    $triggers = @(
        (New-ScheduledTaskTrigger -AtLogOn -User ([System.Security.Principal.WindowsIdentity]::GetCurrent().Name)),
        (New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(5) -RepetitionInterval (New-TimeSpan -Hours 4))
    )
    $settings = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
    $principal = New-ScheduledTaskPrincipal -UserId ([System.Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive
    Register-ScheduledTask -TaskName $taskName -Action $taskAction -Trigger $triggers -Settings $settings -Principal $principal -Description 'Update ego-lite SDK after main CI succeeds' -Force | Out-Null
    "Scheduled task installed: $taskName"
    return
}
if ($Action -eq 'Remove') {
    Unregister-ScheduledTask -TaskName $taskName -Confirm:$false
    'Automatic updates stopped; installed SDK retained.'
    return
}
if ($Action -eq 'Status') {
    Get-ScheduledTask -TaskName $taskName -ErrorAction SilentlyContinue | Select-Object TaskName,State
    if (Test-Path -LiteralPath $stateFile) { Get-Content -LiteralPath $stateFile }
    "Log: $logFile"
    return
}
if ($Action -eq 'Check') {
    Get-UpdatePlan | ConvertTo-Json -Depth 4
    return
}
$lock = $null
$temp = $null
try {
    [void][IO.Directory]::CreateDirectory($homeDir)
    $lock = [IO.File]::Open((Join-Path $homeDir 'run.lock'), 'OpenOrCreate', 'ReadWrite', 'None')
    $plan = Get-UpdatePlan
    if (!$plan.Ready) {
        Write-UpdateLog "Waiting for CI: $($plan.Commit)"
        "Waiting for CI: $($plan.Commit)"
        return
    }
    $installer = Join-Path $PSScriptRoot 'ego-sdk.ps1'
    $active = & $installer Status
    if ((Test-Path -LiteralPath $stateFile) -and (Test-Path -LiteralPath $active -PathType Leaf)) {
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
        Write-UpdateLog 'Main or CI changed during download; waiting for next run.'
        return
    }
    & $installer Update -SdkPath $sdk
    $state = @{ Commit = $plan.Commit; SdkHash = $hash; Updated = (Get-Date).ToString('o') } | ConvertTo-Json
    $stateTemp = Join-Path $homeDir 'current.tmp'
    Set-Content -LiteralPath $stateTemp -Value $state -Encoding utf8
    [IO.File]::Move($stateTemp, $stateFile, $true)
    Write-UpdateLog "Updated $($plan.Commit)"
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
