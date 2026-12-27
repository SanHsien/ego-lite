#Requires -Version 7.0
# Offline fixture. No network, desktop changes, vendor or real SDK required.
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'ego-repo-update.ps1')
$homeDir = Join-Path ([IO.Path]::GetTempPath()) ('ego-plan-test-' + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($homeDir)
$logFile = Join-Path $homeDir 'update.log'
$stateFile = Join-Path $homeDir 'current.json'
$installer = Join-Path $homeDir 'fixture-installer.ps1'
$activeFile = Join-Path $homeDir 'active.js'
Set-Content -LiteralPath $activeFile -Value 'original'
Set-Content -LiteralPath $installer -Value @'
param($Action, $SdkPath)
if ($Action -eq 'Status') { return $activeFile }
if ($Action -ne 'Update') { throw "Unexpected action $Action" }
Add-Content -LiteralPath (Join-Path $homeDir 'installs') -Value 'update'
Copy-Item -LiteralPath $SdkPath -Destination $activeFile
'@
$script:gh = 'Invoke-FixtureDownload'
$script:downloads = 0
$script:commit = '1' * 40
$script:ready = $false
$script:artifact = 'original'
$script:moveMain = $false
function Get-UpdatePlan {
    [pscustomobject]@{ Commit = $script:commit; Ready = $script:ready; RunId = 42; Missing = @(); Blocked = @() }
}
function Invoke-FixtureDownload {
    $script:downloads++
    $dir = $args[-1]
    Set-Content -LiteralPath (Join-Path $dir 'commit.txt') -Value $script:commit
    Set-Content -LiteralPath (Join-Path $dir 'index.js') -Value $script:artifact
    if ($script:moveMain) { $script:commit = '3' * 40 }
    $script:LASTEXITCODE = 0
}

Invoke-RepoUpdate $installer | Out-Null
if ($downloads -or (Test-Path $stateFile)) { throw 'Pending CI was ignored' }

$ready = $true
Invoke-RepoUpdate $installer | Out-Null
Invoke-RepoUpdate $installer | Out-Null
$installs = Join-Path $homeDir 'installs'
if ($downloads -ne 1 -or (Test-Path $installs)) { throw 'Unchanged SDK was reinstalled or downloaded twice' }
if ((Get-Content -Raw $stateFile | ConvertFrom-Json).Commit -ne $commit) { throw 'Verified commit missing' }

$commit = '2' * 40
$artifact = 'changed'
$moveMain = $true
$result = Invoke-RepoUpdate $installer
if ($result -notlike '*Run the updater again*' -or (Test-Path $installs)) { throw 'Stale update was not reported' }
if ((Get-Content -Raw $stateFile | ConvertFrom-Json).Commit -ne ('1' * 40)) { throw 'State advanced too soon' }

$moveMain = $false
Invoke-RepoUpdate $installer | Out-Null
Invoke-RepoUpdate $installer | Out-Null
if (@(Get-Content $installs).Count -ne 1 -or (Get-Content $activeFile) -ne 'changed') { throw 'Expected one update' }
if ((Get-Content -Raw $stateFile | ConvertFrom-Json).Commit -ne $commit) { throw 'Update not recorded' }
'Offline updater checks passed.'
