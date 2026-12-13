import json
import subprocess

BIG_ROLES = ["Owner", "Contributor", "User Access Administrator"]

answer = subprocess.run(
    "az role assignment list --all -o json",
    shell=True, capture_output=True, text=True,
)
assignments = json.loads(answer.stdout)

warnings = 0
for a in assignments:
    role = a["roleDefinitionName"]
    scope = a["scope"]
    who = a.get("principalName") or a["principalId"]
    if role in BIG_ROLES:
        print("WARNING:", who, "holds", role, "on", scope)
        warnings += 1

print(warnings, "warning(s)")