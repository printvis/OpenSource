namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

enumextension 80512 "SIEP Shipping Action" extends "PVS Shipping Action"
{
    value(80510; "SIEP Verify Address")
    {
        Caption = 'Verify Address';
    }
    value(80511; "SIEP Buy Shipment")
    {
        Caption = 'Buy Shipment';
    }
}