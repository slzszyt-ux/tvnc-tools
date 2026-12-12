Write-Output '=== KILL UI ==='
(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
Write-Output '=== STOP SVC ==='
(sc.exe stop RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 6
Write-Output '=== START SVC ==='
(sc.exe start RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 6
Write-Output '=== START UI ==='
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output '=== PID ==='
(Get-Process -Name RustDesk -ErrorAction SilentlyContinue | ForEach-Object { Write-Output $_.Id }) | Write-Output
Write-Output 'CLEAN_DONE'
Start-Sleep 4
