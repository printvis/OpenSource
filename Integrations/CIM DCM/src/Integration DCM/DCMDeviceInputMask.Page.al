page 80562 "PTE DCM Device Input Mask"
{
    Caption = 'CIM Input Mask';
    PageType = List;
    SourceTable = "PTE DCM Input Mask";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("PTE DCM Priority"; Rec."PTE DCM Priority")
                {
                    ApplicationArea = All;
                    ToolTip = 'Used to indicate if you want the counter value to be written on the Workflow Partner Response entry. If checked the counter value from the DCM will be transferred to the Workflow Partner Response  entry.';
                }
                field("PTE DCM WorkCode"; Rec."PTE DCM Work Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Work Code relates to the "Code" field in table "Work Code".The Work Code can be selected from the Work Code table.Enter the work code that should apply to this combination of Device Code, Cost Center and Input Mask.';
                }
                field("PTE DCM InputMask"; Rec."PTE DCM Input Mask")
                {
                    ApplicationArea = All;
                    ToolTip = 'Any combination of "0" and "1". 0 meaning OFF, and 1 meaning ON. Example: 001. The example is 3 digits, indicating that 3 switches are used. So, if the fist switch is 0, the second is 0 and the third is 1, then this entry''s workcode should apply.';
                }
                field("PTE DCM InputMaskUser"; Rec."PTE DCM Input Mask (User)")
                {
                    ApplicationArea = All;
                    Style = Attention;
                    StyleExpr = Warning;
                    ToolTip = 'Optional field. For easy reading feel free to enter the mask separated by dots, spaces etc. Example: 1.0.1. The system will then decode your keyed in value to 101 for you, and place it in the real "Input Mask" field.';

                    trigger OnValidate()
                    begin
                        Warning := IsWarning();
                    end;
                }
                field("PTE DCM IncludeCounter"; Rec."PTE DCM Include Counter")
                {
                    ApplicationArea = All;
                    ToolTip = 'Used to indicate if you want the counter value to be written on the Workflow Partner Response entry. If checked the counter value from the DCM will be transferred to the Workflow Partner Response  entry.';
                }
                field("PTE DCM DeviceStatus"; Rec."PTE DCM Device Status")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Device Status field';
                }
                field("PTE DCM DeviceCode"; Rec."PTE DCM Device Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Device Code relates to the "Code" field in table "Device".The Device Code can be selected from the Device table.Select the Device that this mask should belong to.';
                }
                field("PTE DCM CostCentreCode"; Rec."PTE DCM Cost Centre Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Cost Centre Code relates to the "Code" field in table "Cost Centre".The Cost Centre Code can be selected from the Cost Centre table.Select the Cost Centre this mask should relate to.';
                }
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        if Rec."PTE DCM Device Code" = '' then
            if Rec.GetFilter(Rec."PTE DCM Device Code") <> '' then
                Rec."PTE DCM Device Code" := CopyStr(Rec.GetFilter(Rec."PTE DCM Device Code"), 1, MaxStrLen(Rec."PTE DCM Device Code"));
    end;

    var
        Warning: Boolean;

    local procedure IsWarning(): Boolean
    var
        DeviceRec: Record "PVS CIM Device";
    begin
        DeviceRec.Get(Rec."PTE DCM Device Code");
        exit((StrLen(Rec."PTE DCM Input Mask") <> DeviceRec."Switches No. Of Channels"));
    end;
}
