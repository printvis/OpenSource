namespace PrintVis.OpenSource.NShift.Common;

using PrintVis.OpenSource.NShift.Delivery.Setup;
using PrintVis.OpenSource.NShift.Ship.Setup;
using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Location;
using System.Utilities;

codeunit 80532 "SINS Event Handler"
{
    SingleInstance = true;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnRegisterShippingApps', '', false, false)]
    local procedure RegisterNShiftShipApp(var out_ShippingApps: Record "PVS Shipping Apps")
    var
        ShipSetup: Record "SINS Ship Setup";
        ShippingIntegrationLbl: Label 'nShift Ship (Open Source)';
    begin
        ShipSetup.Initialize();

        if ShipSetup.Enabled then
            out_ShippingApps.Status := out_ShippingApps.Status::Enabled
        else
            out_ShippingApps.Status := out_ShippingApps.Status::Disabled;

        out_ShippingApps.InsertShippingApp(out_ShippingApps, ShippingIntegrationLbl, ShipSetup.RecordId(), Page::"SINS Ship Setup");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnRegisterShippingApps', '', false, false)]
    local procedure RegisterNShiftDeliveryApp(var out_ShippingApps: Record "PVS Shipping Apps")
    var
        DeliverySetup: Record "SINS Delivery Setup";
        DeliveryIntegrationLbl: Label 'nShift Delivery (Open Source)';
    begin
        DeliverySetup.Initialize();

        if DeliverySetup.Enabled then
            out_ShippingApps.Status := out_ShippingApps.Status::Enabled
        else
            out_ShippingApps.Status := out_ShippingApps.Status::Disabled;

        out_ShippingApps.InsertShippingApp(out_ShippingApps, DeliveryIntegrationLbl, DeliverySetup.RecordId(), Page::"SINS Delivery Setup");
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Sender Code', false, false)]
    local procedure OnAfterValidateJobShipmentSenderCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    var
        SenderAddress: Record "PVS Sender Address";
    begin
        if not SenderAddress.Get(Rec."Sender Code") then
            Clear(SenderAddress);

        Rec."SINS Sender Quick ID" := SenderAddress."SINS Quick ID";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromDefaultAddress', '', false, false)]
    local procedure OnAfterSetSenderAddressFromDefaultAddress(var JobShipment: Record "PVS Job Shipment"; ShippingSetup: Record "PVS Shipping Setup")
    var
    begin
        JobShipment."SINS Sender Quick ID" := ShippingSetup."SINS Quick Id";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromSenderAddress', '', false, false)]
    local procedure OnAfterSetSenderAddressFromSenderAddress(var JobShipment: Record "PVS Job Shipment"; SenderAddress: Record "PVS Sender Address")
    var
    begin
        JobShipment."SINS Sender Quick ID" := SenderAddress."SINS Quick ID";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromLocation', '', false, false)]
    local procedure OnAfterSetSenderAddressFromLocation(var JobShipment: Record "PVS Job Shipment"; Location: Record Location)
    var
    begin
        JobShipment."SINS Sender Quick ID" := Location."SINS Quick ID";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnBeforeExecuteShippingAction', '', false, false)]
    local procedure OnBeforeExecuteShippingAction(
        in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "PVS Shipping Integration";
        in_IsCombinedShipment: Boolean;
        in_IsBatchMode: Boolean;
        var out_Shipment: Record "PVS Job Shipment";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line";
        var out_Result: Boolean;
        var out_IsHandled: Boolean)
    var
        ShippingAgent: Record "Shipping Agent";
        ErrorMessageMgt: Codeunit "Error Message Management";
        ShippingAgentCode: Code[10];
        ShipmentStatus: Enum "PVS Shipment Status";
        ShipmentAlreadyCreatedErr: Label 'The shipment has already been sent to nShift. Cancel it before creating it again.';
    begin
        if in_ShippingAction <> Enum::"PVS Shipping Action"::"Create Shipment" then
            exit;

        if in_IsCombinedShipment then begin
            ShippingAgentCode := out_CombinedShipment."Shipping Agent Code";
            ShipmentStatus := out_CombinedShipment."Shipment Status";
        end else begin
            ShippingAgentCode := out_Shipment."Shipping Agent Code";
            ShipmentStatus := out_Shipment."Shipment Status";
        end;

        if not (ShipmentStatus in [Enum::"PVS Shipment Status"::Printed, Enum::"PVS Shipment Status"::"Shipment Created"]) then
            exit;
        if not ShippingAgent.Get(ShippingAgentCode) then
            exit;
        if not (ShippingAgent."PVS Shipping Integration" in [Enum::"PVS Shipping Integration"::"SINS nShift Ship", Enum::"PVS Shipping Integration"::"SINS nShift Delivery"]) then
            exit;

        ErrorMessageMgt.LogSimpleErrorMessage(ShipmentAlreadyCreatedErr);
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Combined Shipment Header", 'OnBeforeInsertCreateFromShipment', '', false, false)]
    local procedure OnBeforeInsertCreateFromShipment(PVSJobShipment: Record "PVS Job Shipment"; var PVSCombinedShipmentHeader: Record "PVS Combined Shipment Header")
    begin
        PVSCombinedShipmentHeader."SINS Sender Quick ID" := PVSJobShipment."SINS Sender Quick ID";
        PVSCombinedShipmentHeader."SINS Shipment Tag" := PVSJobShipment."SINS Shipment Tag";
    end;
}