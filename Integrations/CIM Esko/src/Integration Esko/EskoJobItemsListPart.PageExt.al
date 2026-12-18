pageextension 80587 "PTE Esko Job Items ListPart" extends "PVS Job Items ListPart"
{
    layout
    {
        addlast(Repeater_Control)
        {
            field("PTE Esko MfgSheetNo"; ConnectedSheetRec."PTE Esko Mfg. Sheet No.")
            {
                ApplicationArea = All;
                CaptionClass = ConnectedSheetRec.FIELDCAPTION("PTE Esko Mfg. Sheet No.");
                QuickEntry = true;
                StyleExpr = StyleExpr_txt;
                TableRelation = "PTE Esko Manufacturing"."PTE Esko Mfg. Sheet No.";
                ToolTip = 'This field holds the information of the Manufacturing layout from the CAD software.';

                trigger OnValidate()
                begin
                    ConnectedSheetRec.Validate("PTE Esko Mfg. Sheet No.");
                    ConnectedSheetRec.Modify();
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Rec."Sheet ID" = 0 then
            ConnectedSheetRec.Init()
        else
            if ConnectedSheetRec.Get(Rec."Sheet ID") then;

        StyleExpr_txt := PVS_Get_StyleExpressions_ResidualSheet();
    end;

    var
        ConnectedSheetRec: Record "PVS Job Sheet";
        StyleExpr_txt: Text;

    procedure PVS_Get_StyleExpressions_ResidualSheet() Result: Text
    var
        PVSGlobal: Codeunit "PVS Global";
    begin
        if (Rec."Entry No." > 1) then
            Result := PVSGlobal.Get_StyleExpression(9)
        else
            if Rec.MultipleJobItemsOnSheet() then
                Result := PVSGlobal.Get_StyleExpression(10)
            else
                Result := PVSGlobal.Get_StyleExpression(0);
    end;
}