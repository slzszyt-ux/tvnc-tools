$inst = 'C:\Program Files\RustDesk\rustdesk.exe'
$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config'
Stop-Service RustDesk -ErrorAction SilentlyContinue
Start-Process taskkill -ArgumentList '/IM','rustdesk.exe','/F' -ErrorAction SilentlyContinue
Start-Sleep 2
$content = "rendezvous_server = 'uwork.trs.cn:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`n`n[options]`nav1-test = 'Y'`n"
Set-Content -Path "$cfg\RustDesk2.toml" -Value $content -Encoding Ascii
Write-Output 'WRITTEN'
Start-Service RustDesk -ErrorAction SilentlyContinue
Start-Sleep 3
Start-Process $inst
Start-Sleep 6
Write-Output '--- verify ---'
Get-Content "$cfg\RustDesk2.toml"
Write-Output 'FIX2_DONE'
