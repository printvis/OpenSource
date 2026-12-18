pageextension 80581 "PTE Esko Product Group" extends "PVS Product Group"
{
    layout
    {
        addlast(Integration)
        {
            group("PTE Esko Integration")
            {
                Caption = 'Esko JDF Integration';
                Visible = EskoLabelIntegrationActive;
                field("PTE Esko LabelPrePressWorkflow"; Rec."Esko Label PrePress Workflow")
                {
                    ApplicationArea = All;
                    Enabled = EskoLabelIntegrationActive;
                    ToolTip = 'Specifies the value of the Esko PrePress Workflow field';
                }
                field("PTE Esko LabelProdWorkflow"; Rec."Esko Label Production Workflow")
                {
                    ApplicationArea = All;
                    Enabled = EskoLabelIntegrationActive;
                    ToolTip = 'Specifies the value of the Esko Production Workflow field';
                }
                field("PTE Esko ProductType"; Rec."PTE Esko ProductType")
                {
                    ApplicationArea = All;
                    Enabled = EskoLabelIntegrationActive;
                    ToolTip = 'Specifies which type of Product it relates to in the Esko system';
                }
            }
        }
    }

    var
        EskoLabelIntegrationActive: Boolean;

    trigger OnAfterGetRecord()
    begin
        EskoLabelIntegrationActive := "PTEEskoIsJDFIntegrationActive"();
    end;

    procedure "PTEEskoIsJDFIntegrationActive"(): Boolean
    var
        PVSCIMSetup: Record "PVS CIM Setup";
    begin
        if PVSCIMSetup.FindFirst() then
            exit(PVSCIMSetup."PTEEskoIsJDFIntegrationActive"());
    end;
}