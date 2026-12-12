(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
$cfg = "[options]`ncustom-rendezvous-server = '172.16.22.250:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`naccess-mode = 'full'`napprove-mode = 'password'`n"
Set-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml' $cfg -Encoding Ascii
Set-Content 'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk2.toml' $cfg -Encoding Ascii
(sc.exe stop RustDesk 2>&1 | Out-Null)
Start-Sleep 4
(sc.exe start RustDesk 2>&1 | Out-Null)
Start-Sleep 6
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output 'LEAF_INTRA_DONE'
Start-Sleep 3
