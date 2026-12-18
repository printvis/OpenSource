tableextension 80535 "SINS Job Shipment Label" extends "PVS Job Shipment Label"
{
    fields
    {
        field(80530; "SINS Package Tag"; Text[100])
        {
            Caption = 'Package Tag';
            DataClassification = CustomerContent;
        }
    }
}