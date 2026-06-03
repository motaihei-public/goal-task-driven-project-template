@echo off
setlocal

set "SCRIPT_DIR=%~dp0"
set "DEST_PATH=%~1"
set "PROJECT_NAME=%~2"

if "%DEST_PATH%"=="" (
  set /p DEST_PATH=Enter destination folder path: 
)

if "%PROJECT_NAME%"=="" (
  set /p PROJECT_NAME=Enter project name ^(ASCII alphanumeric only^): 
)

powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%SCRIPT_DIR%scripts\deploy.ps1" -DestinationPath "%DEST_PATH%" -ProjectName "%PROJECT_NAME%"

set "EXIT_CODE=%ERRORLEVEL%"
echo.
if not "%EXIT_CODE%"=="0" (
  echo Deployment failed. Exit code: %EXIT_CODE%
) else (
  echo Deployment completed.
)
echo.
pause
exit /b %EXIT_CODE%

