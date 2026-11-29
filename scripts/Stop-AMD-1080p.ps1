param(
    [string]$VictoryExe = (Join-Path $PSScriptRoot '..\target\diag\victory.exe')
)

$ErrorActionPreference = 'Stop'
$expected = [System.IO.Path]::GetFullPath($VictoryExe)
$stopped = 0

Get-Process victory -ErrorAction SilentlyContinue | Where-Object {
    $_.Path -eq $expected
} | ForEach-Object {
    Stop-Process -Id $_.Id
    $stopped++
}

if ($stopped -eq 0) {
    Write-Host 'The selected VIctory build is not running.'
} else {
    Write-Host "Stopped VIctory process count: $stopped"
}
