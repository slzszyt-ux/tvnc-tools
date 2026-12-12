Write-Output '=== restore firewall ==='
(netsh advfirewall set allprofiles state on 2>&1 | Out-String) | Write-Output
Write-Output '=== restore defender ==='
(Set-MpPreference -DisableRealtimeMonitoring $false 2>&1 | Out-String) | Write-Output
attrib -R 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml' 2>$null | Out-Null
Remove-Item 'C:\Users\yexiuli\.openclaw\rd_*.ps1' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\rd-win.exe' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\config_setup.ps1' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\shot.png' -Force -ErrorAction SilentlyContinue
Remove-Item 'C:\Users\yexiuli\.openclaw\rdcap.*' -Force -ErrorAction SilentlyContinue
Write-Output 'RESTORED_AND_CLEANED'
