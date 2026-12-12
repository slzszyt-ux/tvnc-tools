$ErrorActionPreference = 'Continue'
$inst = 'C:\Program Files\RustDesk\rustdesk.exe'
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
Write-Output '--- id ---'
Get-Content "$cfg\RustDesk.toml" -ErrorAction SilentlyContinue | Select-String '^id'
Get-Service RustDesk | Select-Object Status,Name
Write-Output 'FIX_OK'
