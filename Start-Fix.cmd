@echo off
setlocal
powershell.exe -NoLogo -NoProfile -STA -ExecutionPolicy RemoteSigned -File "%~dp0Start-Fix.ps1"
if errorlevel 1 (
    echo The fix did not complete. See the README for setup and recovery.
    pause
    exit /b 1
)
exit /b 0
