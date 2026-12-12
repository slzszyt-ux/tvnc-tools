Write-Output '=== disable firewall ==='
(netsh advfirewall set allprofiles state off 2>&1 | Out-String) | Write-Output
Write-Output '=== disable defender realtime ==='
(Set-MpPreference -DisableRealtimeMonitoring $true 2>&1 | Out-String) | Write-Output
Write-Output '=== restart rustdesk ==='
(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output 'DISABLED_DONE'
Start-Sleep 3
