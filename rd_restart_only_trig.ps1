Start-Process -Verb RunAs -FilePath 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\Users\yexiuli\.openclaw\rd_restart_only.ps1'
Write-Output 'TRIG_LAUNCHED'
