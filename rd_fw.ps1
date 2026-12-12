Write-Output '=== firewall rules matching RustDesk ==='
Get-NetFirewallRule -ErrorAction SilentlyContinue | Where-Object { $_.DisplayName -match 'RustDesk' -or $_.Name -match 'RustDesk' } | ForEach-Object {
  $pf = $_ | Get-NetFirewallPortFilter -ErrorAction SilentlyContinue
  $af = $_ | Get-NetFirewallApplicationFilter -ErrorAction SilentlyContinue
  Write-Output ("RULE: {0} | Action={1} | Dir={2} | En={3} | Proto={4} | Port={5} | App={6}" -f $_.DisplayName, $_.Action, $_.Direction, $_.Enabled, $pf.Protocol, ($pf.LocalPort -join ','), $af.Program)
}
Write-Output '=== all outbound block rules count ==='
(Get-NetFirewallRule -Direction Outbound -Action Block -ErrorAction SilentlyContinue | Measure-Object).Count
Write-Output 'FW_DONE'
