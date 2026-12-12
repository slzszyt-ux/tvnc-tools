$p = Get-Process -Name RustDesk -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $p) { Write-Output 'NO_RUSTDESK_PROCESS'; exit 0 }
Write-Output "PID=$($p.Id)"
try {
  $conns = Get-NetTCPConnection -ErrorAction SilentlyContinue | Where-Object { $_.OwningProcess -eq $p.Id -and $_.State -eq 'Established' }
  $conns | ForEach-Object { Write-Output ("TCP {0}:{1} -> {2}:{3}" -f $_.LocalAddress,$_.LocalPort,$_.RemoteAddress,$_.RemotePort) }
} catch {}
Write-Output '--- systemprofile config ---'
$syscfg = 'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config\RustDesk2.toml'
Write-Output ("exists=" + (Test-Path $syscfg))
Get-Content $syscfg -ErrorAction SilentlyContinue
Write-Output 'PROBE_DONE'
