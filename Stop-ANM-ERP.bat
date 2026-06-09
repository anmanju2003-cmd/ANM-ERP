@echo off
setlocal

echo Stopping ANM-ERP ...

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$listeners = Get-NetTCPConnection -LocalPort 5100 -State Listen -ErrorAction SilentlyContinue; $pids = @($listeners | Select-Object -ExpandProperty OwningProcess -Unique); foreach ($pid in $pids) { Stop-Process -Id $pid -Force -ErrorAction SilentlyContinue; Write-Host ('Stopped process ' + $pid) }"

echo.
echo Done.
pause

