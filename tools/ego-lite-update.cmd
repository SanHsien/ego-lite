@echo off
rem SanHsien ego-lite manual updater
chcp 65001 >nul
setlocal
set "updater=%USERPROFILE%\.local\share\ego-lite-updater\ego-repo-update.ps1"
if not exist "%updater%" (
  echo Updater not found. Run tools\ego-repo-update.ps1 Install from the repo.
  pause
  exit /b 1
)
"__PWSH__" -NoLogo -NoProfile -File "%updater%" -Action Run
set "result=%errorlevel%"
echo.
if not "%result%"=="0" echo Update failed. See the updater log.
pause
exit /b %result%
