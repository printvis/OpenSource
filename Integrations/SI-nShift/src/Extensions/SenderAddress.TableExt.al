tableextension 80531 "SINS Sender Address" extends "PVS Sender Address"
{
    fields
    {
        field(80530; "SINS Quick ID"; Text[30])
        {
            Caption = 'Quick ID';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the nShift Quick ID that identifies the sender account in nShift Delivery.';
        }
    }
}