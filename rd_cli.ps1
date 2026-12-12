$exe = 'C:\Program Files\RustDesk\rustdesk.exe'
Write-Output '=== GET-ID ==='
$id = & $exe --get-id 2>&1
Write-Output "ID=$id"
Write-Output '=== HELP (grep servers/keys) ==='
$h = & $exe --help 2>&1
$h | Select-String -Pattern 'server|key|config|id' 
Write-Output 'CLI_OK'
