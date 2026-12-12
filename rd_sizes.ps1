$ip = '119.254.92.49'
foreach ($size in 16,64,256,512,1024) {
  try {
    $u = New-Object Net.Sockets.UdpClient
    $u.Connect($ip, 21116)
    $data = New-Object byte[] $size
    $r = New-Object Random
    $r.NextBytes($data)
    $null = $u.Send($data, $size)
    $u.Close()
    Write-Output ("SENT size=$size")
  } catch { Write-Output ("FAIL size=$size : " + $_.Exception.Message) }
  Start-Sleep 1
}
Write-Output 'SIZES_DONE'
