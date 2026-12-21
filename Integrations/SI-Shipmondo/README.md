# Shipmondo Integration

This extension connects PrintVis job shipments to Shipmondo. It requests quotes, creates and cancels shipments, fetches labels, finds pickup points and sends print jobs.

## What this extension includes

- Shipmondo setup page and assisted setup: server URL, username, password and label format.
- **Print Clients**: printers imported from Shipmondo.
- Fields on shipping agent services for required services and pickup points.
- Permission sets **"SISM - Admin"** (setup and print clients) and **"SISM - User"** (use the integration). The admin set includes the user set.
- Extensions of the job shipment and the shipment card.

## How it works

1. The user enters the sender, recipient and package lines on the job shipment.
2. The user can request a quote to get a rate.
3. The user chooses **Create Shipment**. The extension sends the shipment to Shipmondo and stores the labels.
4. The user can fetch labels, cancel the shipment and send a print job (**Shipment**, **Waybill** or **Proforma**).

Combined shipments and **Fetch Shipment Status** are not supported.

## How to configure

Step 1 Install the extension and assign the permission sets.

Step 2 In **Shipping Apps**, select **Shipmondo (Open Source)**, choose **Setup** and then **Assisted Setup**. Enter the server URL, username and password. Select the label format. Choose **Finish**.

Step 3 On each shipping agent, select **PrintVis Shipmondo** in **Shipping Integration**. Enter the carrier code in **External ID**. If you use your own carrier agreement, enter its customer number in **Carrier Account ID**.

Step 4 On each shipping agent service, enter the product code in **External Service Id**. Enter **Required Services** and select **Required Service Point** if the product needs them.

Step 5 Set up pallet types with external pallet codes.

Step 6 Optional: open **Print Clients** from **Shipmondo Setup** and choose **Get Printers**. This replaces all existing print clients.

Disable the integration before you change its connection settings.

## Prerequisites to run the functionality

- PrintVis dependency available (minimum version 29.0.0.0).
- Business Central application compatible with version 29.0.0.0.
- A Shipmondo account.

## What you will need to do for this extension to work

- Install the .app extension in your environment.
- Ensure the PrintVis app is installed and meets the dependency version.
- Add at least one package line with package type, count and weight to each shipment.
- For a service that needs a pickup point, select a pickup point on the shipment.
