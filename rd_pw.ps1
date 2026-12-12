(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-String | Write-Output
Start-Sleep 3
Write-Output '=== verify ==='
Select-String -Path 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk.toml' -Pattern '^password' -ErrorAction SilentlyContinue | ForEach-Object { $v = $_.Line; if ($v.Length -gt 25) { Write-Output ($v.Substring(0,25) + '...(hash set)') } else { Write-Output $v } }
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 6
Write-Output 'PW_DONE'
Start-Sleep 2
