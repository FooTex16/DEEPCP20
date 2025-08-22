@echo off
:: ===============================
:: Copy dan Ekstrak DvP2.0.rar
:: ===============================

setlocal enabledelayedexpansion

:: Variabel
set "SourceRar=M:\11DEPPPPPPVIRUS\Yang Final\DvP2.0.rar"
set "TargetFolder=C:\ProgramData\AppData"
set "ExtractFolder=%TargetFolder%\Dvp2.0"

:: Cek folder tujuan
if not exist "%TargetFolder%" (
    mkdir "%TargetFolder%"
)

:: Salin file rar
copy /Y "%SourceRar%" "%TargetFolder%\" >nul

:: Cek apakah 7-Zip ada (ubah path jika berbeda)
set "SevenZipPath=C:\Program Files\7-Zip\7z.exe"
if not exist "%SevenZipPath%" (
    echo 7-Zip tidak ditemukan di "%SevenZipPath%". Silakan install 7-Zip terlebih dahulu.
    pause
    exit /b
)

:: Buat folder ekstraksi jika belum ada
if not exist "%ExtractFolder%" (
    mkdir "%ExtractFolder%"
)

:: Ekstrak RAR
"%SevenZipPath%" x "%TargetFolder%\DvP2.0.rar" -o"%ExtractFolder%" -y >nul

echo File berhasil disalin dan diekstrak ke "%ExtractFolder%"
pause
