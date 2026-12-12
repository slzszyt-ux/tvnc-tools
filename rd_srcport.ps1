function Send-Tagged([int]$src, [byte]$tag) {
  try {
    $u = New-Object Net.Sockets.UdpClient($src)
    $u.Connect('119.254.92.49', 21116)
    $null = $u.Send([byte[]]($tag, $tag, $tag, $tag), 4)
    $u.Close()
    Write-Output ("SENT src=$src tag=$tag")
  } catch { Write-Output ("FAIL src=$src : " + $_.Exception.Message) }
}
Send-Tagged 21116 1
Start-Sleep 1
Send-Tagged 21117 2
Start-Sleep 1
Send-Tagged 21119 3
Start-Sleep 1
Send-Tagged 0 4
Write-Output 'SRCPORT_DONE'
