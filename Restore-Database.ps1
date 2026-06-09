param(
    [Parameter(Mandatory = $true)]
    [string]$BackupPath,
    [string]$MySqlBin = "D:\xampp\mysql\bin",
    [string]$MySqlUser = "root",
    [string]$MySqlPassword = "",
    [switch]$DropExisting
)

$ErrorActionPreference = "Stop"

$packageRoot = $PSScriptRoot
$appSettingsPath = Join-Path $packageRoot "app\appsettings.json"
$mysql = Join-Path $MySqlBin "mysql.exe"

if (-not (Test-Path $mysql)) {
    throw "mysql.exe not found at $mysql. Pass -MySqlBin if XAMPP is installed elsewhere."
}

if (-not (Test-Path $BackupPath)) {
    throw "Backup file not found: $BackupPath"
}

if (-not (Test-Path $appSettingsPath)) {
    throw "appsettings.json not found at $appSettingsPath"
}

$settings = Get-Content $appSettingsPath -Raw | ConvertFrom-Json
$database = $settings.Database.Name

function Invoke-MySqlAdminSql {
    param([string]$Sql)
    if ([string]::IsNullOrWhiteSpace($MySqlPassword)) {
        $Sql | & $mysql -u $MySqlUser --default-character-set=utf8mb4
    } else {
        $Sql | & $mysql -u $MySqlUser "-p$MySqlPassword" --default-character-set=utf8mb4
    }

    if ($LASTEXITCODE -ne 0) {
        throw "MySQL command failed with exit code $LASTEXITCODE."
    }
}

if ($DropExisting) {
    Invoke-MySqlAdminSql -Sql "DROP DATABASE IF EXISTS ``$database``; CREATE DATABASE ``$database`` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
}

Write-Host "Restoring $BackupPath into $database..."
$restoreSql = "USE ``$database``;`r`n" + (Get-Content $BackupPath -Raw)
Invoke-MySqlAdminSql -Sql $restoreSql
Write-Host "Restore completed."
