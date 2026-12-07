@echo off
cd /d "%~dp0"
if not exist "CampusCafe.exe" (
  echo CampusCafe.exe is missing. Extract the entire release ZIP first.
  pause
  exit /b 1
)
"%~dp0CampusCafe.exe"
if errorlevel 1 pause
