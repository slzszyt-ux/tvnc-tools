$logdir = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\log'
if (Test-Path $logdir) {
  Get-ChildItem $logdir | ForEach-Object {
    Write-Output ("== " + $_.Name + " (mtime " + $_.LastWriteTime + ")")
    Get-Content $_.FullName -Tail 20 -ErrorAction SilentlyContinue
  }
} else { Write-Output 'NO_LOG_DIR' }
Write-Output 'LOGS_DONE'
