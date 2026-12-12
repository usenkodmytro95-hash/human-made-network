@echo off
taskkill /f /im client.exe /im viewer.exe /im hub.exe /im group-server.exe /im public-server.exe /im coord-copy.exe /im server.exe /im demo-app.exe /im cloudflared.exe >nul 2>&1
for %%t in ("hub*" "node*" "group*" "srv*") do taskkill /f /fi "WINDOWTITLE eq %%~t" >nul 2>&1
echo Stopped.
