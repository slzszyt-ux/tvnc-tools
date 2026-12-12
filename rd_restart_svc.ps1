(sc.exe stop RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 5
(sc.exe start RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 6
(sc.exe query RustDesk | Select-String 'STATE') | Write-Output
Write-Output 'SVC_RESTARTED'
Start-Sleep 2
