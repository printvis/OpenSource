page 80561 "PTE DCM Moxa Entries List"
{

    ApplicationArea = All;
    Caption = 'DCM Moxa Entries List';
    PageType = List;
    SourceTable = "PTE DCM Moxa Entry";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field("PTE DCM Entry No."; Rec."PTE DCM Entry No.")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM CIM Controll Code"; Rec."PTE DCM CIM Controller Code")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM Data String"; Rec."PTE DCM Data String")
                {
                    ApplicationArea = All;
                }
                field("PTE DCM SystemCreatedAt"; Rec.SystemCreatedAt)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

}
