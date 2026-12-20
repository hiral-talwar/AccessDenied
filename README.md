# AccessDenied
 
**Allowed by mistake. Denied by design.** Azure Cloud & IAM Assessment Lab
 
![Architecture](docs/architecture.png)


> Lab only: planted mistakes, my own subscription, fake data. The Terraform on `main` is the fixed version; the mistakes are in earlier commits.
 
## What this is
 
A small Azure lab built with Terraform with nine deliberate security mistakes. I found them, fixed them with least privilege, and proved each fix. The question behind it: **who has access to what, and should they?**
 
**Why:** a powerful role at a wide scope held by something that only needed to read is easy to miss, and a fix without proof is only a claim.
 
## What I built
 
Terraform lab with public storage, a VM with a tiny web app, open firewall rules, risky roles, logging, 3 KQL detections and a Python audit script.
 
## The nine mistakes
 
1. Storage account allows public containers
2. `docs` container readable by anyone
3. `id-reporting` is Owner on the resource group
4. `id-reporting` is Contributor on the subscription
5. SSH (22) open to the whole internet
6. App port (8000) open to the whole internet
7. VM identity is Contributor on the subscription
8. Storage key written in the app code
9. Debug mode on
 
## How I found them
 
- **D1** (KQL): anonymous reads of a storage file
- **D2** (KQL): new role assignments
- **D3** (KQL): firewall rule changes
- **Python audit script:** flags Owner, Contributor and User Access Administrator roles
- **Checkov:** scans the Terraform before anything is built
 
Portal findings (no code): [docs/portal-findings.md](docs/portal-findings.md)
 
![Container set to public in the Portal](screenshots/pf02-container-public.png)
![Firewall rules open to Any](screenshots/pf05-nsg-open-ports.png)
 
## How I fixed them
 
Public access off and container private (1, 2), Owner became Reader and subscription Contributor removed (3, 4), firewall limited to my IP (5, 6), VM identity cut to Storage Blob Data Reader on one account (7), managed identity instead of a key and key rotated (8), debug off (9).
 
**Proof:** each fix runs the same check that failed before, and now it is denied.
 
![The public file before the fix](screenshots/12-public-file.png)
![The same link after the fix](screenshots/32-proof-file-denied.png)
 
## Before and after
 
| Measure | Before | After |
| --- | --- | --- |
| Checkov failed checks | 17 | 13 |
| Role audit warnings | 5 | 2 (only my own two Owner roles) |
| Public file readable without login | yes | no |
| SSH and app port | open to the whole internet | one IP address |
| Storage key in the code | yes | no |
| Debug page shows code | yes | no |
 
The 13 remaining Checkov findings are hardening options I did not configure, not the nine mistakes.
 
## Incident report
 
[docs/incident-report.md](docs/incident-report.md) · MITRE ATT&CK mapping: [docs/mitre-mapping.md](docs/mitre-mapping.md)
 
## What my detections missed
 
- The Activity log never reached Log Analytics, so D2 and D3 are queries plus Azure CLI evidence. I did not find the cause,(possible cause student account limitations).
- My one alert (an Azure Monitor rule, because Sentinel was not available in my region due to student account region limitation), returned rows but never fired.
- Mistakes 8 and 9 have no detection, and I have none for the VM token being requested.
- The audit script ignores custom roles, groups and scope width.
 
## What I would do next
 
Time-limited admin access (PIM), Conditional Access, working alerts, and sending logs to a SIEM such as Microsoft Sentinel in a supported region.
 
## What I learned
 
Small settings chain into a takeover, and a fix is only real once the same check fails for an attacker. When something did not work, I wrote down that it did not, instead of claiming it did.
 