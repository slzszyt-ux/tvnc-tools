$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
Copy-Item $cfg "$cfg.bak2" -Force -ErrorAction SilentlyContinue
$content = Get-Content $cfg -Raw
$content = $content -replace "local-ip-addr = '[^']*'", "local-ip-addr = '192.168.161.145'"
Set-Content $cfg $content -Encoding Ascii
attrib +R $cfg
Write-Output '--- cfg ---'
Get-Content $cfg
taskkill /IM rustdesk.exe /F 2>&1 | Out-String | Write-Output
Start-Sleep 3
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output 'FIX2_DONE'
Start-Sleep 3
