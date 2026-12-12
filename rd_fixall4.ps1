$paths = @(
  'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk2.toml',
  'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk2.toml',
  'C:\ProgramData\RustDesk\config\RustDesk2.toml',
  'C:\Program Files\RustDesk\config\RustDesk2.toml'
)
$cfg = "[options]`ncustom-rendezvous-server = '119.254.92.49:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`naccess-mode = 'full'`napprove-mode = 'password'`n"
foreach ($p in $paths) {
  attrib -R $p 2>$null | Out-Null
  Set-Content -Path $p -Value $cfg -Encoding Ascii
  Write-Output ("WROTE " + $p)
}
(sc.exe stop RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 5
(sc.exe start RustDesk 2>&1 | Out-String) | Write-Output
Start-Sleep 8
(sc.exe query RustDesk | Select-String 'STATE') | Write-Output
Write-Output 'FIXALL4_DONE'
Start-Sleep 3
