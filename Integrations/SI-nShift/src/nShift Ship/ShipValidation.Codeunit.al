namespace PrintVis.OpenSource.NShift.Ship;

using PrintVis.OpenSource.NShift.Common;
using PrintVis.OpenSource.NShift.Ship.Setup;
using System.Utilities;

codeunit 80535 "SINS Ship Validation"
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
        this.GeneralValidation.CheckShipmentSenderAddress(in_Shipment);
        this.GeneralValidation.CheckShipmentRecipientAddress(in_Shipment);
    end;

    procedure ValidateShipmentCreation(in_CombinedShipment: Record "PVS Combined Shipment Header")
    begin
        this.GeneralValidation.Set(this.ErrorMessageMgt);

        if not this.ValidateSetup() then
            exit;

        this.GeneralValidation.CheckShippingAgentSetup(in_CombinedShipment);
        this.GeneralValidation.CheckShipmentPallet(in_CombinedShipment);
        this.GeneralValidation.CheckShipmentSenderAddress(in_CombinedShipment);
        this.GeneralValidation.CheckShipmentRecipientAddress(in_CombinedShipment);
    end;

    procedure ValidateSetup(): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ClientSecretNotSetErr: Label 'Client Secret is not set';
        SetupNotFoundErr: Label 'nShift Ship Setup not found';
    begin
        if not ShipSetup.Get() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(SetupNotFoundErr);
            exit(false);
        end;

        if ShipSetup."Authentication Server Url" = '' then
            this.GeneralValidation.LogEmptyField(ShipSetup, ShipSetup.FieldNo("Authentication Server Url"));
        if ShipSetup."Server Url" = '' then
            this.GeneralValidation.LogEmptyField(ShipSetup, ShipSetup.FieldNo("Server Url"));
        if ShipSetup."Actor ID" = 0 then
            this.GeneralValidation.LogEmptyField(ShipSetup, ShipSetup.FieldNo("Actor ID"));

        if ShipSetup."Client ID" = '' then
            this.GeneralValidation.LogEmptyField(ShipSetup, ShipSetup.FieldNo("Client ID"));
        if not ShipSetup.ClientSecretIsSet() then
            this.ErrorMessageMgt.LogSimpleErrorMessage(ClientSecretNotSetErr);

        exit(true);
    end;

    procedure Set(var out_ErrorMessageMgt2: Codeunit "Error Message Management")
    begin
        this.ErrorMessageMgt := out_ErrorMessageMgt2;
    end;
}
