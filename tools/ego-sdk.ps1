#Requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateSet('Install','Update','Status','Restore')]
    [string]$Action = 'Status',
    [string]$Bin = "$HOME\.local\bin",
    [string]$SdkPath
)
$ErrorActionPreference = 'Stop'
$Bin = [IO.Path]::GetFullPath($Bin)
$target = Join-Path $Bin 'ego-browser.exe'
$vendor = "$HOME\.local\share\ego\active_version_dir\ego-browser.exe"
if (!(Test-Path -LiteralPath $vendor -PathType Leaf)) { throw 'Install ego lite first.' }
if (Test-Path -LiteralPath $target) {
    $item = Get-Item -LiteralPath $target -Force
    if ($item.LinkType -or $item.VersionInfo.ProductName -ne 'SanHsien ego-lite SDK router') {
        throw "Refusing to replace unrelated file $target"
    }
}
if ($Action -eq 'Status') {
    if (Test-Path -LiteralPath $target) {
        & $target --fork-status
        if ($LASTEXITCODE) { throw 'Router validation failed' }
    } else { "Vendor CLI $vendor" }
    return
}
$root = Join-Path $Bin 'ego-lite-sdk'
$nonce = [guid]::NewGuid().ToString('N')
$backup = Join-Path $root "previous-$nonce.exe"
if ($Action -eq 'Restore') {
    if (Test-Path -LiteralPath $target) { [IO.File]::Move($target,$backup) }
    "Vendor CLI $vendor"
    return
}
$sdk = if ($SdkPath) { (Resolve-Path -LiteralPath $SdkPath).Path } else { Join-Path $PSScriptRoot '../package/ego-browser/dist/out/index.js' }
$hash = (Get-FileHash -LiteralPath $sdk -Algorithm SHA256).Hash
$release = Join-Path $root $hash
[void][IO.Directory]::CreateDirectory($release)
$dest = Join-Path $release 'index.js'
if (!(Test-Path -LiteralPath $dest)) {
    $temp = Join-Path $release "$nonce.tmp"
    [IO.File]::Copy($sdk,$temp)
    if ((Get-FileHash -LiteralPath $temp).Hash -ne $hash) { throw 'SDK changed during copy' }
    [IO.File]::Move($temp,$dest)
}
if ((Get-FileHash -LiteralPath $dest).Hash -ne $hash) { throw 'Installed SDK checksum mismatch' }
$source = Join-Path $root "$nonce.cs"
$candidate = Join-Path $Bin "ego-candidate-$nonce.exe"
try {
    Set-Content -LiteralPath $source -Value ('static class Release { public const string Hash = "' + $hash + '"; }')
    & "$env:windir\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /optimize+ "/out:$candidate" "$PSScriptRoot\EgoRouter.cs" $source
    if ($LASTEXITCODE) { throw 'Router compilation failed' }
    $verified = & $candidate --fork-status
    if ($LASTEXITCODE -or $verified -ne $dest) { throw 'Candidate verification failed' }
    if (Test-Path -LiteralPath $target) {
        [IO.File]::Replace($candidate,$target,$backup)
    } else { [IO.File]::Move($candidate,$target) }
    $verified
} finally {
    foreach ($file in $source,$candidate) {
        if (Test-Path -LiteralPath $file) { Remove-Item -LiteralPath $file }
    }
}
