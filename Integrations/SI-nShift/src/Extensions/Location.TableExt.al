tableextension 80533 "SINS Location" extends Location
{
    fields
    {
        field(80533; "SINS Quick ID"; Text[30])
        {
            Caption = 'Quick ID';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the nShift Quick ID that identifies the sender account in nShift Delivery.';
        }
    }
}