param(
    [string]$DatabaseName = "anm_erp_demo",
    [string]$MySqlBin = "D:\xampp\mysql\bin",
    [string]$MySqlUser = "root",
    [string]$MySqlPassword = "",
    [string]$AppDbUser = "anmerp_app",
    [string]$AppDbPassword = "",
    [switch]$DropExisting
)

$ErrorActionPreference = "Stop"

$packageRoot = $PSScriptRoot
$sqlPath = Join-Path $packageRoot "database\fresh-customer.sql"
$mysql = Join-Path $MySqlBin "mysql.exe"
$appSettingsPath = Join-Path $packageRoot "app\appsettings.json"

if (-not (Test-Path $mysql)) {
    throw "mysql.exe not found at $mysql. Install XAMPP and start MySQL, or pass -MySqlBin."
}

if (-not (Test-Path $sqlPath)) {
    throw "Fresh database SQL not found: $sqlPath"
}

if ([string]::IsNullOrWhiteSpace($AppDbPassword)) {
    $chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789"
    $AppDbPassword = -join (1..20 | ForEach-Object { $chars[(Get-Random -Maximum $chars.Length)] })
}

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
    Write-Host "Dropping existing database $DatabaseName..."
    $dropSql = "DROP DATABASE IF EXISTS ``$DatabaseName``;"
    Invoke-MySqlAdminSql -Sql $dropSql
}

Write-Host "Creating/importing fresh ERP database $DatabaseName..."
$importSql = Get-Content $sqlPath -Raw
$importSql = $importSql -replace 'CREATE DATABASE IF NOT EXISTS `[^`]+`', "CREATE DATABASE IF NOT EXISTS ``$DatabaseName``"
$importSql = $importSql -replace 'USE `[^`]+`;', "USE ``$DatabaseName``;"
Invoke-MySqlAdminSql -Sql $importSql

Write-Host "Creating restricted ERP database user $AppDbUser..."
$escapedAppPassword = $AppDbPassword.Replace("'", "''")
$userSql = @"
CREATE USER IF NOT EXISTS '$AppDbUser'@'localhost' IDENTIFIED BY '$escapedAppPassword';
ALTER USER '$AppDbUser'@'localhost' IDENTIFIED BY '$escapedAppPassword';
GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, ALTER, INDEX, DROP, REFERENCES, CREATE TEMPORARY TABLES, LOCK TABLES ON ``$DatabaseName``.* TO '$AppDbUser'@'localhost';
FLUSH PRIVILEGES;
"@
Invoke-MySqlAdminSql -Sql $userSql

Write-Host "Updating appsettings.json..."
$settings = Get-Content $appSettingsPath -Raw | ConvertFrom-Json
$settings.ConnectionStrings.AuksalesMySql = "Server=localhost;Port=3306;Database=$DatabaseName;User ID=$AppDbUser;Password=$AppDbPassword;"
$settings.Database.Name = $DatabaseName
$settings.Database.User = $AppDbUser
$settings.Database.Password = $AppDbPassword
$settings.Database.MySqlCliPath = $mysql
$settings | ConvertTo-Json -Depth 10 | Set-Content -Path $appSettingsPath -Encoding UTF8

Write-Host ""
Write-Host "Fresh customer database is ready."
Write-Host "ERP DB user: $AppDbUser"
Write-Host "Demo login after install/reset: admin / admin1234."
Write-Host "Next: run Start-ANM-ERP.bat"

