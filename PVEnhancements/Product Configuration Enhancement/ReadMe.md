# Product Configuration Enhancement

This PrintVis extension adds reusable, job-item-level configuration to PrintVis products. A product can define the job items, production details, and colors/materials that should be applied when the product is selected on a job.

## Features

- Adds a **Product Job Items** section to the PrintVis Product Card.
- Stores one or more job-item templates per product, including component type, page counts, dimensions, format or imposition, paper, weight, finishing, colors, tools, media, envelope window, opacity, and calculation units.
- Provides actions to create a template line, copy the selected line, and edit its **Colors / Materials**.
- Adds a **Pages** field to the Product Card and transfers its value to the job when the product is applied.
- Adds **User Fields 1**, **User Fields 2**, and **User Fields 3** actions to the Product Card so you can set the product's user-field values, then transfers those values to the job when the product is applied.
- Applies template lines to matching job items when a product is selected on a job. If a matching job item does not exist, the extension creates a sheet and job item through PrintVis sheet management.
- Copies configured product material lines to the matching job item's color/material entries, updating matching entries rather than duplicating them.

## How it works

1. Configure the product's general values on the Product Card, including **Pages** and any supported header values such as format and colors.
2. Use the Product Card's **User Fields 1**, **User Fields 2**, and **User Fields 3** actions to set the corresponding user-field values for the product. These actions are available when the matching user-field options are enabled in PrintVis General Setup.
3. In **Product Job Items**, add a template line for each job item the product needs. New lines are initialized from the product's existing values where available.
4. Use **Colors / Materials** on a template line to configure its inks or consumables. Material lines are associated with that product and job item.
5. Select the product on a PrintVis job. The extension transfers the product header values and user fields, then applies each template line to the primary job item with the same job item number. A missing job item is created automatically.

For dimensions, the template's **Imposition Code** takes precedence over **Format Code**, which takes precedence over directly entered length and width. Calculation units are applied before sheet-level finishing, paper, and weight values so that PrintVis can resolve the applicable configuration.

## Important behavior

- Template lines are matched to primary job item records by **Job Item No.** Existing job items without a matching template line are left unchanged.
- Blank or zero template values are generally treated as unspecified rather than as instructions to clear existing values.
- A configured calculation unit resolves its cost-center configuration automatically when there is one match. If multiple configurations match, the user can choose one on the template line.
- The product's **User Fields 1–3** actions are shown according to the corresponding **Enable User Fields Job 1–3** settings in PrintVis General Setup. Values entered through these actions are copied to the job when the product is applied.
- Reapplying a product updates matching material entries by item number; it does not remove existing material entries that are absent from the product template.

## Prerequisites and build notes

- Microsoft Dynamics 365 Business Central 24.0 or later, with PrintVis 24.0 or later installed.
- The source depends on PrintVis tables, pages, codeunits, and events, including the product management event `OnAfterValidateProductPVSJob`.
- The `app.json` manifest sets the initial application and PrintVis dependency baseline to 24.0.0.0, uses AL runtime 13.0, and reserves object IDs 75000–75010. Confirm these baselines against the target PrintVis environment before building or publishing.

## Source layout

- `src/ProductSetup/` — product job-item template table and pages, plus the product-to-job synchronization codeunit.
- `src/Extensions/` — Product Card and Product/Product Materials extensions.
- `Translations/` — generated English translation file.

## Verification scenario

1. Create a test product and set its **Pages** value.
2. Add two **Product Job Items** template lines with distinct job item numbers and configure a few values, such as format, paper, finishing, and colors.
3. Add a material line to one template item using **Colors / Materials**.
4. Apply the product to a test job that does not yet have those job item numbers.
5. Confirm the job receives the product's page count, that the configured job items and material/color entries are created with the expected values, and that unrelated existing job items remain unchanged.
6. Apply the product again and confirm that matching material entries are updated rather than duplicated.
