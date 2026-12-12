@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Демо: владелец узла-связки сам удаляет чужую публикацию (у vera). Сначала запустите demo.bat и подождите полминуты,
rem чтобы лок. серверы успели сделать копии публикаций.
taskkill /f /im hub.exe >nul 2>&1
timeout /t 1 >nul
bin\demo-delete.exe --data data-demo\hub --author vera
start "hub" /min bin\hub.exe --port 7000 --data data-demo\hub --debate-secs 900 --vote-secs 300 --reveal-secs 180 --appeal-wait-secs 60 --appeal-window-secs 86400
echo Откройте «Лента и поиск» у любого пользователя и нажмите «Найти»: публикация vera видна из копии, её можно вернуть на узел.
pause
