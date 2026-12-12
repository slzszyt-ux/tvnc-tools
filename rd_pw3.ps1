$st = (sc.exe query RustDesk | Select-String 'STATE')
Write-Output "SVC=$st"
if ($st -notmatch 'RUNNING') { Write-Output 'Starting service...'; (sc.exe start RustDesk 2>&1 | Out-String) | Write-Output; Start-Sleep 6 }
Write-Output '=== set password (service alive) ==='
& 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-String | Write-Output
Start-Sleep 3
Write-Output '=== sysprofile password ==='
$sysp = 'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk.toml'
if (Test-Path $sysp) { Get-Content $sysp | Select-String -Pattern '^password' | ForEach-Object { $l = $_.Line; if ($l.Length -gt 25) { Write-Output ($l.Substring(0,25) + '...(hash set)') } else { Write-Output $l } } } else { Write-Output 'NO_SYS_CFG' }
Write-Output '=== appdata password ==='
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk.toml' | Select-String -Pattern '^password' | ForEach-Object { $l = $_.Line; Write-Output ($l.Substring(0,20) + '...') }
if (-not (Get-Process -Name rustdesk -ErrorAction SilentlyContinue)) { Start-Process 'C:\Program Files\RustDesk\rustdesk.exe' }
Write-Output 'PW3_DONE'
Start-Sleep 3
