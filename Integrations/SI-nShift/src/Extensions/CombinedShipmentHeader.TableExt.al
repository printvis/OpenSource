tableextension 80534 "SINS Combined Shipment Header" extends "PVS Combined Shipment Header"
{
    fields
    {
        field(80531; "SINS Sender Quick ID"; Text[30])
        {
            Caption = 'Quick ID';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the nShift Quick ID that identifies the sender account in nShift Delivery.';
        }
        field(80532; "SINS Add. Surcharges Percent"; Decimal)
        {
            BlankZero = true;
            Caption = 'Additional Surcharges Percent';
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 1;
        }
        field(80533; "SINS Add. Surcharges Amount"; Decimal)
        {
            BlankZero = true;
            Caption = 'Additional Surcharges Amount';
            DataClassification = CustomerContent;
            DecimalPlaces = 1 : 1;
        }
        field(80536; "SINS Shipment Tag"; Text[100])
        {
            Caption = 'Shipment Tag';
            DataClassification = CustomerContent;
        }
    }
}