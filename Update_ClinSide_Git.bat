@echo off
setlocal EnableExtensions
chcp 65001 >nul
title ClinSide Update
set "APP_DIR=%~dp0"

echo ClinSide will be updated from the latest Windows release.
if /I "%CLINSIDE_UPDATE_FROM_APP%"=="1" (
    echo Closing ClinSide before updating...
    timeout /t 5 /nobreak >nul
) else (
    echo Close ClinSide and stop its local server before continuing.
)
choice /C YN /M "Continue with update"
if errorlevel 2 goto :cancel

set "LATEST_PS1=%TEMP%\Update_ClinSide_Git_%RANDOM%%RANDOM%.ps1"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/chlee4658/ClinSide_public/main/Update_ClinSide_Git.ps1' -OutFile '%LATEST_PS1%'"
if errorlevel 1 goto :failed

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%LATEST_PS1%"
set "RESULT=%ERRORLEVEL%"
del /q "%LATEST_PS1%" >nul 2>&1
if not "%RESULT%"=="0" goto :failed

echo.
echo Update complete. Start ClinSide.bat.
goto :end

:cancel
echo Update cancelled.
goto :end

:failed
del /q "%LATEST_PS1%" >nul 2>&1
echo.
echo Update failed. The pre-update backup, if created, remains available.
pause
exit /b 1

:end
pause
exit /b 0
