namespace PrintVis.ShippingIntegration.EasyPost.Core;

using System.Utilities;
using Microsoft.Foundation.Shipping;
using PrintVis.ShippingIntegration.EasyPost.API;
using PrintVis.ShippingIntegration.EasyPost.Configuration;

codeunit 80515 "SIEP Validator"
{
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        RequestBuilder: Codeunit "SIEP Request Builder";

    procedure CreateOrderValidate(var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        this.CheckShippingAgent(out_Shipment);
        this.CheckShipmentSenderAddress(out_Shipment);
        this.CheckShipmentRecipientAddress(out_Shipment);
        this.CheckPackage(out_Shipment);
        this.CheckLabelSetup();
        if this.RequestBuilder.IsInternational(out_Shipment) then
            this.CheckCustoms(out_Shipment);
    end;

    procedure CheckShipmentSenderAddress(in_Shipment: Record "PVS Job Shipment")
    begin
        if in_Shipment."SIEP Sender Address Id" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("SIEP Sender Address Id"));
        if in_Shipment."Sender Name" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender Name"));
        if in_Shipment."Sender Address" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender Address"));
        if in_Shipment."Sender City" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender City"));
        if in_Shipment."Sender Post Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender Post Code"));
        if in_Shipment."Sender Contact" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender Contact"));
        if in_Shipment."Sender E-Mail" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Sender E-Mail"));
    end;

    procedure CheckShipmentRecipientAddress(in_Shipment: Record "PVS Job Shipment")
    begin
        if in_Shipment.Name = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo(Name));
        if in_Shipment.Address = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo(Address));
        if in_Shipment.City = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo(City));
        if in_Shipment."Post Code" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Post Code"));
        if in_Shipment."Ship-to EMail" = '' then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("Ship-to EMail"));
    end;

    procedure LogEmptyField(in_SourceVariant: Variant; in_SourceFieldNo: Integer)
    var
        EmptyFieldErr: Label 'Field is empty';
    begin
        this.ErrorMessageMgt.LogContextFieldError(0, EmptyFieldErr, in_SourceVariant, in_SourceFieldNo, '');
    end;

    procedure Set(var out_ErrorMessageMgt2: Codeunit "Error Message Management")
    begin
        this.ErrorMessageMgt := out_ErrorMessageMgt2;
    end;

    local procedure CheckLabelSetup()
    var
        EasyPostSetup: Record "SIEP Setup";
        UnsupportedLabelTypeErr: Label 'EasyPost supports only the PNG, PDF, ZPL and EPL label types.';
    begin
        EasyPostSetup.Get();
        if this.RequestBuilder.GetLabelFormat(EasyPostSetup."Label Type") = '' then
            this.ErrorMessageMgt.LogContextFieldError(0, UnsupportedLabelTypeErr, EasyPostSetup, EasyPostSetup.FieldNo("Label Type"), '');
    end;

    local procedure CheckCustoms(in_Shipment: Record "PVS Job Shipment")
    var
        CustomsItem: Record "SIEP Customs Item";
        CustomsItemsMissingErr: Label 'Customs items are required for international shipments.';
    begin
        CustomsItem.SetRange(ID, in_Shipment.ID);
        CustomsItem.SetRange(Job, in_Shipment.Job);
        CustomsItem.SetRange(Shipment, in_Shipment.Shipment);
        if not CustomsItem.FindSet() then
            this.ErrorMessageMgt.LogSimpleErrorMessage(CustomsItemsMissingErr)
        else
            repeat
                if CustomsItem.Quantity <= 0 then
                    this.ErrorLoggingMgmt.LogEmptyField(CustomsItem, CustomsItem.FieldNo(Quantity));
                if CustomsItem.Value <= 0 then
                    this.ErrorLoggingMgmt.LogEmptyField(CustomsItem, CustomsItem.FieldNo(Value));
                if CustomsItem.Weight <= 0 then
                    this.ErrorLoggingMgmt.LogEmptyField(CustomsItem, CustomsItem.FieldNo(Weight));
                if CustomsItem."Origin Country" = '' then
                    this.ErrorLoggingMgmt.LogEmptyField(CustomsItem, CustomsItem.FieldNo("Origin Country"));
            until CustomsItem.Next() = 0;

        if in_Shipment."SIEP Customs Certify" and (in_Shipment."SIEP Customs Signer" = '') then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("SIEP Customs Signer"));
        if (in_Shipment."SIEP Contents Type" = in_Shipment."SIEP Contents Type"::other) and (in_Shipment."SIEP Contents Explanation" = '') then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("SIEP Contents Explanation"));
        if (in_Shipment."SIEP Restriction Type" <> in_Shipment."SIEP Restriction Type"::none) and (in_Shipment."SIEP Restriction Comments" = '') then
            this.ErrorLoggingMgmt.LogEmptyField(in_Shipment, in_Shipment.FieldNo("SIEP Restriction Comments"));
    end;

    local procedure CheckPackage(in_Shipment: Record "PVS Job Shipment")
    var
        JobShipmentPackage: Record "PVS Job Shipment Package";
        DimensionsRequiredErr: Label 'Package dimensions are required when no predefined package is specified';
        PackageInfoErr: Label 'Number of packages must be greater than 0';
        PackagesMissingErr: Label 'At least one package line is required';
        WeightRequiredErr: Label 'Package weight is required';
    begin
        JobShipmentPackage.Reset();
        JobShipmentPackage.SetRange(ID, in_Shipment.ID);
        JobShipmentPackage.SetRange(Job, in_Shipment.Job);
        JobShipmentPackage.SetRange(Shipment, in_Shipment.Shipment);

        if not JobShipmentPackage.FindSet() then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(PackagesMissingErr);
            exit;
        end;

        repeat
            if JobShipmentPackage."No. of Packages" <= 0 then
                this.ErrorMessageMgt.LogContextFieldError(0, PackageInfoErr, JobShipmentPackage.RecordId(), JobShipmentPackage.FieldNo("No. of Packages"), '');

            if JobShipmentPackage.Weight <= 0 then
                this.ErrorMessageMgt.LogContextFieldError(0, WeightRequiredErr, JobShipmentPackage.RecordId(), JobShipmentPackage.FieldNo(Weight), '');

            if in_Shipment."SIEP Predefined Package" = '' then begin
                if JobShipmentPackage.Length <= 0 then
                    this.ErrorMessageMgt.LogContextFieldError(0, DimensionsRequiredErr, JobShipmentPackage.RecordId(), JobShipmentPackage.FieldNo(Length), '');
                if JobShipmentPackage.Width <= 0 then
                    this.ErrorMessageMgt.LogContextFieldError(0, DimensionsRequiredErr, JobShipmentPackage.RecordId(), JobShipmentPackage.FieldNo(Width), '');
                if JobShipmentPackage.Height <= 0 then
                    this.ErrorMessageMgt.LogContextFieldError(0, DimensionsRequiredErr, JobShipmentPackage.RecordId(), JobShipmentPackage.FieldNo(Height), '');
            end;
        until JobShipmentPackage.Next() = 0;
    end;

    local procedure CheckShippingAgent(in_Shipment: Record "PVS Job Shipment")
    var
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        CarrierAccountErr: Label 'Carrier Account ID is required for the shipping agent';
        ExternalIdErr: Label 'External ID is required for the shipping agent';
        ExternalServiceIdErr: Label 'External Service ID is required for the shipping agent service';
        ShippingAgentErr: Label 'Invalid shipping agent';
        ShippingServiceErr: Label 'Invalid shipping service';
    begin
        if not ShippingAgent.Get(in_Shipment."Shipping Agent Code") then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(ShippingAgentErr);
            exit;
        end;

        if ShippingAgent."PVS Carrier Account ID" = '' then
            this.ErrorMessageMgt.LogContextFieldError(0, CarrierAccountErr, ShippingAgent, ShippingAgent.FieldNo("PVS Carrier Account ID"), '');

        if ShippingAgent."PVS External ID" = '' then
            this.ErrorMessageMgt.LogContextFieldError(0, ExternalIdErr, ShippingAgent, ShippingAgent.FieldNo("PVS External ID"), '');

        if not ShippingAgentService.Get(in_Shipment."Shipping Agent Code", in_Shipment."Shipping Agent Service Code") then begin
            this.ErrorMessageMgt.LogSimpleErrorMessage(ShippingServiceErr);
            exit;
        end;

        if ShippingAgentService."PVS External Service Id" = '' then
            this.ErrorMessageMgt.LogContextFieldError(0, ExternalServiceIdErr, ShippingAgentService, ShippingAgentService.FieldNo("PVS External Service Id"), '');
    end;
}
