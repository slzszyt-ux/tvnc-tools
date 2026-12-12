$sysCfg = 'C:\Windows\System32\config\systemprofile\AppData\Roaming\RustDesk\config'
New-Item -ItemType Directory -Force -Path $sysCfg | Out-Null
$content = "rendezvous_server = 'uwork.trs.cn:21116'`nkey = 'XcVk6WO4y6tE5quZ+ugo9OXn5XTA6GHBtuVXJRbdfcs='`n"
Set-Content -Path "$sysCfg\RustDesk2.toml" -Value $content -Encoding Ascii
Write-Output 'SYS_WRITTEN'
Stop-Service RustDesk -ErrorAction SilentlyContinue
Start-Process taskkill -ArgumentList '/IM','rustdesk.exe','/F' -ErrorAction SilentlyContinue
Start-Sleep 2
Start-Service RustDesk
Start-Sleep 4
Start-Process 'C:\Program Files\RustDesk\rustdesk.exe'
Start-Sleep 6
Write-Output '--- sys verify ---'
Get-Content "$sysCfg\RustDesk2.toml"
Write-Output '--- user verify ---'
Get-Content 'C:\Users\yexiuli\AppData\Roaming\RustDesk\config\RustDesk2.toml'
Write-Output 'V3_DONE'
