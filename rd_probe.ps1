param([string]$ip = '127.0.0.1')
foreach ($p in 21115,21116,21117,21118,21119) {
  $c = New-Object Net.Sockets.TcpClient
  $ok = $false
  try { $r = $c.ConnectAsync($ip, $p).Wait(4000); if ($r -and $c.Connected) { $ok = $true } } catch {}
  if ($ok) { Write-Output ("TCP {0}: OPEN" -f $p) } else { Write-Output ("TCP {0}: CLOSED" -f $p) }
  $c.Close()
}
$u = New-Object Net.Sockets.UdpClient
$u.Connect($ip, 21116)
$null = $u.Send([byte[]](1,2,3,4), 4)
$u.Client.ReceiveTimeout = 4000
$ep = New-Object Net.IPEndPoint([Net.IPAddress]::Any, 0)
try { $d = $u.Receive([ref]$ep); Write-Output ("UDP 21116: RESPONSE {0} bytes" -f $d.Length) } catch { Write-Output "UDP 21116: NO-RESPONSE (hbbs drops junk silently - inconclusive)" }
$u.Close()
