$cfg = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
attrib -R $cfg 2>$null | Out-Null
(Get-Content $cfg -Raw) -replace "custom-rendezvous-server = '[^']*'", "custom-rendezvous-server = '119.254.92.49:21116'" | Set-Content $cfg -Encoding Ascii
attrib +R $cfg 2>$null | Out-Null
Write-Output '--- cfg now ---'
Get-Content $cfg
(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 10
Write-Output 'IP_DIRECT_DONE'
Start-Sleep 3
