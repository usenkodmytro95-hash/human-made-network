@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Новый человек входит только по нику. Серверы — по желанию: на экране входа нажмите
rem «Открыть набор серверов…» и выберите profiles-demo\server-set.txt (или войдите вообще без серверов).
set /p WHO=Ник нового человека (латиницей, например alex): 
start "" bin\client.exe --profile profiles-demo\%WHO%
