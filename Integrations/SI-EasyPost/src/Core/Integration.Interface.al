namespace PrintVis.ShippingIntegration.EasyPost;

using Microsoft.Inventory.Location;

interface "SIEP Integration" extends "PVS Shipping Integration"
{
    procedure VerifyAddress(
        in_Action: Enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean

    procedure VerifyAddress(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_ShippingSetup: Record "PVS Shipping Setup"): Boolean

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_SenderAddress: Record "PVS Sender Address"): Boolean

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_Location: Record "Location"): Boolean

    procedure BuyShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean

    procedure BuyShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
}
