(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 4
$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
attrib -R $cfg 2>$null | Out-Null
$c = Get-Content $cfg -Raw
$c = $c -replace "custom-rendezvous-server = '[^']*'", "custom-rendezvous-server = '119.254.92.49:21116'"
$c = $c -replace "local-ip-addr = '[^']*'", "local-ip-addr = '192.168.161.145'"
Set-Content $cfg $c -Encoding Ascii
Write-Output '--- cfg ---'
Get-Content $cfg
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 12
Write-Output '--- procs ---'
(tasklist /fi "imagename eq RustDesk.exe" | Out-String) | Write-Output
Write-Output 'FIXFINAL_DONE'
Start-Sleep 3
