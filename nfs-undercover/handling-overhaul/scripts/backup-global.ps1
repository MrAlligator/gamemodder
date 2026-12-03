param(
    [string]$GameDir = "",
    [switch]$Restore
)

$ErrorActionPreference = "Stop"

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

$GlobalDir = Join-Path $GameDir "GLOBAL"
$BackupDir = Join-Path $GameDir "GLOBAL_BACKUP"

if (-not (Test-Path -LiteralPath $GlobalDir)) {
    Write-Error "GLOBAL folder not found at: $GlobalDir"
}

if ($Restore) {
    if (-not (Test-Path -LiteralPath $BackupDir)) {
        Write-Error "No backup found at: $BackupDir"
    }
    Copy-Item -Path (Join-Path $BackupDir "*") -Destination $GlobalDir -Recurse -Force
    Write-Host "[OK] Restored GLOBAL folder from: $BackupDir" -ForegroundColor Green
    exit 0
}

if (Test-Path -LiteralPath $BackupDir) {
    Write-Host "[!] Backup already exists at: $BackupDir (skipping overwrite to preserve your original files)." -ForegroundColor Yellow
    exit 0
}

New-Item -ItemType Directory -Path $BackupDir -Force | Out-Null
Copy-Item -Path (Join-Path $GlobalDir "*") -Destination $BackupDir -Recurse -Force
Write-Host "[OK] Original GLOBAL folder backed up to: $BackupDir" -ForegroundColor Green
Write-Host "    To restore later, run: .\backup-global.ps1 -Restore" -ForegroundColor Cyan
