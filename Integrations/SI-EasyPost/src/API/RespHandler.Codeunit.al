namespace PrintVis.ShippingIntegration.EasyPost.API;

using Microsoft.Inventory.Location;
using System.Utilities;
using Microsoft.Foundation.Shipping;

codeunit 80514 "SIEP Resp. Handler"
{
    var
        ErrorHelper: Codeunit "PVS Error Logging Management";

    procedure ProcessVerifyAddress(
        var out_RecRef: RecordRef;
        in_ResponseJson: Text)
    var
        Location: Record Location;
        Shipment: Record "PVS Job Shipment";
        SenderAddress: Record "PVS Sender Address";
        ShippingSetup: Record "PVS Shipping Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        AddressIdFld: FieldRef;
        AddressVerifiedFld: FieldRef;
        Errors: JsonArray;
        Response: JsonObject;
        AddressNotVerifiedErr: Label 'EasyPost could not verify the address.';
    begin
        if not Response.ReadFrom(in_ResponseJson) then begin
            this.ErrorHelper.LogResponseError(in_ResponseJson);
            exit;
        end;

        if not this.GetBoolean(Response, '$.verifications.delivery.success') then begin
            if this.GetArray(Response, '$.verifications.delivery.errors', Errors) then
                this.LogErrorItems(Errors);
            ErrorMessageMgt.LogSimpleErrorMessage(AddressNotVerifiedErr);
            exit;
        end;

        case out_RecRef.Number() of
            Database::"PVS Shipping Setup":
                begin
                    AddressIdFld := out_RecRef.Field(ShippingSetup.FieldNo("SIEP Address Id"));
                    AddressVerifiedFld := out_RecRef.Field(ShippingSetup.FieldNo("SIEP Address Verified"));
                end;
            Database::"PVS Sender Address":
                begin
                    AddressIdFld := out_RecRef.Field(SenderAddress.FieldNo("SIEP Address Id"));
                    AddressVerifiedFld := out_RecRef.Field(SenderAddress.FieldNo("SIEP Address Verified"));
                end;
            Database::Location:
                begin
                    AddressIdFld := out_RecRef.Field(Location.FieldNo("SIEP Address Id"));
                    AddressVerifiedFld := out_RecRef.Field(Location.FieldNo("SIEP Address Verified"));
                end;
            Database::"PVS Job Shipment":
                begin
                    AddressIdFld := out_RecRef.Field(Shipment.FieldNo("SIEP Ship-to Address Id"));
                    AddressVerifiedFld := out_RecRef.Field(Shipment.FieldNo("SIEP Ship-to Address Verified"));
                end;
        end;

        AddressIdFld.Value := this.GetText(Response, 'id');
        AddressVerifiedFld.Value := true;
        out_RecRef.Modify();
    end;

    procedure ProcessCreateOrderResponse(
        var out_Shipment: Record "PVS Job Shipment";
        in_ResponseJson: Text)
    var
        ShippingIntegrationUtil: Codeunit "PVS Shipping Integration Util";
        Response: JsonObject;
    begin
        if not Response.ReadFrom(in_ResponseJson) then begin
            this.ErrorHelper.LogResponseError(in_ResponseJson);
            exit;
        end;

        ShippingIntegrationUtil.RemoveRatesBySourceRecordID(out_Shipment.RecordId);
        ShippingIntegrationUtil.RemoveLabelsBySourceRecordID(out_Shipment.RecordId);

        out_Shipment."Shipment Reference No." := CopyStr(this.GetText(Response, 'id'), 1, MaxStrLen(out_Shipment."Shipment Reference No."));
        out_Shipment."Shipment Status" := out_Shipment."Shipment Status"::"Shipment Created";
        out_Shipment."SIEP Rate Id" := '';
        out_Shipment."Track and Trace No." := '';
        out_Shipment."Tracking Url" := '';
        out_Shipment.Modify();

        this.ProcessOrderRates(out_Shipment, Response);
    end;

    procedure ProcessFetchRatesResponse(
        var out_Shipment: Record "PVS Job Shipment";
        in_ResponseJson: Text)
    var
        Response: JsonObject;
    begin
        if not Response.ReadFrom(in_ResponseJson) then begin
            this.ErrorHelper.LogResponseError(in_ResponseJson);
            exit;
        end;

        this.ProcessOrderRates(out_Shipment, Response);
    end;

    local procedure ProcessOrderRates(var out_Shipment: Record "PVS Job Shipment"; in_Response: JsonObject)
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Items: JsonArray;
        NoRatesErr: Label 'EasyPost returned no rates for the configured shipping agent services.';
    begin
        if this.GetArray(in_Response, 'rates', Items) then
            if this.ProcessRates(out_Shipment, Items) > 0 then
                exit;

        if this.GetArray(in_Response, 'messages', Items) then
            this.LogErrorItems(Items);
        ErrorMessageMgt.LogSimpleErrorMessage(NoRatesErr);
    end;

    local procedure ProcessRates(var out_Shipment: Record "PVS Job Shipment"; in_Rates: JsonArray) RateCount: Integer
    var
        Rate: Record "PVS Job Shipment Rate";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        RateObject: JsonObject;
        Token: JsonToken;
        Service: Text;
    begin
        foreach Token in in_Rates do begin
            RateObject := Token.AsObject();
            Service := this.GetText(RateObject, 'service');
            ShippingAgent.SetRange("PVS Carrier Account ID", this.GetText(RateObject, 'carrier_account_id'));
            if ShippingAgent.FindFirst() and (StrLen(Service) <= MaxStrLen(ShippingAgentService."PVS External Service Id")) then begin
                ShippingAgentService.SetRange("Shipping Agent Code", ShippingAgent.Code);
                ShippingAgentService.SetRange("PVS External Service Id", Service);
                if ShippingAgentService.FindFirst() then begin
                    Clear(Rate);
                    Rate."Source Record ID" := out_Shipment.RecordId;
                    Rate."Shipping Agent Code" := ShippingAgentService."Shipping Agent Code";
                    Rate."Shipping Agent Service Code" := ShippingAgentService.Code;
                    Rate."Currency Code" := CopyStr(this.GetText(RateObject, 'currency'), 1, MaxStrLen(Rate."Currency Code"));
                    Rate.Rate := this.GetDecimal(RateObject, 'rate');
                    Rate."SIEP Rate Id" := CopyStr(this.GetText(RateObject, 'id'), 1, MaxStrLen(Rate."SIEP Rate Id"));
                    Rate."SIEP List Rate" := this.GetDecimal(RateObject, 'list_rate');
                    Rate."SIEP List Currency" := CopyStr(this.GetText(RateObject, 'list_currency'), 1, MaxStrLen(Rate."SIEP List Currency"));
                    Rate."SIEP Billing Type" := CopyStr(this.GetText(RateObject, 'billing_type'), 1, MaxStrLen(Rate."SIEP Billing Type"));
                    Rate."SIEP Delivery Days" := this.GetInteger(RateObject, 'delivery_days');
                    Rate."SIEP Delivery Date" := this.GetDateTime(RateObject, 'delivery_date');
                    Rate."SIEP Delivery Date Guar." := this.GetBoolean(RateObject, 'delivery_date_guaranteed');
                    Rate."SIEP Est. Delivery Days" := this.GetInteger(RateObject, 'est_delivery_days');
                    Rate."SIEP Carrier Account Id" := CopyStr(this.GetText(RateObject, 'carrier_account_id'), 1, MaxStrLen(Rate."SIEP Carrier Account Id"));
                    Rate.Insert();
                    RateCount += 1;
                end;
            end;
        end;
    end;

    procedure ProcessCancelShipmentResponse(var out_Shipment: Record "PVS Job Shipment")
    begin
        out_Shipment.Validate("Shipment Status", out_Shipment."Shipment Status"::Cancelled);
        out_Shipment."Shipment Reference No." := '';
        out_Shipment.Modify();
    end;

    procedure ProcessBuyOrderResponse(var out_Shipment: Record "PVS Job Shipment"; in_LabelType: Enum "PVS Label Type"; in_ResponseJson: Text)
    begin
        if not this.ProcessOrderLabels(out_Shipment, in_LabelType, in_ResponseJson) then
            exit;
        out_Shipment.Validate("Shipment Status", out_Shipment."Shipment Status"::"SIEP Courier Booked");
        out_Shipment.Modify();
    end;

    procedure ProcessOrderLabels(var out_Shipment: Record "PVS Job Shipment"; in_LabelType: Enum "PVS Label Type"; in_OrderJson: Text): Boolean
    var
        JobShipmentLabel: Record "PVS Job Shipment Label";
        Shipments: JsonArray;
        Order: JsonObject;
        ShipmentObject: JsonObject;
        Token: JsonToken;
        ShipmentId: Text;
    begin
        if not Order.ReadFrom(in_OrderJson) then begin
            this.ErrorHelper.LogResponseError(in_OrderJson);
            exit(false);
        end;
        if not this.GetArray(Order, 'shipments', Shipments) then
            exit(false);

        out_Shipment."Track and Trace No." := '';
        out_Shipment."Tracking Url" := '';
        foreach Token in Shipments do begin
            ShipmentObject := Token.AsObject();
            ShipmentId := this.GetText(ShipmentObject, 'id');
            JobShipmentLabel.SetRange("Source Record ID", out_Shipment.RecordId);
            JobShipmentLabel.SetRange("SIEP Shipment ID", ShipmentId);
            if not JobShipmentLabel.FindFirst() then begin
                JobShipmentLabel.Init();
                JobShipmentLabel.ID := 0;
                JobShipmentLabel."Source Record ID" := out_Shipment.RecordId;
                JobShipmentLabel."SIEP Shipment ID" := CopyStr(ShipmentId, 1, MaxStrLen(JobShipmentLabel."SIEP Shipment ID"));
                JobShipmentLabel.Insert();
            end;
            JobShipmentLabel."SIEP Shipment Reference" := CopyStr(this.GetText(ShipmentObject, 'reference'), 1, MaxStrLen(JobShipmentLabel."SIEP Shipment Reference"));
            JobShipmentLabel."Package No." := CopyStr(this.GetText(ShipmentObject, 'tracking_code'), 1, MaxStrLen(JobShipmentLabel."Package No."));
            JobShipmentLabel."Tracking URL" := CopyStr(this.GetText(ShipmentObject, 'tracker.public_url'), 1, MaxStrLen(JobShipmentLabel."Tracking URL"));
            JobShipmentLabel."SIEP Label Url" := CopyStr(this.GetLabelUrl(ShipmentObject, in_LabelType), 1, MaxStrLen(JobShipmentLabel."SIEP Label Url"));
            JobShipmentLabel."Label Type" := in_LabelType;
            JobShipmentLabel.Modify();
            if out_Shipment."Track and Trace No." = '' then begin
                out_Shipment."Track and Trace No." := CopyStr(JobShipmentLabel."Package No.", 1, MaxStrLen(out_Shipment."Track and Trace No."));
                out_Shipment."Tracking Url" := CopyStr(JobShipmentLabel."Tracking URL", 1, MaxStrLen(out_Shipment."Tracking Url"));
            end;
        end;
        out_Shipment.Modify();
        exit(true);
    end;

    procedure GetLabelUrl(in_Shipment: JsonObject; in_LabelType: Enum "PVS Label Type"): Text
    begin
        case in_LabelType of
            in_LabelType::PDF:
                exit(this.GetText(in_Shipment, 'postage_label.label_pdf_url'));
            in_LabelType::ZPL:
                exit(this.GetText(in_Shipment, 'postage_label.label_zpl_url'));
            in_LabelType::EPL:
                exit(this.GetText(in_Shipment, 'postage_label.label_epl2_url'));
        end;
        exit(this.GetText(in_Shipment, 'postage_label.label_url'));
    end;

    procedure GetShipmentIdsToRefund(in_OrderJson: Text) Result: List of [Text]
    var
        Shipments: JsonArray;
        Order: JsonObject;
        ShipmentObject: JsonObject;
        Token: JsonToken;
    begin
        if not Order.ReadFrom(in_OrderJson) or not this.GetArray(Order, 'shipments', Shipments) then begin
            this.ErrorHelper.LogResponseError(in_OrderJson);
            exit;
        end;
        foreach Token in Shipments do begin
            ShipmentObject := Token.AsObject();
            if (this.GetText(ShipmentObject, 'selected_rate.id') <> '') and
               not (this.GetText(ShipmentObject, 'refund_status') in ['submitted', 'refunded'])
            then
                Result.Add(this.GetText(ShipmentObject, 'id'));
        end;
    end;

    procedure GetRefundStatus(in_ShipmentJson: Text): Text
    var
        ShipmentObject: JsonObject;
    begin
        if ShipmentObject.ReadFrom(in_ShipmentJson) then
            exit(this.GetText(ShipmentObject, 'refund_status'));
    end;

    procedure LogErrorResponse(in_HttpStatusCode: Integer; in_ResponseJson: Text)
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Errors: JsonArray;
        ErrorObject: JsonObject;
        Response: JsonObject;
        Token: JsonToken;
        EasyPostErr: Label 'EasyPost error %1 (%2): %3', Comment = '%1 = HTTP status code, %2 = EasyPost error code, %3 = EasyPost error message';
    begin
        if not Response.ReadFrom(in_ResponseJson) then begin
            this.ErrorHelper.LogResponseError(in_ResponseJson);
            exit;
        end;
        if not Response.Get('error', Token) or not Token.IsObject() then begin
            this.ErrorHelper.LogResponseError(in_ResponseJson);
            exit;
        end;

        ErrorObject := Token.AsObject();
        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(EasyPostErr, in_HttpStatusCode, this.GetText(ErrorObject, 'code'), this.GetText(ErrorObject, 'message')));
        if this.GetArray(ErrorObject, 'errors', Errors) then
            this.LogErrorItems(Errors);
    end;

    local procedure LogErrorItems(in_Items: JsonArray)
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Token: JsonToken;
        Prefix: Text;
    begin
        foreach Token in in_Items do
            if Token.IsObject() then begin
                Prefix := this.GetText(Token.AsObject(), 'field') + this.GetText(Token.AsObject(), 'carrier');
                if Prefix <> '' then
                    Prefix += ': ';
                ErrorMessageMgt.LogSimpleErrorMessage(Prefix + this.GetText(Token.AsObject(), 'message'));
            end else
                if Token.IsValue() then
                    ErrorMessageMgt.LogSimpleErrorMessage(Token.AsValue().AsText());
    end;

    local procedure GetText(in_Object: JsonObject; in_Path: Text): Text
    var
        Token: JsonToken;
        Result: Text;
    begin
        if not in_Object.SelectToken(in_Path, Token) then
            exit('');
        if not Token.IsValue() then begin
            Token.WriteTo(Result);
            exit(Result);
        end;
        if Token.AsValue().IsNull() then
            exit('');
        exit(Token.AsValue().AsText());
    end;

    local procedure GetDecimal(in_Object: JsonObject; in_Path: Text) Result: Decimal
    begin
        if not Evaluate(Result, this.GetText(in_Object, in_Path), 9) then
            Result := 0;
    end;

    local procedure GetInteger(in_Object: JsonObject; in_Path: Text) Result: Integer
    begin
        if not Evaluate(Result, this.GetText(in_Object, in_Path), 9) then
            Result := 0;
    end;

    local procedure GetDateTime(in_Object: JsonObject; in_Path: Text) Result: DateTime
    begin
        if not Evaluate(Result, this.GetText(in_Object, in_Path), 9) then
            Result := 0DT;
    end;

    local procedure GetBoolean(in_Object: JsonObject; in_Path: Text): Boolean
    begin
        exit(LowerCase(this.GetText(in_Object, in_Path)) = 'true');
    end;

    local procedure GetArray(in_Object: JsonObject; in_Path: Text; var out_Array: JsonArray): Boolean
    var
        Token: JsonToken;
    begin
        if not in_Object.SelectToken(in_Path, Token) then
            exit(false);
        if not Token.IsArray() then
            exit(false);
        out_Array := Token.AsArray();
        exit(true);
    end;
}
