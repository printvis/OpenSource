pageextension 80584 "PTE Esko Controller PageExt" extends "PVS CIM Controller"
{
    layout
    {
        addlast(General)
        {
            group("PTE Esko Integration")
            {
                Caption = 'Esko Integration';
                Visible = Rec."Private Namespace" = Rec."private namespace"::"PTE Esko";
                field("PTE Esko LabelPrePressWorkflow"; Rec."PTE Esko Label PrePress Wkfl.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Esko Label PrePress Workflow field';
                }
                field("PTE Esko LabelProdWorkflow"; Rec."PTE Esko Label Prod. Workflow")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Esko Label Production Workflow field';
                }
            }
        }
    }
}
