tableextension 80621 "PTE AutoCount Device Ext" extends "PVS CIM Device"
{
    fields
    {
        field(80620; "PTE AutoCount ID"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'AutoCount ID';
        }
        field(80621; "PTE AutoCount Plant ID"; Text[20])
        {
            DataClassification = CustomerContent;
            Caption = 'AutoCount Plant ID';
        }
        field(80622; "PTE AutoCount Use Machine Cntr"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use AutoCount as Machine Counter';
        }
    }
}
