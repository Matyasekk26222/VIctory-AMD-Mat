param(
    [Parameter(Mandatory = $true)][string]$GameExe,
    [string]$VictoryExe = (Join-Path $PSScriptRoot '..\target\diag\victory.exe'),
    [Parameter(Mandatory = $true)][string]$FidelityFxDir,
    [string]$Adapter = 'AMD Radeon RX 9060 XT',
    [switch]$ManualStart,
    [switch]$Panel
)

$ErrorActionPreference = 'Stop'
$GameExe = [System.IO.Path]::GetFullPath($GameExe)
$VictoryExe = [System.IO.Path]::GetFullPath($VictoryExe)
$FidelityFxDir = [System.IO.Path]::GetFullPath($FidelityFxDir)

if (-not (Test-Path -LiteralPath $GameExe -PathType Leaf)) {
    throw "Game executable not found: $GameExe"
}
if (-not (Test-Path -LiteralPath $VictoryExe -PathType Leaf)) {
    throw "VIctory executable not found: $VictoryExe"
}
$upscaler = Join-Path $FidelityFxDir 'amd_fidelityfx_upscaler_dx12.dll'
if (-not (Test-Path -LiteralPath $upscaler -PathType Leaf)) {
    throw "Official AMD FidelityFX upscaler runtime not found: $upscaler"
}

$settings = @{
    VICTORY_GAME_DIR = Split-Path -Parent $GameExe
    VICTORY_TEXTURE_NO_WAIT = '0'
    VICTORY_RELAY = '2'
    VICTORY_WIDE_BACK = '1'
    VICTORY_CARD_REHASH_RUNS = '1'
    VICTORY_JOIN_COPIES = '1'
    VICTORY_INDIRECT_WINDOW = '1'
    VICTORY_RELAY_COPY = '1'
    VICTORY_CARD_STEPS = '2'
    VICTORY_INDIRECT_BATCH = '2'
    VICTORY_MAP_THREADS = '1'
    VICTORY_PAGE_ASK = '1'
    VICTORY_FAULT_UNLOCKED = '1'
    VICTORY_STORE_BESIDE = '1'
    VICTORY_HELPER_PRIORITY = '1'
    VICTORY_LANE_CORE = '1'
    VICTORY_CARD_AWAKE = '0'
    VICTORY_SHOW_AFTER = '1'
    VICTORY_AMBIENT = '0.8'
    VICTORY_D3D12_DRED = 'light'
    VICTORY_THIN = '1'
    VICTORY_JOIN_PARTS = '8'
    VICTORY_UPLOAD_AHEAD = '1'
    VICTORY_D3D12_ADAPTER = $Adapter
    # Keep gameplay at the title's normal 60 Hz host interval. The previous
    # 1.750 ms boot unlock stayed active in gameplay and could saturate the CPU
    # while the GPU remained mostly idle.
    VICTORY_FRAME_INTERVAL_MS = '33.333'
    VICTORY_BOOT_INTERVAL_MS = '1.750'
    VICTORY_TITLE_FPS = '30'
    VICTORY_PORT_GUARD = '1'
    VICTORY_PORT_JOURNAL = '1'
    VICTORY_PORT_CONSTANTS = '1'
    VICTORY_PORT_DESCRIPTORS = '1'
    VICTORY_PORT_CBV = '0'
    VICTORY_DISPLAY_MODE = '1920x1080'
    VICTORY_WINDOW_MAX = '1920x1080'
    VICTORY_FSR_PC = '1'
    VICTORY_FIDELITYFX_DIR = $FidelityFxDir
    VICTORY_KBM_GTA = '1'
    VICTORY_PANEL = '1'
    VICTORY_PIPELINE_BOOK = '0'
    VICTORY_LOG = 'victory_gpu::host=info,warn'
}

if (-not $ManualStart) {
    $settings.VICTORY_KEYS = '20:Enter,27:Enter'
}
if ($Panel) {
    $settings.VICTORY_PANEL = '1'
}

Get-ChildItem Env:VICTORY_* -ErrorAction SilentlyContinue |
    ForEach-Object { Remove-Item "Env:$($_.Name)" }
foreach ($name in $settings.Keys) {
    Set-Item "Env:$name" $settings[$name]
}

Push-Location (Split-Path -Parent $VictoryExe)
try {
    & $VictoryExe run $GameExe --execute --console series-s
} finally {
    Pop-Location
}
exit $LASTEXITCODE

