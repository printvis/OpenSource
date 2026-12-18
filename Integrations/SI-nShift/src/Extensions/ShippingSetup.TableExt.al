tableextension 80530 "SINS Shipping Setup" extends "PVS Shipping Setup"
{
    fields
    {
        field(80530; "SINS Quick Id"; Code[20])
        {
            Caption = 'Quick Id';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the default nShift Quick ID used as sender when no other Quick ID is set.';
        }
    }
}