# MITRE ATT&CK mapping

MITRE ATT&CK describes attacker behaviour with technique IDs. This table maps each detection and planted mistake in my lab to one. I checked the IDs against attack.mitre.org on 19 Dec 2026. Names and IDs change between ATT&CK versions, so check again before relying on them.

| Where in the project | What it is | ATT&CK technique | ID |
| --- | --- | --- | --- |
| Detection D1 | Anonymous read of a storage file | Data from Cloud Storage | T1530 |
| Detection D2 | New role assignment | Account Manipulation: Additional Cloud Roles | T1098.003 |
| Detection D3 | Firewall rule changed | Disable or Modify System Firewall: Cloud Firewall | T1686.001 (older versions: T1562.007) |
| Mistakes 5 and 6 | SSH and app port open to the internet | External Remote Services | T1133 |
| Mistake 7 and the token step | VM identity token from the metadata address | Unsecured Credentials: Cloud Instance Metadata API | T1552.005 |
| Mistake 8 | Storage key written in the app code | Unsecured Credentials: Credentials In Files | T1552.001 |

Notes:
- T1686.001 is the newer ID for cloud firewall changes. It replaced T1562.007 in recent ATT&CK versions.
- D2 and D3 are the intended detections. They did not run in Log Analytics in my lab, because the Activity log never reached the workspace. I used the Azure CLI as evidence that the events happened. See `docs/incident-report.md`.
- Mistake 9 (debug mode) and the over-privileged identity (mistakes 3 and 4) are configuration weaknesses, not a single technique, so I did not force a mapping.
