@echo off
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0debloat.ps1" -Undo
pause
