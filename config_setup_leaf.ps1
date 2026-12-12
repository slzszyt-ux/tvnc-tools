$ErrorActionPreference = 'Continue'
$exe = 'C:\Users\yexiuli\.openclaw\rd-win.exe'
$inst = 'C:\Program Files\RustDesk\rustdesk.exe'
Write-Output 'Installing...'
Start-Process $exe -ArgumentList '--silent-install' -Wait
Start-Sleep 5
if (-not (Test-Path $inst)) { Write-Output 'INSTALL_FAIL: exe not found'; exit 1 }
Write-Output 'INSTALL_OK'
$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config'
New-Item -ItemType Directory -Force -Path $cfg | Out-Null
Stop-Service RustDesk -ErrorAction SilentlyContinue
Start-Process taskkill -ArgumentList '/IM','rustdesk.exe','/F' -ErrorAction SilentlyContinue
Start-Sleep 2
$toml = "[options]`ncustom-rendezvous-server = 'uwork.trs.cn:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`n"
Set-Content -Path "$cfg\RustDesk2.toml" -Value $toml -Encoding Ascii
Write-Output 'CONFIG_WRITTEN'
Start-Service RustDesk -ErrorAction SilentlyContinue
Start-Sleep 3
Start-Process $inst -ArgumentList '--password','RdTest2026!'
Start-Sleep 3
Write-Output '--- device id ---'
Get-Content "$cfg\RustDesk.toml" -ErrorAction SilentlyContinue | Select-String '^id|^enc_id'
Write-Output '--- service ---'
(Get-Service RustDesk -ErrorAction SilentlyContinue).Status
Write-Output 'SETUP_OK'
