@echo off
:: ===============================
:: Nonaktifkan Realtime Protection Windows Defender Sementara (Silent)
:: ===============================

:: Cek hak Administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    exit /b
)

:: Nonaktifkan Real-time Protection secara silent
powershell -WindowStyle Hidden -Command "Set-MpPreference -DisableRealtimeMonitoring $true"
exit
