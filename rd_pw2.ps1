(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
Write-Output '=== set approve-mode=password ==='
& 'C:\Program Files\RustDesk\rustdesk.exe' --option approve-mode password 2>&1 | Out-String | Write-Output
Write-Output '=== set permanent password ==='
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-String | Write-Output
Start-Sleep 3
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 6
Write-Output '=== verify RustDesk2.toml ==='
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
Write-Output '=== verify RustDesk.toml (mask) ==='
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk.toml' | Select-String -Pattern 'approve|verification|password|key_confirmed' | ForEach-Object { $l = $_.Line; if ($l -match '^password') { Write-Output ($l.Substring(0,20) + '...(set)') } else { Write-Output $l } }
Write-Output 'PW2_DONE'
Start-Sleep 3
