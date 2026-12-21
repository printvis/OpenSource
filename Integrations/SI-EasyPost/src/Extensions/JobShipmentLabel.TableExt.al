namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

tableextension 80512 "SIEP Job Shipment Label" extends "PVS Job Shipment Label"
{
    fields
    {
        field(80510; "SIEP Shipment ID"; Text[100])
        {
            Caption = 'EasyPost Shipment ID';
            DataClassification = CustomerContent;
        }
        field(80511; "SIEP Shipment Reference"; Text[100])
        {
            Caption = 'EasyPost Shipment Reference';
            DataClassification = CustomerContent;
        }
        field(80512; "SIEP Label Url"; Text[2048])
        {
            Caption = 'EasyPost Label Url';
            DataClassification = CustomerContent;
        }
    }
}
