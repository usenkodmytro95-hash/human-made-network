@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Компьютер 1: узел-связка + сервер группы, доступные только через Tailscale.
set TS=tailscale
if exist "%ProgramFiles%\Tailscale\tailscale.exe" set TS="%ProgramFiles%\Tailscale\tailscale.exe"
set IP=
for /f "usebackq delims=" %%i in (`%TS% ip -4 2^>nul`) do if not defined IP set IP=%%i
if not defined IP set /p IP=Tailscale не найден. Введите адрес этого компьютера в Tailscale (100.x.x.x): 
echo Адрес этого компьютера в Tailscale: %IP%
start "hub" bin\hub.exe --bind %IP% --port 7000 --data data-net-v3\hub
timeout /t 1 >nul
start "group home" bin\group-server.exe --name home --bind %IP% --port 7101 --hub http://%IP%:7000 --data data-net-v3\home
timeout /t 2 >nul
echo.
echo ============================================================
echo  Передайте второму человеку:
set /p INV=<data-net-v3\home\invite.txt
echo    Приглашение (вставить целиком при входе): http://%IP%:7101#%INV%
echo ============================================================
echo  Если Windows спросит про брандмауэр - разрешите доступ.
echo  Серверы слушают только адрес Tailscale, из обычной сети их не видно.
echo.
start "" bin\client.exe --profile profiles-net-v3\me
pause
