namespace PrintVis.ShippingIntegration.EasyPost.Extensions;
using PrintVis.ShippingIntegration.EasyPost.Core;

enumextension 80510 "SIEP Integration" extends "PVS Shipping Integration"
{
    value(80510; "SIEP EasyPost")
    {
        Caption = 'PrintVis EasyPost';
        Implementation = "PVS Shipping Integration" = "SIEP Implementation";
    }
}