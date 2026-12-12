Write-Output '=== security/AV processes ==='
Get-Process -ErrorAction SilentlyContinue | Where-Object { $_.Name -match '360|huorong|hips|sysdiag|usysdiag|QQPC|ksafe|kav|avp|msseces|MsMpEng|security|safemon|rising|ZoneAlarm|Comodo|BitDefender|Norton|Symantec|Sophos|Forti|trend|tmbms|pccnt|eset|ekrn|Emisoft' } | ForEach-Object { Write-Output ($_.Name + " PID=" + $_.Id) }
Write-Output '=== total processes sample ==='
Get-Process -ErrorAction SilentlyContinue | Sort-Object Name | Select-Object -First 60 | ForEach-Object { Write-Output $_.Name }
Write-Output 'AV_DONE'
