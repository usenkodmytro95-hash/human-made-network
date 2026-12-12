@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Новый человек входит по нику; приглашение вставьте в поле «Серверы — по желанию». В демо — постоянное приглашение сервера family (администратор anna).
echo Приглашение для демо (уже скопировано в буфер обмена): http://127.0.0.1:7101#family
<nul set /p "=http://127.0.0.1:7101#family" | clip
start "" bin\client.exe --profile profiles-demo\newbie
