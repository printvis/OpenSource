tableextension 80582 "PTE Esko Cost Center Ext" extends "PVS Cost Center"
{
    fields
    {
        field(80580; "PTE Esko Press Brand"; Enum "PTE Esko Press Brand")
        {
            DataClassification = CustomerContent;
            Caption = 'Esko Press Brand';
        }
        field(80581; "PTE Esko Print Process"; Enum "PTE Esko Print Process")
        {
            DataClassification = CustomerContent;
            Caption = 'Esko Print Process';
        }
        field(80582; "PTE Esko Machine ID"; Text[50])
        {
            DataClassification = SystemMetadata;
            Caption = 'Machine ID';
        }
    }
}