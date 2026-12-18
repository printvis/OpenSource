pageextension 80620 "PTE AutoCount Controller Page" extends "PVS CIM Controller"
{
    layout
    {
        addlast(General)
        {
            group("PTE AutoCount Info")
            {
                Caption = 'AutoCount Info';
                Visible = AutoCountEnabled;
                field("PTE AutoCount Plant ID"; Rec."PTE AutoCount Plant ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field can point to a custom jobticket used for this controller if nothing is filled in, the standard jobticket will be used.This value is used within the comment url JDF node which is supported from some vendor systems.When clicking on a link the system will create a new jobticket on the fly and publish it through a temp web page.';
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetAutoCountVisibility();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        SetAutoCountVisibility();
    end;

    trigger OnOpenPage()
    begin
        SetAutoCountVisibility();
    end;

    var
        AutoCountEnabled: Boolean;

    local procedure SetAutoCountVisibility()
    begin
        AutoCountEnabled := Rec."CIM System" = Rec."CIM System"::"PTE AutoCount";
    end;
}
