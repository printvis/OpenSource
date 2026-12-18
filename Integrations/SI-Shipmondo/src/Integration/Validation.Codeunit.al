namespace PrintVis.ShippingIntegration.Shipmondo;

using Microsoft.Foundation.Shipping;
using PrintVis.ShippingIntegration.Shipmondo.Configuration;
using System.Utilities;

codeunit 80556 "SISM Validation"
{
    Access = Internal;

    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        PasswordMissingErr: Label 'Password is not configured in Shipmondo setup.';
        PrinterNotFoundErr: Label 'Print Client "%1" does not exist. Please configure the printer in Print Client setup.', Comment = '%1 = Printer Name';
        PVSExternalServiceIdMissingErr: Label 'PVS External Service Id is not configured for Shipping Agent Service "%1" "%2". Please configure it in the Shipping Agent Services setup.', Comment = '%1 = Shipping Agent Code, %2 = Service Code';
        ServerUrlMissingErr: Label 'Server URL is not configured in Shipmondo setup.';

        ShipmondoSetupMissingErr: Label 'Shipmondo setup is not configured. Please complete the setup before creating shipments.';
        ShipmondoSetupNotEnabledErr: Label 'Shipmondo integration is not enabled. Please enable it in the setup.';
        ShippingAgentNotShipmondoErr: Label 'Shipping Agent "%1" is not configured for Shipmondo integration.', Comment = '%1 = Shipping Agent Code';
        UsernameMissingErr: Label 'Username is not configured in Shipmondo setup.';

    procedure ValidateShipmentCreation(in_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(ValidateSetup() and ValidateShipmentData(in_JobShipment));
    end;

    procedure ValidateSetup(): Boolean
    var
        ShipmondoSetup: Record "SISM Setup";
        IsValid: Boolean;
    begin
        IsValid := true;

        if not ShipmondoSetup.Get() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(ShipmondoSetupMissingErr);
            exit(false);
        end;

        if not ShipmondoSetup.Enabled then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(ShipmondoSetupNotEnabledErr);
            IsValid := false;
        end;

        if ShipmondoSetup."Server Url" = '' then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(ServerUrlMissingErr);
            IsValid := false;
        end;

        if ShipmondoSetup.Username = '' then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(UsernameMissingErr);
            IsValid := false;
        end;

        if not ShipmondoSetup.PasswordIsSet() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(PasswordMissingErr);
            IsValid := false;
        end;

        exit(IsValid);
    end;

    local procedure ValidateShipmentData(in_JobShipment: Record "PVS Job Shipment"): Boolean
    begin
        ValidateShippingAgent(in_JobShipment);
        ValidateShippingAgentService(in_JobShipment);
        ValidateSenderAddress(in_JobShipment);
        ValidateReceiverAddress(in_JobShipment);
        ValidateParcelData(in_JobShipment);
        ValidateServicePointRequirement(in_JobShipment);
        ValidatePrintRequirement(in_JobShipment);

        exit(this.ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    local procedure ValidateShippingAgent(in_JobShipment: Record "PVS Job Shipment")
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if in_JobShipment."Shipping Agent Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Shipping Agent Code"));

        if not ShippingAgent.Get(in_JobShipment."Shipping Agent Code") then
            this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(ShippingAgentNotShipmondoErr, in_JobShipment."Shipping Agent Code"))
        else begin
            if ShippingAgent."PVS Shipping Integration" <> Enum::"PVS Shipping Integration"::"SISM Shipmondo" then
                this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(ShippingAgentNotShipmondoErr, in_JobShipment."Shipping Agent Code"));

            if ShippingAgent."PVS External ID" = '' then
                this.ErrorLoggingMgmt.LogEmptyField(ShippingAgent, ShippingAgent.FieldNo("PVS External ID"));
        end;
    end;

    local procedure ValidateShippingAgentService(in_JobShipment: Record "PVS Job Shipment")
    var
        ShippingAgentService: Record "Shipping Agent Services";
    begin

        if in_JobShipment."Shipping Agent Service Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Shipping Agent Service Code"));

        if not ShippingAgentService.Get(in_JobShipment."Shipping Agent Code", in_JobShipment."Shipping Agent Service Code") then
            this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(PVSExternalServiceIdMissingErr, in_JobShipment."Shipping Agent Code", in_JobShipment."Shipping Agent Service Code"))
        else
            if ShippingAgentService."PVS External Service Id" = '' then
                this.ErrorLoggingMgmt.LogEmptyField(ShippingAgentService, ShippingAgentService.FieldNo("PVS External Service Id"));
    end;

    local procedure ValidateSenderAddress(in_JobShipment: Record "PVS Job Shipment")
    var
    begin
        if in_JobShipment."Sender Name" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Sender Name"));

        if in_JobShipment."Sender Address" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Sender Address"));

        if in_JobShipment."Sender Post Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Sender Post Code"));

        if in_JobShipment."Sender City" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Sender City"));

        if in_JobShipment."Sender Country/Region Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Sender Country/Region Code"));
    end;

    local procedure ValidateReceiverAddress(in_JobShipment: Record "PVS Job Shipment")
    begin
        if in_JobShipment.Name = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo(Name));

        if in_JobShipment.Address = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo(Address));

        if in_JobShipment."Post Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Post Code"));

        if in_JobShipment.City = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo(City));

        if in_JobShipment."Country/Region Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Country/Region Code"));

        if in_JobShipment.Contact = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo(Contact));
    end;

    local procedure ValidateParcelData(in_JobShipment: Record "PVS Job Shipment")
    var
        JobShipmentPackage: Record "PVS Job Shipment Package";
        PalletType: Record "PVS Pallet Types";
        AtLeastOneShipmentPackageError: Label 'At least one shipment package must be specified.';
        EmptyDimensionErr: Label '%1 must be greater than 0 for Job Shipment Line %2.', Comment = '%1 = Field Name, %2 = Line No.';
        InvalidPalletTypeErr: Label 'Invalid Pallet Type "%1" for this shipping agent.', Comment = '%1 = Pallet Type';
    begin
        JobShipmentPackage.Reset();
        JobShipmentPackage.SetRange(ID, in_JobShipment.ID);
        JobShipmentPackage.SetRange(Job, in_JobShipment.Job);
        JobShipmentPackage.SetRange(Shipment, in_JobShipment.Shipment);
        if not JobShipmentPackage.FindSet() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(AtLeastOneShipmentPackageError);
            exit;
        end;

        repeat
            if not PalletType.Get(JobShipmentPackage."Shipping Agent Code", JobShipmentPackage."Package Type") then
                this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(InvalidPalletTypeErr, JobShipmentPackage."Package Type"))
            else begin
                if PalletType."External Pallet Code" = '' then
                    this.ErrorLoggingMgmt.LogEmptyField(PalletType, PalletType.FieldNo("External Pallet Code"));

                if PalletType.Package then begin
                    if JobShipmentPackage.Height <= 0 then
                        this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(EmptyDimensionErr, 'Height', JobShipmentPackage."Line No."));

                    if JobShipmentPackage.Length <= 0 then
                        this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(EmptyDimensionErr, 'Length', JobShipmentPackage."Line No."));

                    if JobShipmentPackage.Width <= 0 then
                        this.ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(EmptyDimensionErr, 'Width', JobShipmentPackage."Line No."));
                end;
            end;

            if JobShipmentPackage."No. of Packages" <= 0 then
                this.ErrorLoggingMgmt.LogValueTooSmall(JobShipmentPackage, JobShipmentPackage.FieldNo("No. of Packages"), 0);

            if JobShipmentPackage.Weight <= 0 then
                this.ErrorLoggingMgmt.LogValueTooSmall(JobShipmentPackage, JobShipmentPackage.FieldNo(Weight), 0);

            if JobShipmentPackage.Reference <> '' then
                if StrLen(JobShipmentPackage.Reference) > 50 then
                    this.ErrorLoggingMgmt.LogFieldTooLong(JobShipmentPackage, JobShipmentPackage.FieldNo(Reference), 50);

            if JobShipmentPackage.Comment <> '' then
                if StrLen(JobShipmentPackage.Comment) > 40 then
                    this.ErrorLoggingMgmt.LogFieldTooLong(JobShipmentPackage, JobShipmentPackage.FieldNo(Comment), 40);
        until JobShipmentPackage.Next() = 0;
    end;

    local procedure ValidateServicePointRequirement(in_JobShipment: Record "PVS Job Shipment")
    var
        ShippingAgentService: Record "Shipping Agent Services";
    begin
        if ShippingAgentService.Get(in_JobShipment."Shipping Agent Code", in_JobShipment."Shipping Agent Service Code") then
            if ShippingAgentService."SISM Req. Service Point" and (in_JobShipment."Pickup Point Id" = '') then
                this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("Pickup Point Id"));
    end;

    local procedure ValidatePrintRequirement(in_JobShipment: Record "PVS Job Shipment")
    var
        PrintClient: Record "SISM Print Client";
    begin
        if in_JobShipment."SISM Print Label" then begin
            if in_JobShipment."SISM Printer Name" = '' then
                this.ErrorLoggingMgmt.LogEmptyField(in_JobShipment, in_JobShipment.FieldNo("SISM Printer Name"));

            if not PrintClient.Get(in_JobShipment."SISM Printer Name") then
                ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(PrinterNotFoundErr, in_JobShipment."SISM Printer Name"));
        end;
    end;
}