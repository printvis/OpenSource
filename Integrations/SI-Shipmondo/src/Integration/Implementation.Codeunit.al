namespace PrintVis.ShippingIntegration.Shipmondo;

using System.Utilities;

codeunit 80550 "SISM Implementation" implements "PVS Shipping Integration", "SISM Integration"
{
    Access = Internal;

    var
        Shipmondo: Codeunit "SISM Mgt";
        NotImplementedErr: Label 'This action %1 is not implemented for Shipmondo', Comment = '%1 = Shipping Action';

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Shipmondo.CreateShipment(in_Action, out_JobShipment));
    end;

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Shipmondo.CancelShipment(in_Action, out_JobShipment));
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchShipmentStatus(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Shipmondo.RetrieveShipmentStatus(in_Action, out_JobShipment));
    end;

    procedure FetchShipmentStatus(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        exit(this.Shipmondo.CreateShipmentQuote(in_Action, out_JobShipment));
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchPickupPoints(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment";
        var out_PickupPoints: Record "PVS Pickup Point"): Boolean
    begin
        exit(this.Shipmondo.FetchPickupPoints(in_Action, out_JobShipment, out_PickupPoints));
    end;

    procedure FetchLabels(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Shipmondo.RetrieveLabels(in_Action, out_JobShipment));
    end;

    procedure FetchLabels(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure IsEnabled(): Boolean
    var
        ShipmondoMgt: Codeunit "SISM Mgt";
    begin
        exit(ShipmondoMgt.IsEnabled());
    end;

    procedure GetPrinters(): Boolean
    begin
        exit(this.Shipmondo.GetPrinters());
    end;

    procedure PrintJob(
        in_Action: Enum "PVS Shipping Action";
        in_JobShipment: Record "PVS Job Shipment";
        in_DocumentType: Text): Boolean
    begin
        exit(this.Shipmondo.PrintJob(in_Action, in_JobShipment, in_DocumentType));
    end;
}