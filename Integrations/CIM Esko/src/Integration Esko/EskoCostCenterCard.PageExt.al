pageextension 80580 "PTE Esko Cost Center Card" extends "PVS Cost Center Card"
{
    layout
    {
        addlast(content)
        {
            group("PTE Esko")
            {
                Caption = 'Esko';
                field("PTE Esko PressBrand"; Rec."PTE Esko Press Brand")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PVS Esko Press Brand field';
                }
                field("PTE Esko PrintProcess"; Rec."PTE Esko Print Process")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PVS Esko Print Process field';
                }
                field("PTE Esko Machine ID"; Rec."PTE Esko Machine ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'This value will be used as the Esko Machine ID. If left blank the Cost Center Code will be used instead';
                }
            }
        }
    }
}