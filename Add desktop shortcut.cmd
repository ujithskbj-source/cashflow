@echo off
rem Creates or updates the "Cyrox Cash Flow" shortcut on your desktop, with the Divine Extracts icon.
rem It opens the online cash flow system in its own app window, using Microsoft Edge.
rem Safe to run again: it only touches this shortcut. Your data is not affected.
set "CF=%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$d = $env:CF.TrimEnd('\');" ^
  "$edge = @(${env:ProgramFiles(x86)} + '\Microsoft\Edge\Application\msedge.exe', $env:ProgramFiles + '\Microsoft\Edge\Application\msedge.exe') | Where-Object { Test-Path $_ } | Select-Object -First 1;" ^
  "if (-not $edge) { Write-Host 'Microsoft Edge was not found.'; exit 1 }" ^
  "$desk = [Environment]::GetFolderPath('Desktop'); Remove-Item (Join-Path $desk 'Cyrox Cash Flow.url') -ErrorAction SilentlyContinue;" ^
  "$lnk = Join-Path $desk 'Cyrox Cash Flow.lnk';" ^
  "$ws = New-Object -ComObject WScript.Shell; $s = $ws.CreateShortcut($lnk);" ^
  "$s.TargetPath = $edge; $s.Arguments = '--app=https://ujithskbj-source.github.io/cashflow/'; $s.WorkingDirectory = Split-Path $edge;" ^
  "if (Test-Path (Join-Path $d 'cashflow.ico')) { $s.IconLocation = (Join-Path $d 'cashflow.ico') + ',0' };" ^
  "$s.Description = 'Cyrox Cash Flow - cash flow management system'; $s.Save();" ^
  "try { & ie4uinit.exe -show } catch {};" ^
  "Write-Host 'Done: the Cyrox Cash Flow shortcut is on your desktop.'"
echo.
pause
