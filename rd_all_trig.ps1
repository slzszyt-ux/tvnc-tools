Write-Output 'Launching elevated rd_all.ps1 (UAC auto-elevate)...'
Start-Process -Verb RunAs -FilePath 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\Users\yexiuli\.openclaw\rd_all.ps1'
Write-Output 'LAUNCHED'
