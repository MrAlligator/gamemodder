param(
    [string]$GameDir = ""
)

$ErrorActionPreference = "Stop"

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$ShaderSource = Join-Path $ProjectRoot "shaders\NFSUC_DeYellow.fx"
$PresetsSource = Join-Path $ProjectRoot "presets\*.ini"

if ([string]::IsNullOrWhiteSpace($GameDir)) {
    $DefaultPaths = @(
        "C:\Games\Need for Speed - Undercover",
        "C:\Program Files (x86)\EA Games\Need for Speed Undercover",
        "C:\Program Files (x86)\Steam\steamapps\common\Need for Speed Undercover"
    )
    foreach ($p in $DefaultPaths) {
        if (Test-Path -LiteralPath (Join-Path $p "nfs.exe")) {
            $GameDir = $p
            break
        }
    }
}

if ([string]::IsNullOrWhiteSpace($GameDir)) {
    $GameDir = Read-Host "Enter your NFS Undercover folder path (e.g. C:\Games\Need for Speed - Undercover)"
}

if (-not (Test-Path -LiteralPath $GameDir)) {
    Write-Error "Game directory not found: $GameDir"
}

$ReshadeShadersDir = Join-Path $GameDir "reshade-shaders\Shaders"
if (-not (Test-Path -LiteralPath $ReshadeShadersDir)) {
    Write-Host "[!] 'reshade-shaders\Shaders' was not found in $GameDir." -ForegroundColor Yellow
    Write-Host "    Make sure you install ReShade (Direct3D 9) to nfs.exe first." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $ReshadeShadersDir -Force | Out-Null
}

Copy-Item -LiteralPath $ShaderSource -Destination $ReshadeShadersDir -Force
Write-Host "[OK] Shader copied to: $ReshadeShadersDir\NFSUC_DeYellow.fx" -ForegroundColor Green

Copy-Item -Path $PresetsSource -Destination $GameDir -Force
Write-Host "[OK] 4 ReShade presets (.ini) copied to: $GameDir" -ForegroundColor Green

Write-Host ""
Write-Host "Done! Launch NFS Undercover, press Home to open ReShade, and select a preset." -ForegroundColor Cyan
Write-Host "Tip: Set NFSUC_LANG_ID=1 in Preprocessor Definitions for Bahasa Indonesia UI." -ForegroundColor Cyan
