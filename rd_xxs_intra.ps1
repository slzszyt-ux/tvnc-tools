(taskkill /IM rustdesk.exe /F 2>&1 | Out-String) | Write-Output
Start-Sleep 3
$cfg = "[options]`ncustom-rendezvous-server = '172.16.22.250:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`naccess-mode = 'full'`napprove-mode = 'password'`n"
$paths = @(
  'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk2.toml',
  'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk2.toml',
  'C:\ProgramData\RustDesk\config\RustDesk2.toml',
  'C:\Program Files\RustDesk\config\RustDesk2.toml',
  'C:\Users\slzs\AppData\Roaming\RustDesk\config\RustDesk2.toml'
)
foreach ($p in $paths) { Set-Content -Path $p -Value $cfg -Encoding Ascii -ErrorAction SilentlyContinue; Write-Output ("WROTE " + $p) }
(sc.exe stop RustDesk 2>&1 | Out-Null)
Start-Sleep 4
(sc.exe start RustDesk 2>&1 | Out-Null)
Start-Sleep 6
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
Write-Output 'XXS_INTRA_DONE'
Start-Sleep 3
