@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Проверка: все программы на месте (Защитник Windows иногда забирает новые exe в карантин).
for %%f in (hub group-server server public-server coord-copy demo-seed client viewer) do (
  if not exist bin\%%f.exe (
    echo ОШИБКА: нет файла bin\%%f.exe
    echo Возможно, его забрал Защитник Windows: Параметры - Конфиденциальность и защита - Безопасность Windows -
    echo Защита от вирусов и угроз - Журнал защиты. Там можно восстановить файл и разрешить его. Или распакуйте архив заново.
    pause
    exit /b 1
  )
)
rem Демо на одном компьютере: четыре узла сети, две группы, пять пользователей.
rem Сроки суда для демо короткие: разбирательство 15 мин, совещание 5 мин, раскрытие голосов 3 мин, апелляция через 1 мин после решения, подать можно в течение суток.
start "hub" /min cmd /c "chcp 65001 >nul & bin\hub.exe --port 7000 --data data-demo\hub --operator anna --node-probation-secs 60 --debate-secs 900 --vote-secs 300 --reveal-secs 180 --appeal-wait-secs 60 --appeal-window-secs 86400 & echo. & echo Сервер hub остановился, причина написана выше. & pause"
timeout /t 1 >nul
rem Ещё три равноправных узла «волонтёров» (держат Борис, Вера и Анна). 2.9: запись принимается, когда её подписали 2/3 узлов (3 из 4) — сеть работает и при одном выключенном узле.
rem Новый узел минуту на испытательном сроке (в настоящей сети — 7 дней), потом голосует наравне.
start "node 2" /min cmd /c "chcp 65001 >nul & bin\hub.exe --port 7001 --data data-demo\node2 --join http://127.0.0.1:7000 --operator boris & echo. & echo Узел 2 остановился, причина написана выше. & pause"
start "node 3" /min cmd /c "chcp 65001 >nul & bin\hub.exe --port 7002 --data data-demo\node3 --join http://127.0.0.1:7000 --operator vera & echo. & echo Узел 3 остановился, причина написана выше. & pause"
start "node 4" /min cmd /c "chcp 65001 >nul & bin\hub.exe --port 7003 --data data-demo\node4 --join http://127.0.0.1:7000 --operator anna & echo. & echo Узел 4 остановился, причина написана выше. & pause"
start "group family" /min cmd /c "chcp 65001 >nul & bin\group-server.exe --name family --port 7101 --data data-demo\family --invite family --invite-days 3650 & echo. & echo Сервер group family остановился, причина написана выше. & pause"
start "group friends" /min cmd /c "chcp 65001 >nul & bin\group-server.exe --name friends --port 7102 --data data-demo\friends --invite friends --invite-days 3650 & echo. & echo Сервер group friends остановился, причина написана выше. & pause"
rem Одна программа сервера с ролями. Копия координационного сервера + три сервера пабликов (каждый кусок файла — на 2 из 3).
start "srv mirror" /min cmd /c "chcp 65001 >nul & bin\server.exe --roles coord-copy,public --name mirror --port 7300 --hub http://127.0.0.1:7000 --data data-demo\pub1 --copies 2 --gossip-secs 5 & echo. & echo Сервер srv mirror остановился, причина написана выше. & pause"
start "srv pub2" /min cmd /c "chcp 65001 >nul & bin\server.exe --roles public --name pub2 --port 7310 --hub http://127.0.0.1:7000 --data data-demo\pub2 --copies 2 --gossip-secs 5 & echo. & echo Сервер srv pub2 остановился, причина написана выше. & pause"
start "srv pub3" /min cmd /c "chcp 65001 >nul & bin\server.exe --roles public --name pub3 --port 7320 --hub http://127.0.0.1:7000 --data data-demo\pub3 --copies 2 --gossip-secs 5 & echo. & echo Сервер srv pub3 остановился, причина написана выше. & pause"
rem demo-seed сам ждёт, пока серверы запустятся, и только потом создаёт пользователей.
bin\demo-seed.exe --profiles profiles-demo
if errorlevel 1 exit /b 1
rem Набор серверов для нового человека (demo-newcomer.bat): 4 узла и приглашения на оба сервера.
if exist profiles-demo\server-set.txt echo Набор серверов для нового человека: profiles-demo\server-set.txt (откройте его при входе, см. demo-newcomer.bat)
start "" bin\client.exe --profile profiles-demo\anna
start "" bin\client.exe --profile profiles-demo\vera
start "" bin\client.exe --profile profiles-demo\gleb
