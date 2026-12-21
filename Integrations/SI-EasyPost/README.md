# EasyPost Integration

This extension connects PrintVis job shipments to EasyPost. It creates EasyPost orders, fetches rates and buys shipments.

## What this extension includes

- EasyPost setup page: API key, server URL, label type and label size.
- **EasyPost Options List**: predefined carrier packages.
- Customs items for international shipments.
- Permission sets **"SIEP - Admin"** (setup and options) and **"SIEP - User"** (use the integration). The admin set includes the user set.
- Extensions of PrintVis shipping setup, sender address, location and job shipment.

## How it works

1. The user verifies the sender and recipient addresses.
2. The user chooses **Create Shipment**. The extension creates an EasyPost order and shows the rates.
3. The user selects a rate. The extension updates the shipping agent, service and cost.
4. The user chooses **Buy Shipment**. The extension buys the shipment and downloads the labels.
5. **Cancel Shipment** requests a refund for a bought shipment. For an order that is not bought, it updates PrintVis only.

The status action opens the tracking URL. It does not update the status from EasyPost. Combined shipments and pickup points are not supported.

## How to configure

Step 1 Install the extension and assign the permission sets.

Step 2 In **Shipping Apps**, select **EasyPost (Open Source)** and choose **Setup**. Enter the API key, select **Label Type** and **Label Size**, then select **Enabled**.

Step 3 On each shipping agent, select **PrintVis EasyPost** in **Shipping Integration**. Enter the carrier name in **External ID** and the carrier account ID in **Carrier Account ID**.

Step 4 On each shipping agent service, enter the EasyPost service name in **External Service Id**.

Step 5 Choose **Verify Address** on the sender address, location or PrintVis shipping setup. Do this again after you change the address.

Step 6 Optional: add predefined packages in **EasyPost Options List** and assign them to a shipping agent.

Disable the integration before you change its connection settings.

## Prerequisites to run the functionality

- PrintVis dependency available (minimum version 29.0.0.0).
- Business Central application compatible with version 29.0.0.0.
- An EasyPost account with a carrier account for each service.

## What you will need to do for this extension to work

- Install the .app extension in your environment.
- Ensure the PrintVis app is installed and meets the dependency version.
- Add package lines with count, weight and dimensions (or a predefined package) to each shipment.
- For an international shipment, enter the customs data and at least one customs item.
- If the label download fails after the purchase, use **Fetch Labels**. Do not buy the shipment again.
