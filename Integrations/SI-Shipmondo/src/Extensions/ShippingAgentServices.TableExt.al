namespace PrintVis.ShippingIntegration.Shipmondo;

using Microsoft.Foundation.Shipping;

tableextension 80551 "SISM Shipping Agent Services" extends "Shipping Agent Services"
{
    fields
    {
        field(80550; "SISM Required Services"; Text[500])
        {
            Caption = 'Required Services';
            DataClassification = CustomerContent;
        }
        field(80551; "SISM Req. Service Point"; Boolean)
        {
            Caption = 'Required Service Point';
            DataClassification = CustomerContent;
        }
    }
}