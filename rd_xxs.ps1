$out = @()
Write-Output '=== silent install ==='
Start-Process 'C:\Users\slzs\.openclaw\rd-win.exe' -ArgumentList '--silent-install' -Wait
Start-Sleep 5
if (-not (Test-Path 'C:\Program Files\RustDesk\rustdesk.exe')) { Write-Output 'INSTALL_FAIL'; $out += 'INSTALL_FAIL' } else { Write-Output 'INSTALL_OK'; $out += 'INSTALL_OK' }
$cfg = "[options]`ncustom-rendezvous-server = '119.254.92.49:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`naccess-mode = 'full'`napprove-mode = 'password'`n"
$paths = @(
  'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config',
  'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config',
  'C:\ProgramData\RustDesk\config',
  'C:\Program Files\RustDesk\config',
  'C:\Users\slzs\AppData\Roaming\RustDesk\config'
)
foreach ($p in $paths) {
  New-Item -ItemType Directory -Force -Path $p -ErrorAction SilentlyContinue | Out-Null
  Set-Content -Path "$p\RustDesk2.toml" -Value $cfg -Encoding Ascii
  $out += "WROTE $p"
}
taskkill /IM rustdesk.exe /F 2>&1 | Out-Null
Start-Sleep 3
$st = (sc.exe query RustDesk | Select-String 'STATE')
if ($st -notmatch 'RUNNING') { sc.exe start RustDesk 2>&1 | Out-Null; Start-Sleep 6 }
$out += "SVC=$((sc.exe query RustDesk | Select-String 'STATE'))"
& 'C:\Program Files\RustDesk\rustdesk.exe' --option approve-mode password 2>&1 | Out-Null
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-Null
Start-Sleep 2
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 8
$id = & 'C:\Program Files\RustDesk\rustdesk.exe' --get-id 2>&1 | Out-String
$out += "ID=$id"
$out | Set-Content 'C:\Users\slzs\.openclaw\xx_result.txt' -Encoding Ascii
Write-Output 'XXS_DONE'
Start-Sleep 3
