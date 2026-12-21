namespace PrintVis.ShippingIntegration.EasyPost.Core;

using System.Utilities;
using Microsoft.Inventory.Location;
using PrintVis.ShippingIntegration.EasyPost;

codeunit 80510 "SIEP Implementation" implements "PVS Shipping Integration", "SIEP Integration"
{
    var
        EasyPost: codeunit "SIEP Mgt.";
        NotImplementedErr: Label 'This action %1 is not implemented for EasyPost', Comment = '%1 = Shipping Action';

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.VerifyAddress(in_Action, out_Shipment));
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_ShippingSetup: Record "PVS Shipping Setup"): Boolean
    begin
        exit(this.EasyPost.VerifyAddress(in_Action, out_ShippingSetup));
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_SenderAddress: Record "PVS Sender Address"): Boolean
    begin
        exit(this.EasyPost.VerifyAddress(in_Action, out_SenderAddress));
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_Location: Record "Location"): Boolean
    begin
        exit(this.EasyPost.VerifyAddress(in_Action, out_Location));
    end;

    procedure CreateShipment(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.CreateOrder(in_Action, out_Shipment));
    end;

    procedure CreateShipment(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure CancelShipment(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.RefundShipment(in_Action, out_Shipment));
    end;

    procedure CancelShipment(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure BuyShipment(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.BuyOrder(in_Action, out_Shipment));
    end;

    procedure BuyShipment(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchShipmentStatus(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.FetchShipmentStatus(in_Action, out_Shipment));
    end;

    procedure FetchShipmentStatus(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure FetchShippingRates(
        in_Action: enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.EasyPost.FetchRates(in_Action, out_Shipment));
    end;

    procedure FetchShippingRates(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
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
        exit(this.EasyPost.FetchLabels(in_Action, out_Shipment));
    end;

    procedure FetchLabels(
        in_Action: enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLines: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(this.NotImplementedErr, in_Action));
        exit(false);
    end;

    procedure IsEnabled(): Boolean
    begin
        exit(this.EasyPost.IsEnabled());
    end;
}
