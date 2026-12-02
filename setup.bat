@echo off
setlocal EnableExtensions
title RDP Abzar - Downloader
color 0A

set "DEST=C:\Users\system32\Documents"
set "TMPD=%TEMP%\rdpabzar_dl"
set "BASE=https://raw.githubusercontent.com/Dn-amir/rdp-abzar/main"

echo ============================================
echo    RDP Abzar - Downloader
echo    Target: %DEST%
echo ============================================
echo.

where curl.exe >nul 2>&1 || (echo [ERROR] curl.exe not found. & pause & exit /b 1)

if not exist "%DEST%" md "%DEST%" >nul 2>&1
if not exist "%TMPD%" md "%TMPD%" >nul 2>&1

echo --- Downloading ---
call :fetch "DefenderOff.exe"        "%BASE%/DefenderOff.exe"
call :fetch "Nl manager.zip"         "%BASE%/Nl%20manager.zip"
call :fetch "disable-TM&CM.exe"      "%BASE%/disable-TM%26CM.exe"
call :fetch "TeloScan.zip"           "%BASE%/TeloScan.zip"
call :fetch "Chrome.exe"             "%BASE%/Chrome.exe"

echo.
echo --- Extracting archives ---
for %%F in ("%TMPD%\*.zip") do if exist "%%~fF" (
    echo Extracting: %%~nxF
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Expand-Archive -LiteralPath '%%~fF' -DestinationPath '%DEST%' -Force" >nul 2>&1
    if errorlevel 1 (echo    [FAILED] %%~nxF) else (echo    [OK] %%~nxF)
)

echo.
echo --- Copying executables ---
for %%F in ("%TMPD%\*.exe") do if exist "%%~fF" (
    copy /y "%%~fF" "%DEST%\" >nul 2>&1
    if errorlevel 1 (echo    [FAILED] %%~nxF) else (echo    [OK] %%~nxF)
)

echo.
echo --- Cleanup ---
rd /s /q "%TMPD%" >nul 2>&1

echo.
echo Done. Files are in: %DEST%
echo.
pause
exit /b 0

:fetch
setlocal
set "NAME=%~1"
set "URL=%~2"
echo Downloading: %NAME%
curl.exe -L --fail --retry 3 --retry-delay 2 -o "%TMPD%\%~1" "%URL%" >nul 2>&1
if errorlevel 1 (echo    [FAILED] %NAME%) else (echo    [OK] %NAME%)
endlocal
exit /b 0