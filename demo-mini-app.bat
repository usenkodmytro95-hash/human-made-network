@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Пример стороннего приложения «Табель» в группе family. Сначала запустите demo.bat.
rem Ключ приложения создан при заполнении демо (так же он сохраняется из вкладки «Группы» → «Приложения и права»).
echo Приложение видит только формы, отчёты и статусы группы family — не переписку и не другие группы.
echo Заполните форму «Покупки к празднику» за gleb (demo-user.bat, выберите gleb) — приложение напишет сводку в чат.
bin\demo-app.exe --key profiles-demo\app-timesheet.json --send "проверка канала"
bin\demo-app.exe --key profiles-demo\app-timesheet.json --watch
pause
