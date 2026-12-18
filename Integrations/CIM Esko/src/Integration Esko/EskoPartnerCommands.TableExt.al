tableextension 80587 "PTE Esko Partner Commands" extends "PVS Workflow Partner Commands"
{
    fields
    {
        field(80580; "PTE Esko BackStage Ticket Name"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Esko BackStage Ticket Name';
        }
        field(80581; "PTE Esko BackStage Task Type"; Enum "PTE Esko Task Type")
        {
            DataClassification = CustomerContent;
            Caption = 'Esko BackStage Task Type';
            Editable = false;
        }
    }
}