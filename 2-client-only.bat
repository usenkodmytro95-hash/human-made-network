@echo off
cd /d "%~dp0"
rem Компьютер 2: только приложение. Адреса и код приглашения - от компьютера 1.
start "" bin\client.exe --profile profiles-net-v3\me
