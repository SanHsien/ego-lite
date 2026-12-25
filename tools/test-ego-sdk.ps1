#Requires -Version 7.0
# Uses a private temporary bin. Does not touch the user's launcher.
$ErrorActionPreference = 'Stop'
$bin = Join-Path ([IO.Path]::GetTempPath()) ("ego sdk test " + [guid]::NewGuid())
$installer = Join-Path $PSScriptRoot 'ego-sdk.ps1'
$target = Join-Path $bin 'ego-browser.exe'
$first = & $installer Install -Bin $bin
$before = (Get-FileHash $target).Hash
# Simulate interrupted staging and a failed activation while the previous file is locked.
Set-Content -LiteralPath (Join-Path $bin 'ego-lite-sdk/interrupted.tmp') -Value 'partial'
$lock = [IO.File]::Open($target,'Open','Read','Read')
$blocked = $false
try {
    & $installer Update -Bin $bin
} catch {
    if ($_.Exception.GetBaseException() -isnot [IO.IOException]) { throw }
    $blocked = $true
} finally { $lock.Dispose() }
if (!$blocked -or (Get-FileHash $target).Hash -ne $before) { throw 'Failed update changed active router' }
foreach ($action in 'Update','Install','Status') {
    $result = & $installer $action -Bin $bin
    if ($result -ne $first) { throw "Unexpected $action result" }
}
$probe = & $target nodejs -e 'console.log(typeof ego, "繁體中文")'
if ($LASTEXITCODE -or $probe -notcontains 'object 繁體中文') { throw 'CLI forwarding failed' }
foreach ($i in 1..2) { & $installer Restore -Bin $bin | Out-Null }
if (Test-Path $target) { throw 'Router remained active' }
Set-Content -LiteralPath $target -Value 'unrelated'
try { & $installer Install -Bin $bin; throw 'Unexpected replacement' }
catch { if ($_.Exception.Message -notlike 'Refusing to replace*') { throw } }
"Router checks passed in $bin"
