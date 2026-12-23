# BoldSign

_Send PrintVis documents for electronic signature_

The PrintVis BoldSign Integration app connects PrintVis to BoldSign, an eSignature platform. Use it to send quotes, order confirmations, artwork approvals, and other PrintVis case reports to customers for signature directly from the case. PrintVis keeps track of every document sent for signature, updates its status automatically, stores signed or declined copies in the case folders, and can update the case when a document is sent, signed, declined, or expired. BoldSign replaces the Docubee integration and works in the same way.

## Usage

Salespeople and coordinators use BoldSign from the PrintVis case to send a document for signature and to follow up on documents that have already been sent. The customer receives an email from BoldSign, signs the document online, and PrintVis picks up the result.

### Access the page

- Open a case on the **PrintVis Case Card** and choose **Send for Signature** in the action bar to send a document. Choose the arrow next to **Send for Signature** and then **BoldSign Documents** to see the documents sent for the case. **Artwork Approval** is available in the **Documents** group.
- On the **PrintVis Case Management** page, select the case and choose **Actions** > **BoldSign Documents**. The **BoldSign Documents** FactBox shows how many documents the case has in each status.
- The BoldSign actions on the case card are only shown when BoldSign is enabled on the **BoldSign Setup** page. Users need the **PVS BS User** permission set, and at least one report must be set up for BoldSign signature. See the Setup section.

### Use the page

#### Send a document for signature

1. Open a case on the **PrintVis Case Card** and choose **Send for Signature**.

   ![PrintVis Case Card with the Send for Signature action](media/case-card-send-for-signature.png)

2. On the **Select Report to Send** page, select the report you want to send and choose **OK**. The list only shows reports that are set up with **Use for BoldSign Signature**.

   ![Select Report to Send page](media/select-report-to-send.png)

3. Select the report layout to use and choose **OK**. The list shows the layouts that exist for the selected report, for example the layouts of the PrintVis Quote Report. You must select a layout to continue.
4. On the **Send for Signature** page, check the **Name** and **Email** of the person who must sign the document. If a contact has been selected on the case, the name and email are filled in automatically. You can change them before sending. Both fields are required, and the email address must be valid.
5. Under **Signature Position**, change **Signature Pos. X** and **Signature Pos. Y** if the signature field should be placed somewhere else on the document. The default position comes from the report setup.
6. Choose **Add additional PDF** to add one or more PDF files to the document, or choose **Show Preview** to see the document before it is sent. In the preview, the signature field is marked with a red box at the position entered in **Signature Pos. X** and **Signature Pos. Y**.

   ![Send for Signature page with signer information and signature position](media/send-for-signature-signer.png)

7. Choose **Next**.
8. On the **Summary** page, check **Signer Name** and **Signer Email**, and enter or edit the **Email Subject** and **Email Body**. The default subject is "\<report\> is awaiting your signature" and the default body is "Please sign the document", unless other text is set on the sent document workflow of the report.

   ![Send for Signature summary with email subject and body](media/send-for-signature-summary.png)

9. Choose **Finish** to send the document. A dialog shows the progress of **Creating Document** and **Sending to BoldSign**. When the document is sent, the page closes and you return to the case card. To change the signer, choose **Back**.

When the document is sent, its status is Awaiting Signature. If the report setup has a folder group with a folder for BoldSign sent documents, a copy of the sent document is saved in the case folder.

#### Follow the document status

If the status job queue entry has been created during setup, PrintVis checks all documents with the status Awaiting Signature every 5 minutes by default. When a document is signed or declined, PrintVis downloads the final document, saves it in the case folder if this is set up, and runs the workflow that is assigned to the report.

1. On the **PrintVis Case Card**, choose the arrow next to **Send for Signature**, and then choose **BoldSign Documents**. The page lists all documents sent for signature on the case and their current **Status**.
2. Select a document and choose **Refresh Status** to check the status in BoldSign immediately. The action is available for documents with the status Awaiting Signature. A message shows whether the status changed.
3. To check all documents at once, choose **Actions** > **Refresh All Statuses**. PrintVis checks BoldSign for the current status of all documents that are awaiting signature, not only the documents on the current case. This can take a moment when many documents are waiting.
4. Choose **Download Document** to download a copy of a signed or declined document. The action is available for documents with the status Signed or Canceled.
5. Choose **Revoke Document** to cancel a signature request that is still awaiting signature. The request is revoked in BoldSign with the message "Revoked from PrintVis.", and the signer can no longer sign it.
6. Choose **Error Details** to see the errors returned for a document when its signed document workflow has failed.
7. Choose **Activity Log** to see all activity for the document, such as sending it to BoldSign, each status check, and revoking it.

#### Print an artwork approval

1. On the **PrintVis Case Card**, choose **Artwork Approval** in the **Documents** group.
2. If more than one artwork approval report is set up, select the report to use.
3. Choose the print or preview option on the report request page.

To send the artwork approval for signature instead, choose **Send for Signature** and select the PrintVis Artwork Approval report.

### Field descriptions

#### Send for Signature

| Field | Description |
| --- | --- |
| **Name** | The name of the person who must sign the document. The default is the first name and surname of the sell-to contact on the case. Required. |
| **Email** | The email address that BoldSign sends the signature request to. The default is the email address of the sell-to contact on the case. Required, and it must be a valid email address. |
| **Signature Pos. X** | The horizontal position of the signature field, measured from the left edge of the page. The default is the BoldSign Signature Pos. X value of the report. |
| **Signature Pos. Y** | The vertical position of the signature field, measured from the top edge of the page. The default is the BoldSign Signature Pos. Y value of the report. |
| **Signer Name** | Shows the signer name on the summary page. Cannot be edited here. Choose Back to change it. |
| **Signer Email** | Shows the signer email on the summary page. Cannot be edited here. Choose Back to change it. |
| **Email Subject** | The subject of the email that the signer receives. You can use these placeholders: %1 = Quote Number, %2 = Order Number, %3 = Contact Name, %4 = Job Name, %5 = Salesperson name, %6 = Coordinator name. |
| **Email Body** | The text of the email that the signer receives. You can use the same placeholders as in Email Subject. |

#### BoldSign Documents

| Field | Description |
| --- | --- |
| **Report Type** | The type of report that was sent for signature, for example the quote or the artwork approval. |
| **Status** | The current status of the document. New and Uploaded: the document is being created. Awaiting Signature: the document is sent and waiting for the signer. Signed: the document is signed. Canceled: the document was declined or revoked. Expired: the signer did not sign before the expiration date. Error: BoldSign returned an error. |
| **Created By User** | The user who sent the document. |
| **Started On** | The date and time the document was sent. |
| **Expires On** | The date and time the signature request expires. The date is calculated from the Document Expiration Date on the BoldSign Setup page. |
| **Allow Decline** | Specifies whether the signer can decline to sign the document. |
| **Allow Delegate** | Specifies whether the signer can delegate the signing to someone else. |
| **Document ID** | The ID of the document in BoldSign. |
| **Sent Document Workflow** | The workflow that runs when the document is sent. The status field next to it shows Awaiting, Completed, or Failed. |
| **Signed Document Workflow** | The workflow that runs when the document is signed, with its status. |
| **Expired Document Workflow** | The workflow that runs when the document expires, with its status. |
| **Declined Document Workflow** | The workflow that runs when the document is declined, with its status. |

## Setup

Before users can send documents, connect PrintVis to your BoldSign account, choose which reports can be sent for signature, and decide what should happen on the case when a document is sent, signed, declined, or expired. Complete the setup after you install the app and before you enable BoldSign for users.

### Before you begin

- Install the **PrintVis BoldSign Integration** app. The app is an open-source app and is installed in the same way as the other PrintVis open-source apps from the PrintVis Open Source repository on GitHub.
- Get a BoldSign account. Note the region the account was created in: US, EU, CA, or AU. If in doubt, sign in to your BoldSign account and check the URL of the page, which shows the region of the account.
- Make sure the BoldSign account has API access. Use a BoldSign sandbox to test the integration, and an API plan for production use.
- Create an API key in BoldSign. See **Create a BoldSign API key** below.
- Assign the permission sets on the **Users** page in Business Central, in the **Permission Sets** section of each user. Add **PVS BS User** to all users who send documents or check their status, and **PVS BS Setup** to the users who set up BoldSign.
- Make sure the status codes, milestones, and rejection reasons that you want to use in workflows exist in PrintVis.
- To store documents in case folders, set up PrintVis folder groups on OneDrive or SharePoint.
- To create a brand from PrintVis, prepare a logo file in PNG, JPEG, or SVG format of max. 512 KB.

### Configure the feature

#### Create a BoldSign API key

1. Sign in to your BoldSign account.
2. In the navigation pane, choose **API** > **API Key**.
3. Choose **Generate API Key** and give the key a name, for example PrintVis.
4. Copy the full key and keep it until you have entered it in PrintVis.

![BoldSign API Key page](media/boldsign-api-key.png)

**Important:** BoldSign shows the full API key only when the key is created. When you leave the page, the key can no longer be seen for security reasons. If you did not copy the key, you must generate a new one.

#### Connect to BoldSign

1. Search for **Service Connections** and open **BoldSign Setup**.
2. Select the region of your BoldSign account: US, EU, CA, or AU. The first time you open the page, you are asked for the region. To change it later, choose **Select Region**. The selected region sets the correct **Service Endpoint** for BoldSign. If in doubt, sign in to your BoldSign account and check the URL of the page to see which region the account was created in.
3. In the **API Key** field, paste the API key that you copied from BoldSign. The key is stored as a secret and is not shown again. **API Key Configured** is turned on when a key is stored.
4. In the **Document Expiration Date** field, enter a date formula for how long signature requests are valid, for example 30D for 30 days. Leave the field blank if signature requests should not expire.
5. Select **Enabled**. The BoldSign actions are now shown on the case card.

![BoldSign Setup page](media/boldsign-setup.png)

**Tip:** If creating or sending a document for signature fails, check the **Service Endpoint** and the **API Key** first. A wrong region or an invalid API key is a common cause.

#### Assign reports for BoldSign signature

1. Search for **PrintVis Report Selection Setup**.
2. Select the **Report Type**, and on the report line select **Use for BoldSign Signature**.
3. Select the workflows to run in **BoldSign Sent Document Workflow**, **BoldSign Signed Document Workflow**, **BoldSign Declined Document Workflow**, and **BoldSign Expired Document Workflow**, if needed.
4. Select **BoldSign Add Decline Button** and **BoldSign Allow Delegate** if the signer may decline or delegate the signing.
5. Define where the signature field is placed. Select **BoldSign Signature On Last Page**, or enter the page number in **BoldSign Signature Page No.** Then enter the position in **BoldSign Signature Pos. X** and **BoldSign Signature Pos. Y**. Enter the size in **BoldSign Signature Width** and **BoldSign Signature Height**, or leave them at 0 to use the default size of 200 x 30.
6. Repeat the steps for each report type that you want to send for signature.
7. For the artwork approval report, search for **PrintVis BoldSign Report Selection Setup** and complete the same fields for the Artwork Approval report type.
8. Test the setup on a case. Choose **Send for Signature**, select the report, and choose **Show Preview** to check the position of the signature field.

![PrintVis Report Selection Setup with BoldSign columns](media/report-selection-setup.png)

#### Create document workflows

A document workflow defines what happens on the case at a step in the signature process. For example, when a quote is signed you can change the case status to ORDER, or when an artwork approval is sent you can complete a proof sent milestone. Create one workflow for each process and assign it to the reports.

1. On the **BoldSign Setup** page, choose **Document Workflows**.
2. Choose **New** and enter a **Code**.
3. To change the case status, select **Update Status** and select the **Next Status Code**.
4. To set a rejection reason on the case when a document is declined or expires, select the **Rejection Reason**.
5. To complete a milestone, select **Update Milestone**, select the **Milestone to Complete**, and enter a **Milestone Comment** if needed.
6. In **Email Subject** and **Email Body**, enter the default email text that is used when a document is sent with this workflow.

#### Set up brands

Brands control the logo, colors, and sender name of the emails and signing pages that signers see. You can create a brand in BoldSign and import it into PrintVis, or create it in PrintVis and add it to BoldSign.

**Create the brand in BoldSign and import it into PrintVis**

1. Sign in to your BoldSign account and choose **Settings** > **Branding**. The **Manage Brands** page shows the existing brands.
2. Choose **Create New Brand** and complete the brand in BoldSign.

   ![BoldSign Settings > Branding, Manage Brands page](media/boldsign-branding.png)

3. In PrintVis, on the **BoldSign Setup** page, choose **Brands**.
4. Choose **Retrieve from BoldSign**. The brands from BoldSign are added to the list, and existing brands are updated.

**Create the brand in PrintVis and add it to BoldSign**

1. On the **BoldSign Setup** page, choose **Brands**.
2. Add a line, and enter the **Code**, **Name**, colors, and **Email Display Name**.
3. Choose **Create in BoldSign** and select the logo file. The logo must be a PNG, JPEG, or SVG file of max. 512 KB. The brand is created in BoldSign, and the **BoldSign Brand ID** is filled in.

**Select the brand to use**

1. On the **BoldSign Brands** page, select **Active** on the brand to use for new signature requests. Only one brand can be active. If no brand is active in PrintVis, BoldSign uses the brand marked as default in BoldSign.

#### Save BoldSign documents in PrintVis folders

1. Search for **PrintVis Folder Groups Setup**, select the folder group, and choose **Folders**.
2. For each folder, select the report type in **BoldSign Sent Documents**, **BoldSign Signed Documents**, or **BoldSign Declined Documents** to save that kind of document in the folder.
3. On the **PrintVis Report Setup** page for each report, make sure the **Folder Group Code** is filled in.

#### Create the status job queue entry

1. On the **BoldSign Setup** page, choose **Create/Check Status Job**.
2. If the job queue entry does not exist, PrintVis creates the **BoldSign Document Check** job. It runs every 5 minutes on all days of the week, with max. 3 attempts and a rerun delay of 30 seconds.
3. On the **Job Queue Entry Card** that opens, change **No. of Minutes between Runs** if the status should be checked more or less often.

### Setup field descriptions

#### BoldSign Setup

| Field | Description |
| --- | --- |
| **Service Endpoint** | The BoldSign API address for the region of your account, including the version path. It is set when you choose Select Region. If in doubt about the region, sign in to BoldSign and check the URL. A wrong endpoint makes creating or sending documents fail. The addresses are: US <https://api.boldsign.com/v1,> EU <https://api-eu.boldsign.com/v1,> CA <https://api-ca.boldsign.com/v1,> AU <https://api-au.boldsign.com/v1.> The default is the US address. |
| **API Key** | The API key generated in BoldSign under API > API Key. It is stored as a secret and is cleared from the page after you enter it. An invalid key makes creating or sending documents fail. Documents cannot be sent without an API key. |
| **API Key Configured** | Shows whether an API key is stored. Cannot be edited. |
| **Enabled** | Turns BoldSign sending and status checks on or off. When cleared, the BoldSign actions are hidden on the case card, and documents cannot be sent. |
| **Document Expiration Date** | A date formula for how long signature requests are valid, for example 1D for 1 day or 30D for 30 days. Leave blank for no expiration. |

#### Report selection

| Field | Description |
| --- | --- |
| **Use for BoldSign Signature** | Makes the report available on the Select Report to Send page. |
| **BoldSign Sent Document Workflow** | The workflow that runs when the document is sent. Its email subject and body are used as the default email text. |
| **BoldSign Signed Document Workflow** | The workflow that runs when the document is signed. |
| **BoldSign Declined Document Workflow** | The workflow that runs when the signer declines the document. |
| **BoldSign Expired Document Workflow** | The workflow that runs when the document expires. |
| **BoldSign Add Decline Button** | Shows a decline button to the signer. Declining cancels the signing process. |
| **BoldSign Allow Delegate** | Shows a delegate button so the signer can pass the signing to someone else. |
| **BoldSign Signature On Last Page** | Places the signature field on the last page of the report. Additional PDF files added when sending are not counted. |
| **BoldSign Signature Page No.** | The page of the signature field. If left at 0, page 1 is used. Ignored when BoldSign Signature On Last Page is selected. |
| **BoldSign Signature Pos. X** | The horizontal position of the signature field, measured from the left edge of the page. The default is 50. |
| **BoldSign Signature Pos. Y** | The vertical position of the signature field, measured from the top edge of the page. The default is 50. |
| **BoldSign Signature Width** | The width of the signature field. If left at 0, the default width of 200 is used. |
| **BoldSign Signature Height** | The height of the signature field. If left at 0, the default height of 30 is used. |

#### Document Workflow Card

| Field | Description |
| --- | --- |
| **Code** | The code of the workflow that you select on the report selection. |
| **Update Status** | Changes the case status when the workflow runs. Clearing the field clears Next Status Code. |
| **Next Status Code** | The status code the case is changed to. Requires Update Status. |
| **Rejection Reason** | The rejection reason set on the case. Used by declined and expired document workflows. |
| **Update Milestone** | Completes a milestone on the case when the workflow runs. |
| **Milestone to Complete** | The milestone that is completed. |
| **Milestone Comment** | The comment added to the milestone when it is completed. If empty, a signed document workflow uses "BoldSign Signed". |
| **Email Subject** | The default subject of the email to the signer, max. 100 characters. You can use these placeholders: %1 = Quote Number, %2 = Order Number, %3 = Contact Name, %4 = Job Name, %5 = Salesperson name, %6 = Coordinator name. |
| **Email Body** | The default text of the email to the signer, max. 250 characters. You can use the same placeholders as in Email Subject. |

#### BoldSign Brands

| Field | Description |
| --- | --- |
| **Code** | A unique code for the brand. Required. |
| **Name** | The name of the brand. Required to create the brand in BoldSign. |
| **BoldSign Brand ID** | The ID of the brand in BoldSign. In BoldSign, the brands are found under Settings > Branding on the Manage Brands page. Filled in when you retrieve the brand from BoldSign or create it in BoldSign. |
| **Active** | Uses this brand for new signature requests. Only one brand can be active, so selecting it clears Active on the other brands. |
| **Background Color** | The background color of the emails sent to signers, for example red or #FF0000. |
| **Button Color** | The button color in the emails sent to signers. |
| **Button Text Color** | The button text color in the emails sent to signers. |
| **Email Display Name** | The sender name of the emails. You can use {SenderName} as a placeholder. |

#### PrintVis Folder Setup

| Field | Description |
| --- | --- |
| **BoldSign Sent Documents** | The report type whose sent documents are saved in this folder. |
| **BoldSign Signed Documents** | The report type whose signed documents are saved in this folder. The file name ends with "signed". |
| **BoldSign Declined Documents** | The report type whose declined documents are saved in this folder. The file name ends with "declined". |

### Related information

- PrintVis Open Source repository (GitHub): <https://github.com/printvis/OpenSource>
- Report Setup: <https://learn.printvis.com/Legacy/System/ReportSetup/>
- Report Selection: <https://learn.printvis.com/Legacy/Reports/ReportSelection/>
- Folder Groups: <https://learn.printvis.com/Legacy/System/FolderGroups/>
- Status Codes: <https://learn.printvis.com/Pages/pvsstatuscode/>
- Milestones setup and usage: <https://learn.printvis.com/Legacy/Planning/MilestoneSetupUsage/>
- Business Central job queues (Microsoft Learn): <https://learn.microsoft.com/en-us/dynamics365/business-central/dev-itpro/developer/devenv-job-queue>
