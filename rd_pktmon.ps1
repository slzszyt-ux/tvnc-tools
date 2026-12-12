$f = 'C:\Users\yexiuli\.openclaw\rdcap.etl'
pktmon stop 2>$null | Out-Null
pktmon filter remove -a 2>$null | Out-Null
pktmon filter add -p 21116 2>&1 | Out-Null
Write-Output '=== starting capture 12s ==='
pktmon start --capture --filter -f $f 2>&1 | Out-String | Write-Output
Start-Sleep 12
pktmon stop 2>&1 | Out-String | Write-Output
pktmon format $f -o C:\Users\yexiuli\.openclaw\rdcap.txt 2>&1 | Out-String | Write-Output
Write-Output '=== 21116 packets ==='
Select-String -Path 'C:\Users\yexiuli\.openclaw\rdcap.txt' -Pattern '21116' -ErrorAction SilentlyContinue | Select-Object -First 40 | ForEach-Object { Write-Output $_.Line.Trim() }
Write-Output 'PKTMON_DONE'
Start-Sleep 3
