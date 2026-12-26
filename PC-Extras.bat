@echo off
echo Optional PC tools: scrcpy (see and control the phone) and LocalSend (send files over Wi-Fi).
choice /c YN /m "Install them with winget"
if errorlevel 2 exit /b
winget install --id Genymobile.scrcpy -e
winget install --id LocalSend.LocalSend -e
pause
