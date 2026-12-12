Start-Process -Verb RunAs -FilePath 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\Users\yexiuli\.openclaw\rd_all2.ps1'
Write-Output 'TRIG2_LAUNCHED'
