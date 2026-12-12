# Компьютер-хозяин с публичным адресом через Cloudflare Quick Tunnel (без аккаунта).
# Клиентам (компьютер, телефон) ничего, кроме приложения, не нужно.
# ТОЛЬКО ДЛЯ ТЕСТА.
$ErrorActionPreference = "Stop"
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Set-Location $PSScriptRoot
$cf = Join-Path $PSScriptRoot "bin\cloudflared.exe"
if (!(Test-Path $cf)) {
    Write-Host "Скачиваю cloudflared (официальная программа Cloudflare, ~50 МБ)..."
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    Invoke-WebRequest "https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe" -OutFile $cf -UseBasicParsing
}
New-Item -ItemType Directory -Force "data-public-v3" | Out-Null

function Start-Tunnel($port, $log) {
    Remove-Item $log -ErrorAction SilentlyContinue
    Start-Process $cf -ArgumentList "tunnel", "--no-autoupdate", "--url", "http://127.0.0.1:$port", "--logfile", "`"$log`"" -WindowStyle Minimized | Out-Null
}
function Wait-Url($log) {
    for ($i = 0; $i -lt 90; $i++) {
        Start-Sleep 1
        if (Test-Path $log) {
            $m = Select-String -Path $log -Pattern "https://[a-z0-9-]+\.trycloudflare\.com" | Select-Object -First 1
            if ($m) { return $m.Matches[0].Value }
        }
    }
    throw "Туннель не поднялся за 90 секунд. Проверьте интернет и запустите снова."
}

Write-Host "Запускаю узел-связку и туннели (до минуты)..."
Start-Process "bin\hub.exe" -ArgumentList "--port", "7000", "--data", "data-public-v3\hub" -WindowStyle Minimized | Out-Null
$hubLog = Join-Path $PSScriptRoot "data-public-v3\tunnel-hub.log"
$grpLog = Join-Path $PSScriptRoot "data-public-v3\tunnel-group.log"
Start-Tunnel 7000 $hubLog
Start-Tunnel 7101 $grpLog
$hubUrl = Wait-Url $hubLog
$grpUrl = Wait-Url $grpLog
Start-Process "bin\group-server.exe" -ArgumentList "--name", "home", "--port", "7101", "--hub", "http://127.0.0.1:7000", "--public-url", $grpUrl, "--public-hub", $hubUrl, "--data", "data-public-v3\home" -WindowStyle Minimized | Out-Null
for ($i = 0; $i -lt 20 -and !(Test-Path "data-public-v3\home\invite.txt"); $i++) { Start-Sleep 1 }
$invite = (Get-Content "data-public-v3\home\invite.txt" -Raw).Trim()

$info = @"
Сеть без ИИ — приглашение (вставьте целиком в поле «Приглашение» при входе):
$grpUrl#$invite
"@
Set-Content -Path "data-public-v3\connection.txt" -Value $info -Encoding UTF8
try { Set-Clipboard -Value $info } catch {}
Write-Host ""
Write-Host "============================================================"
Write-Host $info
Write-Host "============================================================"
Write-Host "Это уже скопировано в буфер обмена и сохранено в data-public-v3\connection.txt."
Write-Host "Отправьте это тем, кого приглашаете. Код приглашения — как пароль: не публикуйте его."
Write-Host "Адреса меняются при каждом запуске: после перезапуска отправьте людям новое приглашение (вкладка «Серверы»)."
Write-Host "ТОЛЬКО ДЛЯ ТЕСТА: сквозного шифрования нет, переписка хранится на этом компьютере."
Write-Host ""
Start-Process "bin\client.exe" -ArgumentList "--profile", "profiles-public-v3\me"
Write-Host "Пока это окно открыто, сеть работает. Чтобы остановить всё — закройте окно и запустите stop.bat."
Read-Host "Нажмите Enter, чтобы закрыть это окно (серверы продолжат работать до stop.bat)"
