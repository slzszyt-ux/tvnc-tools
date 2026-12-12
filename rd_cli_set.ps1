$exe = 'C:\Program Files\RustDesk\rustdesk.exe'
$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config'
Stop-Service RustDesk -ErrorAction SilentlyContinue
Start-Process taskkill -ArgumentList '/IM','rustdesk.exe','/F' -ErrorAction SilentlyContinue
Start-Sleep 2
$r1 = & $exe --server uwork.trs.cn:21116 2>&1
Write-Output "server-cmd=$r1"
$r2 = & $exe --key XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs= 2>&1
Write-Output "key-cmd=$r2"
Start-Sleep 2
Start-Service RustDesk -ErrorAction SilentlyContinue
Start-Sleep 3
Start-Process $exe
Start-Sleep 6
Write-Output '--- verify ---'
Get-Content "$cfg\RustDesk2.toml"
Write-Output 'CLI_SET_DONE'
