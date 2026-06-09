param(
    [string]$MySqlBin = "D:\xampp\mysql\bin",
    [string]$BackupFolder = "",
    [string]$DatabaseName = "",
    [string]$MySqlUser = "",
    [string]$MySqlPassword = "",
    [int]$KeepDays = 30
)

$ErrorActionPreference = "Stop"

$packageRoot = $PSScriptRoot
$appSettingsPath = Join-Path $packageRoot "app\appsettings.json"
$mysqldump = Join-Path $MySqlBin "mysqldump.exe"

if (-not (Test-Path $mysqldump)) {
    throw "mysqldump.exe not found at $mysqldump. Pass -MySqlBin if XAMPP is installed elsewhere."
}

if (-not (Test-Path $appSettingsPath)) {
    throw "appsettings.json not found at $appSettingsPath"
}

if ([string]::IsNullOrWhiteSpace($BackupFolder)) {
    $BackupFolder = Join-Path $packageRoot "backups"
}

New-Item -ItemType Directory -Force -Path $BackupFolder | Out-Null

$settings = Get-Content $appSettingsPath -Raw | ConvertFrom-Json
$database = if ([string]::IsNullOrWhiteSpace($DatabaseName)) { $settings.Database.Name } else { $DatabaseName }
$user = if ([string]::IsNullOrWhiteSpace($MySqlUser)) { $settings.Database.User } else { $MySqlUser }
$password = if ([string]::IsNullOrWhiteSpace($MySqlPassword)) { $settings.Database.Password } else { $MySqlPassword }
$timestamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backupPath = Join-Path $BackupFolder "$database-$timestamp.sql"

Write-Host "Backing up database $database..."
if ([string]::IsNullOrWhiteSpace($password)) {
    & $mysqldump -u $user --default-character-set=utf8mb4 --routines --events --single-transaction $database | Set-Content -Path $backupPath -Encoding UTF8
} else {
    & $mysqldump -u $user "-p$password" --default-character-set=utf8mb4 --routines --events --single-transaction $database | Set-Content -Path $backupPath -Encoding UTF8
}

if ($LASTEXITCODE -ne 0) {
    Remove-Item -LiteralPath $backupPath -Force -ErrorAction SilentlyContinue
    throw "mysqldump failed with exit code $LASTEXITCODE. Backup was not created."
}

Get-ChildItem -Path $BackupFolder -Filter "$database-*.sql" -File |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-$KeepDays) } |
    Remove-Item -Force

Write-Host "Backup created: $backupPath"
