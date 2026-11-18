@echo off
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0server-setup.ps1"
if errorlevel 1 pause