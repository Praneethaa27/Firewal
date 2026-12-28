# Task 4 – Setup and Use a Firewall on Windows
**Student:** Praneetha  
**Domain:** Cybersecurity

## Objective
Configure and test basic firewall rules using Windows Defender Firewall and PowerShell.

## Procedure
1. Open `wf.msc` and inspect inbound rules.
2. Open PowerShell as Administrator and run the commands in `commands.ps1` individually.
3. Create an inbound TCP block rule for port 23 (Telnet).
4. Verify the rule and port filter; export the configuration.
5. Test connectivity. A failed localhost test alone does not establish firewall effectiveness. For a controlled comparison, use a temporary TCP listener and a second authorized device on a private network; compare before and after blocking.
6. Remove the temporary rule and verify removal.

## Intended configuration
| Property | Value |
|---|---|
| Rule | Task4-Block-Telnet |
| Direction | Inbound |
| Protocol | TCP |
| Port | 23 |
| Action | Block |
| Profiles | Any |

## Results
Actual execution and screenshots are pending. See `firewall-rules-example.txt` for an illustrative configuration, not measured evidence. Replace it with the exported `firewall-rules.txt` after running the commands. Record the actual connectivity result and cleanup status here. SSH configuration is not applicable to this Windows exercise.

## Evidence
Add the six screenshots listed in `screenshots/README.md`.

## How a firewall works
A firewall evaluates traffic against rules based on direction, protocol, ports, addresses and other conditions. It permits or blocks matching traffic according to policy. Blocking unused services reduces exposure to unauthorized connections.

## Learning outcomes
Basic firewall management, port filtering, connectivity testing, configuration export and safe cleanup.

## Conclusion
The exercise is designed to demonstrate inbound traffic filtering and rule management. Successful completion must be supported by actual test evidence.

Educational use on authorized systems only.
