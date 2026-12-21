# nShift Integration

This extension connects PrintVis shipments to nShift Ship and nShift Delivery. Each service has its own setup page.

## What this extension includes

- **nShift Ship** integration: OAuth 2.0 client credentials, sends the sender address, weight in grams.
- **nShift Delivery** integration: API key, sends the sender Quick ID, weight in kilograms. Includes a partner import.
- Permission set **"SINS All"**: gives access to both services.
- Extensions of PrintVis shipping setup, sender address, location, job shipment and combined shipment.

## How it works

1. The user creates a job shipment or a combined shipment.
2. The extension sends the shipment to nShift and stores the labels.
3. The user can fetch rates, fetch labels and cancel the shipment.
4. The status action opens the tracking page. It does not update the status in PrintVis.

The extension converts imperial weight and dimensions to metric. Pickup points are not supported.

## How to configure

Step 1 Install the extension and assign the **"SINS All"** permission set.

Step 2 For nShift Ship: in **Shipping Apps**, select **nShift Ship (Open Source)** and choose **Setup**. Enter **Server Url**, **Authentication Server Url**, **Actor ID**, **Client ID** and **Client Secret**. Choose **Test Connection**, then select **Enabled**.

Step 3 For nShift Delivery: in **Shipping Apps**, select **nShift Delivery (Open Source)** and choose **Setup**. Enter the API key as `<ID>-<Secret>`. Enter **Tracking Url**, **User ID** and **Language Code**. Select **Enabled**. Choose **Import nShift Partner** to create a shipping agent, services and package types.

Step 4 For nShift Delivery: enter the sender **Quick ID** in PrintVis shipping setup, on a sender address (field **SINS Quick ID**) or on a location.

Step 5 On each shipping agent, select **nShift Ship** or **nShift Delivery**. On each shipping agent service, enter the external service ID.

Step 6 Set up a pallet type with an external pallet code for each package type.

Disable the integration before you change its connection settings.

## Prerequisites to run the functionality

- PrintVis dependency available (minimum version 29.0.0.0).
- Business Central application compatible with version 29.0.0.0.
- An nShift Ship or nShift Delivery account. For nShift Delivery, Track and Trace must be active.

## What you will need to do for this extension to work

- Install the .app extension in your environment.
- Ensure the PrintVis app is installed and meets the dependency version.
- Configure the services and the shipping data as described above.
- Cancel an nShift shipment before you create it again.
