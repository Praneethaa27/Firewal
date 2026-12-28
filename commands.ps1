# Praneetha | Task 4
# Run each section individually in PowerShell as Administrator.
# 1. List rules
Get-NetFirewallRule | Select-Object DisplayName, Enabled, Direction, Action | Format-Table -AutoSize
# 2. Create rule (ensure this name is not already in use)
New-NetFirewallRule -Name 'Task4-Block-Telnet' -DisplayName 'Task4-Block-Telnet' -Direction Inbound -Protocol TCP -LocalPort 23 -Action Block -Profile Any
# 3. Verify
Get-NetFirewallRule -Name 'Task4-Block-Telnet'
Get-NetFirewallRule -Name 'Task4-Block-Telnet' | Get-NetFirewallPortFilter
# 4. Basic connectivity check (not conclusive alone)
Test-NetConnection -ComputerName localhost -Port 23
# 5. Export to current directory
Get-NetFirewallRule -Name 'Task4-Block-Telnet' | Format-List * | Out-File './firewall-rules.txt'
Get-NetFirewallRule -Name 'Task4-Block-Telnet' | Get-NetFirewallPortFilter | Out-File './firewall-rules.txt' -Append
# 6. Cleanup after capturing evidence
Remove-NetFirewallRule -Name 'Task4-Block-Telnet'
Get-NetFirewallRule -Name 'Task4-Block-Telnet' -ErrorAction SilentlyContinue
