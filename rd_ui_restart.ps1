(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 4
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 12
Write-Output '--- procs after ---'
(tasklist /fi "imagename eq RustDesk.exe" | Out-String) | Write-Output
Write-Output 'UI_RESTART_DONE'
Start-Sleep 4
