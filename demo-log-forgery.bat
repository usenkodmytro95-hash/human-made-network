@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Демо свидетелей журнала: узел-связка «переписывает историю», свидетели (серверы групп) это замечают.
rem Сначала запустите demo.bat и подождите полминуты, чтобы свидетели успели подтвердить журнал.
taskkill /f /im hub.exe >nul 2>&1
timeout /t 1 >nul
bin\demo-forge.exe --data data-demo\hub
start "hub" /min bin\hub.exe --port 7000 --data data-demo\hub --debate-secs 900 --vote-secs 300 --reveal-secs 180 --appeal-wait-secs 60 --appeal-window-secs 86400
echo Через 15 секунд откройте во вкладке «Журнал» любого пользователя: там будет тревога.
echo Чтобы вернуть демо в порядок: demo-reset.bat, потом demo.bat.
pause
