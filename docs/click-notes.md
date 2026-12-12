*click-practice*

Goal: to build a tiny version of the lab by clicking in the Azure Portal, to see what each
setting does before Terraform writes it for you.
                                ( refer screenshots folder "3-8" )

1. Created a resource group:
- A resource group holds related Azure resources—such as virtual machines, databases, networks, and storage accounts.
- PURPOSE: Keeps project resources organized so you can apply permissions (RBAC), policies, tags, and locks together.

2. Created a storage account:
- A storage account is an Azure service resource that gives you a unique endpoint and namespace for storing data over HTTP/HTTPS.
- Naming & uniqueness: Must be 3–24 lowercase letters and numbers and globally unique across all of Azure (e.g. clickpractice234567).

3. Created a private container and upload a file:
- A container (specifically a blob container) sits inside a storage account to group related blobs—such as images, videos, backups, logs, or application files.
- Access & organization: You can set access levels per container and organize files inside it using virtual folder paths.

4. Tested the private container as an anonymous user:
-  Open Notepad, type- "This is fake lab data." and save it on your Desktop as "report.txt"
- In the storage account page, add container and create name it docs, Anonymous access level: Private
-  click and Upload, choose report.txt 
-  Click report.txt and copy its URL, Open a private (incognito) window and paste the URL. 
RESULT: an error page (for example ResourceNotFound), because the container is private.

5. Make the container public: this is the mistake:
- Go back to the docs container and click Change access level.
- Choose Blob (anonymous read access for blobs only). Click OK.
- Reload the same URL in the private window.
RESULT: the text "This is fake lab data." Anyone who is not signed in can now read the file. 

6. Azure Role-Based Access Control (RBAC): 
- Reader, Contributor, and Owner are the three core built-in roles that control what actions a user or app can take.
- scope defines the exact boundary where those permissions apply, and the Activity Log records who did what and when across your subscription.
- in the resource group created rg-click-practice under Access control (IAM) 
OBSERVATION: Role assignments - own account with the role Owner, and "Subscription (Inherited)" in the scope column
- JSON views: Reader allows only reading (*/read ). Contributor allows everything except giving roles to others. Owner allows everything, including giving roles.

7. Read the Activity log:
- In the same resource group click Activity log.
-  rows such as "operation names" with it's status next to them.

8. Delete everything:
- Go to Resource groups and open rg-click-practice.
- Click Delete resource group, type its name and click Delete.

