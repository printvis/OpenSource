pageextension 80582 "PTE Esko Setup PageExt" extends "PVS CIM Setup"
{
    layout
    {
        addlast(content)
        {
            group("PTE Esko JDF")
            {
                Caption = 'Esko';
                field("PTE Esko JDFIntegrationActive"; Rec."PTE Esko Integration Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field must be enabled if a JDF Connection to ESKO AutomationEgine is required.';
                }
            }
        }
    }

    actions
    {
        addlast(Processing)
        {
            group("PTE Esko")
            {
                Caption = 'Esko';
                ToolTip = 'Esko';
                action("PTE Esko InitialSetup")
                {
                    ApplicationArea = All;
                    Caption = 'Initial Setup';
                    Image = Setup;
                    ToolTip = 'Initial Setup';

                    trigger OnAction()
                    var
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        Rec."PTE Esko Integration Active" := true;
                        Rec.Modify(true);

                        PVSJDFVendorManagement.Esko_Item_CreateItemCategoryAndItemAttributes();
                    end;
                }
            }
        }
    }
}