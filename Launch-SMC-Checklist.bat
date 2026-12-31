@echo off
setlocal

set "APP=%~dp0SMC Equity Checklist.html"

if not exist "%APP%" (
  echo SMC Equity Checklist.html was not found.
  echo Expected: "%APP%"
  pause
  exit /b 1
)

start "" "%APP%"
