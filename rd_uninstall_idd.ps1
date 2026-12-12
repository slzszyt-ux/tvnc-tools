$out = @()
Write-Output '=== uninstall usbmmidd driver (oem55.inf) ==='
(pnputil /delete-driver oem55.inf /uninstall /force 2>&1 | Out-String) | Write-Output
Start-Sleep 5
Write-Output '=== restart rustdesk service ==='
(sc.exe stop RustDesk 2>&1 | Out-Null); Start-Sleep 4; (sc.exe start RustDesk 2>&1 | Out-Null); Start-Sleep 6
Write-Output '=== monitors after ==='
$v = Get-CimInstance Win32_DesktopMonitor -ErrorAction SilentlyContinue | ForEach-Object { $_.Name }
$out += ("MonitorCount=" + ($v | Measure-Object).Count)
$out += ($v | ForEach-Object { "Monitor: " + $_ })
$v2 = Get-CimInstance -Namespace root\wmi WmiMonitorID -ErrorAction SilentlyContinue | Measure-Object
$out += ("WMI_MonitorCount=" + $v2.Count)
$out | Set-Content 'C:\Users\yexiuli\.openclaw\uninstall_result.txt' -Encoding Ascii
Write-Output 'UNINSTALL_DONE'
Start-Sleep 3
