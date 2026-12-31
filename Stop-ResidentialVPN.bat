@echo off
setlocal EnableExtensions

:: Auto-elevate to Administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ========================================
echo   Residential VPN ^& sdk-agent Cleanup
echo ========================================
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference = 'SilentlyContinue';" ^
  "Write-Host '[1/3] Checking Scheduled Tasks...' -ForegroundColor White;" ^
  "$tasks = Get-ScheduledTask | Where-Object { $_.TaskName -like 'residential_vpn-helper*' -or $_.TaskName -like '*sdk-agent*' -or (($_.Actions | Out-String) -like '*sdk-agent*') };" ^
  "if ($tasks) {" ^
  "  foreach ($t in $tasks) {" ^
  "    Stop-ScheduledTask -TaskName $t.TaskName -TaskPath $t.TaskPath;" ^
  "    Disable-ScheduledTask -TaskName $t.TaskName -TaskPath $t.TaskPath | Out-Null;" ^
  "    Write-Host ('  [OK] Stopped & Disabled task: ' + $t.TaskName) -ForegroundColor Green;" ^
  "  }" ^
  "} else {" ^
  "  Write-Host '  [INFO] No matching Scheduled Task found.' -ForegroundColor DarkGray;" ^
  "}" ^
  "Write-Host '';" ^
  "Write-Host '[2/3] Stopping sdk-agent process(es)...' -ForegroundColor White;" ^
  "$procs = Get-Process | Where-Object { $_.ProcessName -like 'sdk-agent*' };" ^
  "if ($procs) {" ^
  "  foreach ($p in $procs) {" ^
  "    Stop-Process -Id $p.Id -Force;" ^
  "    Write-Host ('  [OK] Terminated: ' + $p.ProcessName + ' (PID: ' + $p.Id + ')') -ForegroundColor Green;" ^
  "  }" ^
  "} else {" ^
  "  Write-Host '  [INFO] sdk-agent is not currently running.' -ForegroundColor DarkGray;" ^
  "}" ^
  "Write-Host '';" ^
  "Write-Host '[3/3] Verifying it did not restart...' -ForegroundColor White;" ^
  "Start-Sleep -Seconds 2;" ^
  "$again = Get-Process | Where-Object { $_.ProcessName -like 'sdk-agent*' };" ^
  "if ($again) {" ^
  "  Write-Host '  [WARN] sdk-agent started again! Killing once more...' -ForegroundColor Yellow;" ^
  "  foreach ($p in $again) { Stop-Process -Id $p.Id -Force; Write-Host ('  [OK] Terminated again: ' + $p.ProcessName + ' (PID: ' + $p.Id + ')') -ForegroundColor Green; }" ^
  "  Write-Host '  [TIP] Close the Residential VPN app completely (System Tray -> Exit).' -ForegroundColor Yellow;" ^
  "} else {" ^
  "  Write-Host '  [OK] sdk-agent is stopped and did not restart.' -ForegroundColor Green;" ^
  "}"

echo.
echo Done!
pause
