$f = 'C:\Users\yexiuli\AppData\Roaming\RustDesk\log\rustdesk_rCURRENT.log'
$r = Select-String -Path $f -Pattern 'privacy|virtual|Privacy|Virtual' -ErrorAction SilentlyContinue
($r | Select-Object -Last 30 | ForEach-Object { $_.Line }) | Set-Content 'C:\Users\yexiuli\.openclaw\privacy_result.txt' -Encoding Ascii
