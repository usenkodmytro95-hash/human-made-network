@echo off
chcp 65001 >nul
cd /d "%~dp0"
rem Открыть окно любого демо-пользователя: anna, boris, vera, gleb, dina
set /p WHO=Кого открыть (anna, boris, vera, gleb, dina): 
start "" bin\client.exe --profile profiles-demo\%WHO%
