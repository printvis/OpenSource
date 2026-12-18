namespace PrintVis.OpenSource.NShift.Delivery;

using PrintVis.OpenSource.NShift.Common;
using PrintVis.OpenSource.NShift.Delivery.Setup;
using System.Utilities;

codeunit 80541 "SINS Delivery Validation"
{
    Access = Internal;

    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        GeneralValidation: Codeunit "SINS General Validation";

    procedure ValidateShipmentCreation(in_Shipment: Record "PVS Job Shipment")
    begin
        this.GeneralValidation.Set(this.ErrorMessageMgt);

        if not this.ValidateSetup() then
            exit;

        this.GeneralValidation.CheckShippingAgentSetup(in_Shipment);
        this.GeneralValidation.CheckShipmentLines(in_Shipment);
        this.GeneralValidation.CheckShipmentRecipientAddress(in_Shipment);
        this.CheckShipmentSenderAddress(in_Shipment);
    end;

    procedure ValidateShipmentCreation(in_CombinedShipment: Record "PVS Combined Shipment Header")
    begin
        this.GeneralValidation.Set(this.ErrorMessageMgt);

        if not this.ValidateSetup() then
            exit;

        this.GeneralValidation.CheckShippingAgentSetup(in_CombinedShipment);
        this.GeneralValidation.CheckShipmentPallet(in_CombinedShipment);
        this.GeneralValidation.CheckShipmentRecipientAddress(in_CombinedShipment);
        this.CheckShipmentSenderAddress(in_CombinedShipment);
    end;

    procedure ValidateSetup(): Boolean
    var
        DeliverySetup: Record "SINS Delivery Setup";
        SetupNotFoundErr: Label 'nShift Delivery Setup not found';
    begin
        if not DeliverySetup.Get() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(SetupNotFoundErr);
            exit(false);
        end;

        if DeliverySetup."Server Url" = '' then
            this.GeneralValidation.LogEmptyField(DeliverySetup, DeliverySetup.FieldNo("Server Url"));

        if not DeliverySetup.ApiKeyIsSet() then
            this.GeneralValidation.LogEmptyField(DeliverySetup, DeliverySetup.FieldNo("Api Key ID"));

        exit(true);
    end;

    local procedure CheckShipmentSenderAddress(in_Shipment: Record "PVS Job Shipment")
    begin
        if in_Shipment."SINS Sender Quick ID" = '' then
            this.GeneralValidation.LogEmptyField(in_Shipment, in_Shipment.FieldNo("SINS Sender Quick ID"));
    end;

    local procedure CheckShipmentSenderAddress(in_CombinedShipment: Record "PVS Combined Shipment Header")
    begin
        if in_CombinedShipment."SINS Sender Quick ID" = '' then
            this.GeneralValidation.LogEmptyField(in_CombinedShipment, in_CombinedShipment.FieldNo("SINS Sender Quick ID"));
    end;

    procedure Set(var out_ErrorMessageMgt2: Codeunit "Error Message Management")
    begin
        this.ErrorMessageMgt := out_ErrorMessageMgt2;
    end;
}
