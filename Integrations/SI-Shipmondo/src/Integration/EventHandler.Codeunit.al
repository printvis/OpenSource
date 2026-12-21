namespace PrintVis.ShippingIntegration.Shipmondo;

using PrintVis.ShippingIntegration.Shipmondo.Configuration;
using System.Utilities;

codeunit 80552 "SISM Event Handler"
{
    Access = Internal;
    SingleInstance = true;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnRegisterShippingApps', '', true, false)]
    local procedure RegisterShipmondoShipApp(var out_ShippingApps: Record "PVS Shipping Apps")
    var
        ShipmondoSetup: Record "SISM Setup";
        ShippingIntegrationLbl: Label 'Shipmondo (Open Source)';
    begin
        ShipmondoSetup.Initialize();

        if ShipmondoSetup.Enabled then
            out_ShippingApps.Status := out_ShippingApps.Status::Enabled
        else
            out_ShippingApps.Status := out_ShippingApps.Status::Disabled;

        out_ShippingApps.InsertShippingApp(out_ShippingApps, ShippingIntegrationLbl, ShipmondoSetup.RecordId(), Page::"SISM Setup");
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Shipping Agent Code', false, false)]
    local procedure OnAfterValidateJobShipmentShippingAgentCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    var
        ShipmondoIntegration: Codeunit "SISM Mgt";
    begin
        if not ShipmondoIntegration.IsEnabled() then
            exit;

        if Rec."Shipping Agent Code" <> xRec."Shipping Agent Code" then
            Rec.Validate("Pickup Point Id", '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Shipping Agent Service Code', false, false)]
    local procedure OnAfterValidateJobShipmentShippingAgentServiceCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    var
        ShipmondoIntegration: Codeunit "SISM Mgt";
    begin
        if not ShipmondoIntegration.IsEnabled() then
            exit;

        if Rec."Shipping Agent Service Code" <> xRec."Shipping Agent Service Code" then
            Rec.Validate("Pickup Point Id", '');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnAfterSelectPickupPointOnBeforeModifyShipment', '', false, false)]
    local procedure OnAfterSelectPickupPointOnBeforeModifyShipment(
        var out_Shipment: Record "PVS Job Shipment";
        var out_PickupPoint: Record "PVS Pickup Point";
        var out_IsHandled: Boolean)
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        ErrorHelper: Codeunit "PVS Error Logging Management";
        ShippingIntegration: codeunit "PVS Shipping Integration";
        ShipmondoIntegration: Codeunit "SISM Mgt";
    begin
        if not ShipmondoIntegration.IsEnabled() then
            exit;

        if (ErrorMessageMgt.GetLastErrorID() > 0) then
            exit;

        if (out_PickupPoint."Shipping Agent Code" <> '') and (out_PickupPoint."Shipping Agent Code" <> out_Shipment."Shipping Agent Code") then
            out_Shipment.Validate("Shipping Agent Code", out_PickupPoint."Shipping Agent Code");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnExecuteShippingAction', '', false, false)]
    local procedure OnExecuteShippingAction(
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
        ShipmondoIntegration: Interface "SISM Integration";
        DocumentType: Text;
    begin
        if (in_ShippingAction <> Enum::"PVS Shipping Action"::"SISM Print Job") or in_IsCombinedShipment then
            exit;

        if not (in_Integration is "SISM Integration") then
            exit;

        out_IsHandled := true;

        if not this.SelectPrintDocumentType(in_IsBatchMode, DocumentType) then
            exit;

        ShipmondoIntegration := in_Integration as "SISM Integration";
        out_Result := ShipmondoIntegration.PrintJob(in_ShippingAction, out_Shipment, DocumentType);
    end;

    local procedure SelectPrintDocumentType(in_IsBatchMode: Boolean; var out_DocumentType: Text): Boolean
    var
        DocumentTypeOptionsTxt: Label 'Shipment,Waybill,Proforma', Comment = 'Comma-separated menu options. Keep the order and the number of options.';
        SelectDocumentTypeTxt: Label 'Select the document to print:';
    begin
        out_DocumentType := 'shipment';
        if in_IsBatchMode or not GuiAllowed() then
            exit(true);

        case StrMenu(DocumentTypeOptionsTxt, 1, SelectDocumentTypeTxt) of
            0:
                exit(false);
            2:
                out_DocumentType := 'waybill';
            3:
                out_DocumentType := 'proforma';
        end;

        exit(true);
    end;
}
