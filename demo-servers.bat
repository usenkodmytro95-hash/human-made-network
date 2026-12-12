@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Демо 1.6: что будет, если сервер пропал. Сначала запустите demo.bat и подождите минуту,
rem чтобы серверы пабликов обменялись публикациями и разложили куски файлов.
:menu
echo.
echo 1 - выключить координационный сервер (узел-связку)
echo 2 - включить координационный сервер обратно
echo 3 - выключить сервер пабликов pub3 (куски, что были на нём, докопируются на другие)
echo 4 - включить pub3 обратно
echo 0 - выход
set /p k=Выбор: 
if "%k%"=="1" (
  taskkill /f /im hub.exe >nul 2>&1
  echo Координационный сервер выключен. В приложении нажмите «Найти» в ленте: публикации и файлы придут с серверов пабликов,
  echo а суды и метки пересчитаются по журналу с копии координационного сервера ^(вкладка «Суды»^).
)
if "%k%"=="2" start "hub" /min bin\hub.exe --port 7000 --data data-demo\hub --debate-secs 900 --vote-secs 300 --reveal-secs 180 --appeal-wait-secs 60 --appeal-window-secs 86400
if "%k%"=="3" (
  powershell -NoProfile -Command "Get-CimInstance Win32_Process | Where-Object { $_.CommandLine -match 'pub3' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }"
  echo pub3 выключен. Через 10-20 секунд в «Настройки сети» - «Серверы сети» - «Обновить» видно, что pub1 и pub2 держат все куски.
)
if "%k%"=="4" start "srv pub3" /min bin\server.exe --roles public --name pub3 --port 7320 --hub http://127.0.0.1:7000 --data data-demo\pub3 --copies 2 --gossip-secs 5
if "%k%"=="0" exit /b
goto menu
