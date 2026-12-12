$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
Copy-Item $cfg "$cfg.bak" -Force -ErrorAction SilentlyContinue
$c = Get-Content $cfg | Where-Object { $_ -notmatch 'local-ip-addr' }
Set-Content $cfg $c -Encoding Ascii
Write-Output '--- new cfg ---'
Get-Content $cfg
taskkill /IM rustdesk.exe /F 2>&1 | Out-String | Write-Output
Start-Sleep 3
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output 'FIX_DONE'
Start-Sleep 3
