Write-Output '=== STOP ==='
(sc.exe stop RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 5
Write-Output '=== START ==='
(sc.exe start RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 8
Write-Output '=== STATE ==='
(sc.exe query RustDesk | Select-String 'STATE') | Write-Output
Write-Output '=== PID ==='
(Get-Process -Name RustDesk -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Id) | Write-Output
Write-Output 'RESTART2_DONE'
Start-Sleep 4
