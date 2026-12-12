@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Компьютер 2 (по желанию): своя группа, подключённая к узлу-связке компьютера 1.
set TS=tailscale
if exist "%ProgramFiles%\Tailscale\tailscale.exe" set TS="%ProgramFiles%\Tailscale\tailscale.exe"
set IP=
for /f "usebackq delims=" %%i in (`%TS% ip -4 2^>nul`) do if not defined IP set IP=%%i
if not defined IP set /p IP=Tailscale не найден. Введите адрес этого компьютера в Tailscale (100.x.x.x): 
set /p HUB=Адрес компьютера 1 в Tailscale (100.x.x.x): 
set /p NAME=Название вашей группы латиницей, без пробелов (например friends): 
start "group %NAME%" bin\group-server.exe --name %NAME% --bind %IP% --port 7101 --hub http://%HUB%:7000 --data data-net-v3\%NAME%
timeout /t 2 >nul
set /p INV=<data-net-v3\%NAME%\invite.txt
echo.
echo ============================================================
echo  В окне приложения вставьте приглашение (целиком):
echo    http://%IP%:7101#%INV%
echo ============================================================
start "" bin\client.exe --profile profiles-net-v3\me
pause
