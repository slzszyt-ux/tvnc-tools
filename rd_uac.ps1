$exe = 'C:\Program Files\RustDesk\rustdesk.exe'
$cfg = "rustdesk-host=uwork.trs.cn,key=XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs="
Write-Output 'Triggering UAC elevation now - PLEASE CLICK YES on the leaf machine screen...'
Start-Process -Verb RunAs -FilePath $exe -ArgumentList '--config', $cfg
Start-Sleep 30
Write-Output '--- verify AppData config ---'
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml' -ErrorAction SilentlyContinue
Write-Output 'UAC_DONE'
