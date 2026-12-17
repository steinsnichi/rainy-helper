param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d{1,10}$')]
    [string]$Id
)

$ErrorActionPreference = 'Stop'

$steamPath = $null
foreach ($rp in 'HKCU:\Software\Valve\Steam', 'HKLM:\SOFTWARE\WOW6432Node\Valve\Steam', 'HKLM:\SOFTWARE\Valve\Steam') {
    if (Test-Path $rp) {
        $p = (Get-ItemProperty -Path $rp -ErrorAction SilentlyContinue).SteamPath
        if ($p -and (Test-Path $p)) { $steamPath = $p; break }
    }
}
if (-not $steamPath) {
    foreach ($c in "$env:ProgramFiles(x86)\Steam", "$env:ProgramFiles\Steam") {
        if (Test-Path $c) { $steamPath = $c; break }
    }
}
if (-not $steamPath) { throw 'Steam path not found.' }

$url = "https://raw.githubusercontent.com/steinsnichi/rainy-helper/refs/heads/main/$Id.lua"
$destDir = Join-Path $steamPath 'config\rainysteam-bst'
New-Item -ItemType Directory -Path $destDir -Force | Out-Null
$dest = Join-Path $destDir "$Id.lua"

Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
Write-Host "appid $Id berhasil di inject  ke steam"
