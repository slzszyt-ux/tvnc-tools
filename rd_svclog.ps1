$out = @()
$svclog = 'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk\log'
if (Test-Path $svclog) {
  $latest = Get-ChildItem $svclog -Filter '*.log' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
  $out += ('== ' + $latest.FullName + ' mtime=' + $latest.LastWriteTime)
  $out += (Get-Content $latest.FullName -Tail 25 -ErrorAction SilentlyContinue)
} else {
  $out += 'NO_LOCALSERVICE_LOG_DIR'
  $out += (Get-ChildItem 'C:\Windows\ServiceProfiles\LocalService\AppData\Roaming\RustDesk' -ErrorAction SilentlyContinue | ForEach-Object { $_.Name })
}
$out | Set-Content 'C:\Users\yexiuli\.openclaw\svclog_result.txt' -Encoding Ascii
Write-Output 'SVCLOG_DONE'
