Write-Output '=== restore firewall ==='
(netsh advfirewall set allprofiles state on 2>&1 | Out-String) | Write-Output
Write-Output '=== restore defender realtime ==='
(Set-MpPreference -DisableRealtimeMonitoring $false 2>&1 | Out-String) | Write-Output
attrib -R 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml' 2>$null | Out-Null
Write-Output '=== set permanent password ==='
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-String | Write-Output
Start-Sleep 3
Write-Output '=== verify password set ==='
Select-String -Path 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk.toml' -Pattern '^password' -ErrorAction SilentlyContinue | ForEach-Object { $v = $_.Line; if ($v.Length -gt 25) { Write-Output ($v.Substring(0,25) + '...(hash set)') } else { Write-Output $v } }
Write-Output '=== cleanup temp ==='
Remove-Item 'C:\Users\yexiuli\.openclaw\rd_*.ps1' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\rd-win.exe' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\config_setup.ps1' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\shot.png' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\rdcap.*' -Force -ErrorAction SilentlyContinue
Write-Output 'FINAL_DONE'
Start-Sleep 3
