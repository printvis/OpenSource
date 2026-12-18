page 80560 "PTE DCM Moxa Status"
{

    ApplicationArea = All;
    Caption = 'DCM Moxa Status';
    PageType = List;
    SourceTable = "PTE DCM Moxa Status";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("PTE DCM SystemModifiedAt"; Rec.SystemModifiedAt)
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Cost Center Code"; Rec."PTE DCM Cost Center Code")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Counter"; Rec."PTE DCM Counter")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Now Time"; Rec."PTE DCM Now Time")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Running Speed"; Rec."PTE DCM Running Speed")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Running"; Rec."PTE DCM Running")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
