Write-Output ("BEFORE_PID=" + ((Get-Process -Name RustDesk -ErrorAction SilentlyContinue).Id -join ','))
Write-Output '=== STOP ==='
(sc.exe stop RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 6
Write-Output '=== START ==='
(sc.exe start RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 9
Write-Output ("AFTER_PID=" + ((Get-Process -Name RustDesk -ErrorAction SilentlyContinue).Id -join ','))
Write-Output '=== cfg ==='
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml' -ErrorAction SilentlyContinue
Write-Output 'RESTART_DONE'
Start-Sleep 3
