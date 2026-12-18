pageextension 80585 "PTE Esko Cost Center Config" extends "PVS Cost Center Configuration"
{
    layout
    {
        addlast(Calculation)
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
                field("PTE Esko InkSet"; Rec."PTE Esko Ink Set")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the PVS Esko Ink Set field';
                }
            }
        }
    }
}