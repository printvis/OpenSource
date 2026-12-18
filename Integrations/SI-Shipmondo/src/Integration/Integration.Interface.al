namespace PrintVis.ShippingIntegration.Shipmondo;

interface "SISM Integration" extends "PVS Shipping Integration"
{
    Access = Internal;

    procedure GetPrinters(): Boolean

    procedure PrintJob(
        in_Action: enum "PVS Shipping Action";
        in_JobShipment: Record "PVS Job Shipment";
        in_DocumentType: Text): Boolean
}
