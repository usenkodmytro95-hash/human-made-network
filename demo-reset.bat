@echo off
cd /d "%~dp0"
taskkill /f /im client.exe /im hub.exe /im group-server.exe /im public-server.exe /im coord-copy.exe /im server.exe /im demo-app.exe >nul 2>&1
for %%t in ("hub*" "node*" "group*" "srv*") do taskkill /f /fi "WINDOWTITLE eq %%~t" >nul 2>&1
rmdir /s /q data-demo profiles-demo 2>nul
echo Demo data removed. Run demo.bat to start again.
pause
