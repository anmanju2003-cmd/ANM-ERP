@echo off
setlocal

set "APP_DIR=%~dp0app"
set "APP_EXE=%APP_DIR%\Auksales.Web.exe"
set "APP_URL=http://localhost:5100"

echo Starting ANM-ERP at %APP_URL% ...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$portPids = @(Get-NetTCPConnection -LocalPort 5100 -State Listen -ErrorAction SilentlyContinue | Select-Object -ExpandProperty OwningProcess -Unique); foreach ($pid in $portPids) { Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue }"

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$env:ASPNETCORE_ENVIRONMENT='Production'; Start-Process -FilePath '%APP_EXE%' -ArgumentList @('--urls','%APP_URL%') -WorkingDirectory '%APP_DIR%' -RedirectStandardOutput '%~dp0anm-erp.log' -RedirectStandardError '%~dp0anm-erp.err.log' -WindowStyle Hidden"

echo.
echo ANM-ERP started.
echo Open: %APP_URL%
echo.
pause

