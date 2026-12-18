namespace PrintVis.OpenSource.NShift.Delivery;

using System.Utilities;

codeunit 80540 "SINS Delivery Implementation" implements "PVS Shipping Integration"
{
    var
        Delivery: Codeunit "SINS Delivery Shpt. Mgt.";
        NotImplementedErr: Label 'This action %1 is not implemented for nShift Delivery.';

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Delivery.CreateShipment(in_Action, out_Shipment));
    end;

    procedure CreateShipment(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        exit(this.Delivery.CreateShipment(in_Action, out_CombinedShipmentHeader, out_CombinedShipmentLine));
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Delivery.CancelShipment(in_Action, out_Shipment));
    end;

    procedure CancelShipment(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        exit(this.Delivery.CancelShipment(in_Action, out_CombinedShipment, out_CombinedShipmentLine));
    end;

    procedure FetchShipmentStatus(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Delivery.FetchShipmentStatus(in_IsBatch, out_Shipment));
    end;

    procedure FetchShipmentStatus(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        exit(this.Delivery.FetchShipmentStatus(out_CombinedShipment));
    end;

    procedure FetchShippingRates(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Delivery.FetchShippingRates(in_Action, out_Shipment));
    end;

    procedure FetchShippingRates(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        exit(this.Delivery.FetchShippingRates(in_Action, out_CombinedShipment));
    end;

    procedure FetchPickupPoints(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment";
        var out_PickupPoints: Record "PVS Pickup Point"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchLabels(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.Delivery.FetchLabels(in_Action, out_Shipment.RecordId, out_Shipment."Shipment Id"));
    end;

    procedure FetchLabels(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        exit(this.Delivery.FetchLabels(in_Action, out_CombinedShipment.RecordId, out_CombinedShipment."Shipment Id"));
    end;

    procedure IsEnabled(): Boolean
    begin
        exit(this.Delivery.IsEnabled());
    end;
}