$out = @()
$st = (sc.exe query RustDesk | Select-String 'STATE')
$out += "SVC=$st"
if ($st -notmatch 'RUNNING') { sc.exe start RustDesk 2>&1 | Out-Null; Start-Sleep 6; $st = (sc.exe query RustDesk | Select-String 'STATE'); $out += "SVC_AFTER=$st" }
$r = & 'C:\Program Files\RustDesk\rustdesk.exe' --password 'RdTest2026!' 2>&1 | Out-String
$out += "PW_CMD_OUTPUT=$r"
$out += '--- sysprofile cfg (service side) ---'
$sysp = 'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk.toml'
if (Test-Path $sysp) { $out += (Get-Content $sysp | Select-String -Pattern '^password|^enc_id|^key_confirmed|^salt' | ForEach-Object { $_.Line.Substring(0, [Math]::Min(35, $_.Line.Length)) }) } else { $out += 'NO_SYS_CFG' }
$out += '--- appdata cfg (user side) ---'
$out += (Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk.toml' | Select-String -Pattern '^password|^key_confirmed' | ForEach-Object { $_.Line.Substring(0, [Math]::Min(35, $_.Line.Length)) })
$out | Set-Content 'C:\Users\yexiuli\.openclaw\pw_result.txt' -Encoding Ascii
Write-Output 'PW4_DONE'
