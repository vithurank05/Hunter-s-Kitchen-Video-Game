@echo off
cd /d "%~dp0"
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\build_release.ps1"
if errorlevel 1 (
  echo Build or tests failed. Read dist\build-and-test.log if available.
  pause
  exit /b 1
)
echo.
echo Build and tests completed. Candidate ZIP and build log are in dist.
echo Test the ZIP on another computer before uploading it.
pause
