$out = @()
$st = (sc.exe query RustDesk | Select-String 'STATE')
$out += "SVC_BEFORE=$st"
if ($st -notmatch 'RUNNING') { (sc.exe start RustDesk 2>&1 | Out-String) | Write-Output; Start-Sleep 8 }
$out += "SVC_AFTER=$((sc.exe query RustDesk | Select-String 'STATE'))"
Write-Output '=== probe service config locations ==='
foreach ($p in @('C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\config\RustDesk2.toml','C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk2.toml','C:\ProgramData\RustDesk\config\RustDesk2.toml','C:\Program Files\RustDesk\config\RustDesk2.toml')) {
  $ex = Test-Path $p
  $out += "$p : exists=$ex"
  if ($ex) { $out += (Get-Content $p | Select-String -Pattern 'rendezvous|custom|local-ip' | ForEach-Object { '  ' + $_.Line.Trim() }) }
}
$out | Set-Content 'C:\Users\yexiuli\.openclaw\svc_result.txt' -Encoding Ascii
Write-Output 'SVCFIX_DONE'
Start-Sleep 3
