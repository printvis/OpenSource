tableextension 80585 "PTE Esko Controller Ext" extends "PVS CIM Controller"
{
    fields
    {
        field(80580; "PTE Esko Label PrePress Wkfl."; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Esko Label PrePress Workflow';
        }
        field(80581; "PTE Esko Label Prod. Workflow"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Esko Label Production Workflow';
        }
    }
}
