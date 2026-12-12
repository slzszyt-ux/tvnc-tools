$out = @()
Write-Output '=== Win32_DesktopMonitor ==='
Get-CimInstance Win32_DesktopMonitor -ErrorAction SilentlyContinue | ForEach-Object { $out += ("Monitor: " + $_.Name + " | " + $_.MonitorType + " | Status=" + $_.Status) }
Write-Output '=== WmiMonitorID ==='
Get-CimInstance -Namespace root\wmi WmiMonitorID -ErrorAction SilentlyContinue | ForEach-Object { $n = ($_.UserFriendlyName | Where-Object { $_ -ne 0 } | ForEach-Object { [char]$_ }) -join ''; $out += ("WMI Monitor: [" + $n + "] Active=" + $_.Active) }
Write-Output '=== Displays via RustDesk log (latest) ==='
$logf = Get-ChildItem 'C:\Users\yexiuli\AppData\Roaming\RustDesk\log\*.log' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
($logf.FullName | ForEach-Object { Select-String -Path $_ -Pattern '#displays' -ErrorAction SilentlyContinue }) | Select-Object -Last 3 | ForEach-Object { Write-Output $_.Line }
$out | Set-Content 'C:\Users\yexiuli\.openclaw\display_result.txt' -Encoding Ascii
Write-Output 'DISPLAY_CHECK_DONE'
