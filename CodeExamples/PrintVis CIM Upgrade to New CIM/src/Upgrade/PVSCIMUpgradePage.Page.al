page 80666 "PVS CIM Upgrade Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'PrintVis CIM Upgrade';

    layout
    {
        area(Content)
        {
            part(StatusPart; "PVS Upg Table Status List")
            {
                ApplicationArea = All;
                Caption = 'Status per table';
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CopyFromCimAction)
            {
                ApplicationArea = All;
                Caption = 'Copy from PrintVis CIM';
                ToolTip = 'Copy the data of PrintVis CIM into the upgrade app. Run this while the old PrintVis CIM is still installed.';

                trigger OnAction()
                var
                    Upgrade: Codeunit "PVS CIM Upgrade";
                begin
                    Upgrade.CopyFromPrintVisCim("PVS Upg CIM Source"::"PrintVis CIM");
                    CurrPage.StatusPart.Page.Update(false);
                end;
            }
            action(CopyFromCimPTEAction)
            {
                ApplicationArea = All;
                Caption = 'Copy from PrintVis CIM PTE';
                ToolTip = 'Copy the data of PrintVis CIM PTE into the upgrade app. Run this while the old PrintVis CIM PTE is still installed.';

                trigger OnAction()
                var
                    Upgrade: Codeunit "PVS CIM Upgrade";
                begin
                    Upgrade.CopyFromPrintVisCim("PVS Upg CIM Source"::"PrintVis CIM PTE");
                    CurrPage.StatusPart.Page.Update(false);
                end;
            }
            action(MoveToCimAction)
            {
                ApplicationArea = All;
                Caption = 'Move to PrintVis CIM and integration apps';
                ToolTip = 'Move the five staged DCM and Esko tables into PrintVis CIM and the integration apps. Other staged CIM data is not moved yet.';

                trigger OnAction()
                var
                    Upgrade: Codeunit "PVS CIM Upgrade";
                begin
                    Upgrade.MoveToPrintVisCimAndIntegrations();
                    CurrPage.StatusPart.Page.Update(false);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CopyFromCimAction_Promoted; CopyFromCimAction)
                {
                }
                actionref(CopyFromCimPTEAction_Promoted; CopyFromCimPTEAction)
                {
                }
                actionref(MoveToCimAction_Promoted; MoveToCimAction)
                {
                }
            }
        }
    }
}
