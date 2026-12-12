$out = @()
Write-Output '=== Amyuni/RustDesk/Virtual drivers ==='
Get-CimInstance Win32_PnPSignedDriver -ErrorAction SilentlyContinue | Where-Object { $_.DriverProviderName -match 'Amyuni|RustDesk' -or $_.DeviceName -match 'Amyuni|RustDesk|Virtual Display' } | ForEach-Object { $out += ("DEV: " + $_.DeviceName + " | Ver=" + $_.DriverVersion + " | INF=" + $_.DriverInfName + " | Provider=" + $_.DriverProviderName) }
Write-Output '=== pnputil enum (filtered) ==='
(pnputil /enum-drivers | Out-String) -split "`r`n`r`n" | Where-Object { $_ -match 'amyuni|rustdesk' } | ForEach-Object { $out += ($_ -replace "`r`n", ' | ') }
$out | Set-Content 'C:\Users\yexiuli\.openclaw\drv_result.txt' -Encoding Ascii
Write-Output 'DRV_ENUM_DONE'
