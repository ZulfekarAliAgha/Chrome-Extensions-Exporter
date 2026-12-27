@echo off
mode con: cols=85 lines=45
setlocal EnableExtensions EnableDelayedExpansion
title Chrome Extensions Exporter v0.79 [Exporter]
color 0F

:: ===================================================================
::                   _____ _____ __    _____ __    __
::                  |__   |  |  |  |  |  _  |  |  |  |
::                  |   __|  |  |  |__|     |  |__|  |
::                  |_____|_____|_____|__|__|_____|__|
::
:: PROJECT: Chrome Extensions Exporter
:: VERSION: v0.79 by Zulali 12/12/2026
:: ===================================================================

:: Auto-elevate to Administrator
net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

cd /d "%~dp0"
set "WORK_DIR=%CD%"
for /f %%A in ('"prompt $H &echo on &for %%B in (1) do rem"') do set "BS=%%A"

:MAIN
cls
call :HEADER

set "HAS_SRC1=0"
set "HAS_SRC2=0"

if exist "%WORK_DIR%\Extensions_1\*" (
    set "HAS_SRC1=1"
) else if exist "%WORK_DIR%\Extensions\*" (
    set "HAS_SRC1=1"
)

if exist "%WORK_DIR%\Extensions_2\*" (
    set "HAS_SRC2=1"
)

echo   Folder: %WORK_DIR%
echo.

if "%HAS_SRC1%"=="1" if "%HAS_SRC2%"=="1" (
    echo   Extensions_1 and Extensions_2 folders found.
    echo.
    echo ===================================================================
    set "START_ANS="
    set /p "START_ANS=%BS%  Do you want to start export? (Y/N): "
    if /i "!START_ANS!"=="Y" (
        set "SRC_MODE=BOTH"
        goto :RUN_ENGINE
    )
    if /i "!START_ANS!"=="YES" (
        set "SRC_MODE=BOTH"
        goto :RUN_ENGINE
    )
    goto :CANCELLED
)

if "%HAS_SRC1%"=="1" if "%HAS_SRC2%"=="0" (
    echo   Extensions_1 folder found. Extensions_2 folder not found.
    echo.
    echo ===================================================================
    set "START_ANS="
    set /p "START_ANS=%BS%  Do you want to start export? (Y/N): "
    if /i "!START_ANS!"=="Y" (
        set "SRC_MODE=SRC1_ONLY"
        goto :RUN_ENGINE
    )
    if /i "!START_ANS!"=="YES" (
        set "SRC_MODE=SRC1_ONLY"
        goto :RUN_ENGINE
    )
    goto :CANCELLED
)

echo   Extensions_1 not found, skipping to logged user folder.
echo.
echo   Current logged Windows user: %USERNAME%
echo.
echo ===================================================================
set "START_ANS="
set /p "START_ANS=%BS%  Do you want to start export? (Y/N): "
if /i "!START_ANS!"=="Y" (
    set "SRC_MODE=LIVE_USER"
    goto :RUN_ENGINE
)
if /i "!START_ANS!"=="YES" (
    set "SRC_MODE=LIVE_USER"
    goto :RUN_ENGINE
)

:CANCELLED
echo.
echo   Export cancelled.
echo.
echo ===================================================================
<nul set /p "=%BS%  Press any key to exit . . . "
call :READ_KEY
echo.
exit /b

:RUN_ENGINE
if not exist "%WORK_DIR%\Engine.ps1" (
    echo.
    echo   Engine.ps1 not found in "%WORK_DIR%".
    echo.
    echo ===================================================================
    <nul set /p "=%BS%  Press any key to exit . . . "
    call :READ_KEY
    echo.
    exit /b
)

cls
call :HEADER
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '%WORK_DIR%\Engine.ps1' -WorkDir '%WORK_DIR%' -TargetUser '%USERNAME%' -SourceMode '!SRC_MODE!' *>&1 | ForEach-Object { '  ' + $_ }; exit $LASTEXITCODE"
set "PS_RC=!errorlevel!"

if "!PS_RC!"=="0" (
    for /f %%D in ('powershell.exe -NoProfile -Command "Get-Date -Format 'dd_MM_yyyy'"') do set "HTML_DATE=%%D"
    echo.
    echo   Generated: Chrome_Extensions_Exporter_!HTML_DATE!.html ^(Opening...^)
    echo.
    echo   Export completed successfully.
    echo.
    echo ===================================================================
    <nul set /p "=%BS%  Press any key to exit . . . "
    call :READ_KEY
    echo.
    exit /b
)

echo.
echo   Export failed with exit code !PS_RC!.
echo.
echo ===================================================================
<nul set /p "=%BS%  Press any key to exit . . . "
call :READ_KEY
echo.
exit /b

:: ----------------------------------------------------------------------------
:: SUBROUTINES
:: ----------------------------------------------------------------------------

:HEADER
echo ===================================================================
echo                   _____ _____ __    _____ __    __
echo                  ^|__   ^|  ^|  ^|  ^|  ^|  _  ^|  ^|  ^|  ^|
echo                  ^|   __^|  ^|  ^|  ^|__^|     ^|  ^|__^|  ^|
echo                  ^|_____^|_____^|_____^|__^|__^|_____^|__^|
echo.
echo        Chrome Extensions Exporter v0.79 by Zulali 12/12/2026
echo.
echo ===================================================================
echo                         EXTENSIONS EXPORTER
echo ===================================================================
echo.
exit /b

:READ_KEY
set "KEY="
for /f "usebackq delims=" %%K in (`powershell.exe -NoProfile -Command "$ign=@(16,160,161,17,162,163,18,164,165); do { $k=[System.Console]::ReadKey($true) } while ($ign -contains [int]$k.Key); if ($k.Key -eq 27) { 'ESC' } else { $k.KeyChar }" 2^>nul`) do (
    set "KEY=%%K"
)
exit /b
