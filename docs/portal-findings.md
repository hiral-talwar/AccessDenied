# Portal findings (no code used)

| # | Mistake | Where I found it in the Portal | What I saw | Screenshot |
| --- | --- | --- | --- | --- |
| 1 | Blob anonymous access allowed | Storage account, Configuration | Enabled | PF-01 |
| 2 | docs container public | Storage account, Containers | Blob access level | PF-02 |
| 3 | Owner on the resource group | Resource group, Access control (IAM) | id-reporting is Owner | PF-03 |
| 4 | Contributor on the subscription | Subscription, Access control (IAM) | id-reporting is Contributor | PF-04 |
| 5 | SSH open to all | NSG, Inbound security rules | port 22 source Any | PF-05 |
| 6 | App port open to all | NSG, Inbound security rules | port 8000 source Any | PF-05 |
| 7 | VM identity is Contributor | Subscription, Access control (IAM) | VM is Contributor | PF-04 |
| 8 | Key in the code | Not in the Portal. Found in app.py | key text in the file | none |
| 9 | Debug mode on | Not in the Portal. Found at /crash | code on the error page | none |

After the fix: PF-09, PF-10, PF-11 show the settings corrected

**Defender for Cloud:** The free tier showed 0 critical, high, medium and low items and the risk level "Not evaluated", soon after the lab was built. It listed "All network ports should be restricted on network security groups associated to your virtual machine" for vm-accessdenied, which matches mistakes 5 and 6. It [did / did not] show the public blob container (1, 2) or the role mistakes (3, 4, 7). It cannot show mistakes 8 and 9, because they are inside the app. No paid plan was turned on.

**Activity log:** The two role assignments for id-reporting (Owner on the resource group, Contributor on the subscription) were created by my own account, through Terraform run from my laptop, on 13 Dec 2026 at about 19:56 local time (14:26 UTC). Both Microsoft.Authorization/roleAssignments/write events show Succeeded. The VM's Contributor role was created by my account during the Part 4 apply on 14 Dec 2026 at 14:52:09 local time.