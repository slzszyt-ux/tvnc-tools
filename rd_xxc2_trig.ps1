Start-Process -Verb RunAs -FilePath 'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe' -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','C:\Users\slzs\.openclaw\rd_xxc2.ps1'
Write-Output 'XXC2_TRIG'
