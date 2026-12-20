# AccessDenied: incident report

## 1. Summary

I built a small Azure lab with nine planted security mistakes (public storage, over-privileged roles, open ports, a storage key in code, and debug mode on). I found them with the Portal, three KQL detections and a Python role audit script, then fixed all nine with least privilege and proved each fix with before and after evidence. One part did not work as planned: the Activity log never reached Log Analytics, and the alert I built did not fire. Both are described honestly below.

## 2. Timeline

All dates are 2026. Times are my local time (India Standard Time).

- **13 Dec:** built the storage account, public container and logging with Terraform. Opened the public file link from a private window. Detection D1 recorded the anonymous reads at about [fill in from my D1 screenshot] (my own IP).
- **13 Dec:** created the `id-reporting` identity with Owner on the resource group and Contributor on the subscription. The CLI recorded both role assignments at about 19:56.
- **14 Dec:** built the VM and the web app. Showed the debug page at `/crash` and requested the VM's identity token (first 60 characters only).
- **16 to 17 Dec:** built an Azure Monitor log search alert for anonymous blob reads. No fired alert appeared.
- **18 to 19 Dec:** applied the Terraform fixes, replaced the app, renewed the storage key, and took the proof screenshots. Checkov failed checks went from 17 to 13.

## 3. Evidence

- **Screenshots** (in the `screenshots` folder): public file readable (`10`), detection D1 (`11`), role list and audit before (`12`, `13`), open firewall rules (`15`), token start (`16`), app and crash page (`17`, `18`), audit with the VM (`20`), Checkov before and after (`21`, `30`), the fix applied (`22`), and the proofs (`23` to `29`).
- **Portal findings with no code:** `docs/portal-findings.md` (screenshots `pf01` to `pf11`).
- **Detections:** `detections/d1.kql`, `d2.kql`, `d3.kql`.
- **Scans:** `scans/scans-before.txt` and `scans/scans-after.txt`.

## 4. Impact

- Anyone on the internet could read the `docs` container's file without signing in.
- The firewall allowed SSH (port 22) and the app (port 8000) from any address.
- The app's debug page showed code paths, folder names and the failing line to any visitor.
- The storage key was written inside the app code.
- Anyone who got onto the VM could ask for its identity token. That token carried Contributor on the whole subscription, so it could change anything in the subscription.
- The `id-reporting` identity held Owner on the resource group and Contributor on the subscription, although it only needed to read.

## 5. Root cause

Nine settings, each far wider than needed:

| # | Setting |
|---|---|
| 1 | Storage account allowed public containers |
| 2 | `docs` container allowed anonymous blob reads |
| 3 | `id-reporting` was Owner on the resource group |
| 4 | `id-reporting` was Contributor on the subscription |
| 5 | SSH open to the whole internet |
| 6 | App port 8000 open to the whole internet |
| 7 | The VM's identity was Contributor on the subscription |
| 8 | Storage key written in the app code |
| 9 | Debug mode on |

## 6. Fix and proof

- **1 and 2:** public access off and the container private. Proof: the same link now returns an error.
- **3 and 4:** the owner role became Reader, and the subscription Contributor role was removed. Proof: the role list.
- **5 and 6:** both rules now allow only my own address. Proof: the firewall rule list.
- **7:** the VM identity now has only Storage Blob Data Reader on the one storage account.
- **8:** the app uses the VM's managed identity, with no key, and I renewed the old key.
- **9:** debug mode is off. Proof: `/crash` shows a plain error.
- **Numbers:** Checkov failed checks 17 before, 13 after; role audit warnings 5 before (my two Owner roles, the two `id-reporting` roles and the VM) and 2 after (only my own two Owner roles).
- The 13 remaining Checkov findings are not the nine mistakes. They are hardening options I did not configure, and a few that are by design for this lab.

## 7. What my detections missed

- The Activity log never reached Log Analytics, so detections D2 (role assignments) and D3 (firewall changes) did not run there. I used the Azure CLI to show the events existed. I did not find the cause.
- I built one alert (anonymous blob read) as an Azure Monitor log search alert. Microsoft Sentinel was not available in my region. The query returned rows, but no alert appeared, and I did not determine why.
- Mistakes 8 and 9 (key in code, debug mode) have no detection.
- I have no detection for the VM token being requested.
- The audit script does not check custom roles, group membership or how wide a scope is.
