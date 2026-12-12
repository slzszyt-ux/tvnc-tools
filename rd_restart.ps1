Write-Output 'Stopping RustDesk service...'
sc.exe stop RustDesk | Out-Null
Start-Sleep 3
Write-Output 'Setting permanent password...'
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!'
Start-Sleep 2
Write-Output 'Starting RustDesk service...'
sc.exe start RustDesk | Out-Null
Start-Sleep 6
Write-Output '--- service state ---'
(sc.exe query RustDesk | Select-String 'STATE')
Write-Output 'RESTART_DONE'
Start-Sleep 3
