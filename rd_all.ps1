$cfg = "[options]`ncustom-rendezvous-server = 'uwork.trs.cn:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`n"
$paths = @(
  'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config',
  'C:\Program Files\RustDesk\config',
  'C:\ProgramData\RustDesk\config'
)
foreach ($d in $paths) {
  New-Item -ItemType Directory -Force -Path $d -ErrorAction SilentlyContinue | Out-Null
  Set-Content -Path "$d\RustDesk2.toml" -Value $cfg -Encoding Ascii -ErrorAction SilentlyContinue
  Write-Output ("WROTE " + $d)
}
sc.exe stop RustDesk | Out-Null
Start-Sleep 3
sc.exe start RustDesk | Out-Null
Start-Sleep 6
Write-Output '--- service state ---'
(sc.exe query RustDesk | Select-String 'STATE')
Write-Output 'CONFIG_ALL_DONE'
Start-Sleep 3
