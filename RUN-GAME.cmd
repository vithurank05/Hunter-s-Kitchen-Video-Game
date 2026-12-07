@echo off
cd /d "%~dp0"
where odin >nul 2>&1
if errorlevel 1 (
  echo Odin was not found. Install the Windows Odin toolchain used for CP6.
  pause
  exit /b 1
)
odin run src
if errorlevel 1 pause
