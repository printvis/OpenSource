namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

tableextension 80511 "SIEP Job Shipment Rate" extends "PVS Job Shipment Rate"
{
    fields
    {
        field(80510; "SIEP Rate Id"; Text[100])
        {
            Caption = 'Rate Id';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the EasyPost ID of the rate.';
        }
        field(80511; "SIEP List Rate"; Decimal)
        {
            Caption = 'List Rate';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the published list price of the rate.';
        }
        field(80512; "SIEP List Currency"; Code[10])
        {
            Caption = 'List Currency';
            DataClassification = CustomerContent;
        }
        field(80513; "SIEP Billing Type"; Text[50])
        {
            Caption = 'Billing Type';
            DataClassification = CustomerContent;
        }
        field(80514; "SIEP Delivery Days"; Integer)
        {
            Caption = 'Delivery Days';
            DataClassification = CustomerContent;
        }
        field(80515; "SIEP Delivery Date"; DateTime)
        {
            Caption = 'Delivery Date';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the delivery date returned by EasyPost.';
        }
        field(80516; "SIEP Delivery Date Guar."; Boolean)
        {
            Caption = 'Delivery Date Guaranteed';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the carrier guarantees the delivery date.';
        }
        field(80517; "SIEP Est. Delivery Days"; Integer)
        {
            Caption = 'Estimated Delivery Days';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the estimated number of days until delivery.';
        }
        field(80518; "SIEP Carrier Account Id"; Text[100])
        {
            Caption = 'Carrier Account Id';
            DataClassification = CustomerContent;
        }
    }
}