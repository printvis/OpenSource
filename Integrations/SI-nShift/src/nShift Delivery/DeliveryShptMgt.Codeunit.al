namespace PrintVis.OpenSource.NShift.Delivery;

using PrintVis.OpenSource.NShift.Delivery.API;
using PrintVis.OpenSource.NShift.Delivery.Setup;
using System.Utilities;
using Microsoft.Foundation.Shipping;

codeunit 80545 "SINS Delivery Shpt. Mgt."
{
    Access = Internal;

    var
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        ApiClient: Codeunit "SINS Delivery API Client";
        RequestBuilder: Codeunit "SINS Delivery Req. Builder";
        ResponseHandler: Codeunit "SINS Delivery Resp. Handler";
        Validation: Codeunit "SINS Delivery Validation";
        CancelShipmentIdMissingErr: Label 'The shipment has no nShift Shipment Id, so it cannot be cancelled in nShift.';
        NoRateReturnedErr: Label 'nShift Delivery returned no price for the shipment.';
        NoShipmentIdReturnedErr: Label 'nShift Delivery returned no Shipment Id for the shipment.';

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        this.Validation.ValidateShipmentCreation(out_Shipment);

        if ErrorMessageMgt.GetLastErrorID() = 0 then begin
            this.RequestBuilder.CreateShipmentObject(out_Shipment, false).WriteTo(RequestJson);

            Tracing.StartTrace();

            IsRequestSuccessful := this.ApiClient.RequestCreateShipment(RequestJson, HttpResponseMessage);

            Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

            if IsRequestSuccessful then begin
                HttpResponseMessage.Content().ReadAs(ResponseJson);
                Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
                if HttpResponseMessage.IsSuccessStatusCode() then begin
                    if not this.ResponseHandler.ProcessCreateShipmentResponse(out_Shipment, ResponseJson) then
                        ErrorMessageMgt.LogSimpleErrorMessage(this.NoShipmentIdReturnedErr);
                end else
                    this.ResponseHandler.LogErrorResponse(ResponseJson);
            end else
                this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

            Tracing.EndTrace();
        end;

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipmentHeader: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        this.Validation.ValidateShipmentCreation(out_CombinedShipmentHeader);

        if ErrorMessageMgt.GetLastErrorID() = 0 then begin
            this.RequestBuilder.CreateShipmentObject(out_CombinedShipmentHeader, false).WriteTo(RequestJson);

            Tracing.StartTrace();

            IsRequestSuccessful := this.ApiClient.RequestCreateShipment(RequestJson, HttpResponseMessage);

            Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

            if IsRequestSuccessful then begin
                HttpResponseMessage.Content().ReadAs(ResponseJson);
                Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
                if HttpResponseMessage.IsSuccessStatusCode() then begin
                    if not this.ResponseHandler.ProcessCreateShipmentResponse(out_CombinedShipmentHeader, out_CombinedShipmentLine, ResponseJson) then
                        ErrorMessageMgt.LogSimpleErrorMessage(this.NoShipmentIdReturnedErr);
                end else
                    this.ResponseHandler.LogErrorResponse(ResponseJson);
            end else
                this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

            Tracing.EndTrace();
        end;

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        this.Validation.ValidateSetup();
        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        if out_Shipment."Shipment Id" = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(this.CancelShipmentIdMissingErr);
            exit(false);
        end;

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCancelShipment(out_Shipment."Shipment Id", HttpResponseMessage);

        Tracing.Log('', in_Action, StrSubstNo('%1: %2', out_Shipment.FieldCaption("Shipment Id"), out_Shipment."Shipment Id"), IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessCancelShipmentResponse(out_Shipment)
            else
                this.ResponseHandler.LogErrorResponse(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        this.Validation.ValidateSetup();
        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        if out_CombinedShipment."Shipment Id" = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(this.CancelShipmentIdMissingErr);
            exit(false);
        end;

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCancelShipment(out_CombinedShipment."Shipment Id", HttpResponseMessage);

        Tracing.Log('', in_Action, StrSubstNo('%1: %2', out_CombinedShipment.FieldCaption("Shipment Id"), out_CombinedShipment."Shipment Id"), IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessCancelShipmentResponse(out_CombinedShipment, out_CombinedShipmentLine)
            else
                this.ResponseHandler.LogErrorResponse(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchLabels(in_Action: Enum "PVS Shipping Action"; in_SourceRecordID: RecordId; in_ShipmentId: Text): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        NoLabelsReturnedErr: Label 'nShift Delivery returned no PDF labels for the shipment.';
        ShipmentIdMissingErr: Label 'The shipment has no nShift Shipment Id. Cancel the shipment and create it again.';
        RequestJson,
        ResponseJson : Text;
    begin
        this.Validation.ValidateSetup();
        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        if in_ShipmentId = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(ShipmentIdMissingErr);
            exit(false);
        end;

        this.RequestBuilder.CreatePrintConfigObject().WriteTo(RequestJson);

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestShipmentPrints(in_ShipmentId, RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then begin
                if not this.ResponseHandler.ProcessFetchLabelsResponse(in_SourceRecordID, ResponseJson) then
                    ErrorMessageMgt.LogSimpleErrorMessage(NoLabelsReturnedErr);
            end else
                this.ResponseHandler.LogErrorResponse(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchShipmentStatus(
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        TrackingUrl: Text;
    begin
        if not this.TryGetTrackingUrl(this.RequestBuilder.GetSenderReference(out_Shipment), TrackingUrl) then
            exit(false);

        if out_Shipment."Tracking Url" <> CopyStr(TrackingUrl, 1, MaxStrLen(out_Shipment."Tracking Url")) then begin
            out_Shipment."Tracking Url" := CopyStr(TrackingUrl, 1, MaxStrLen(out_Shipment."Tracking Url"));
            out_Shipment.Modify();
        end;

        this.OpenTrackingPage(in_IsBatch, TrackingUrl);
        exit(true);
    end;

    procedure FetchShipmentStatus(var out_CombinedShipment: Record "PVS Combined Shipment Header"): Boolean
    var
        TrackingUrl: Text;
    begin
        if not this.TryGetTrackingUrl(this.RequestBuilder.GetSenderReference(out_CombinedShipment), TrackingUrl) then
            exit(false);

        if out_CombinedShipment."Tracking Url" <> CopyStr(TrackingUrl, 1, MaxStrLen(out_CombinedShipment."Tracking Url")) then begin
            out_CombinedShipment."Tracking Url" := CopyStr(TrackingUrl, 1, MaxStrLen(out_CombinedShipment."Tracking Url"));
            out_CombinedShipment.Modify();
        end;

        this.OpenTrackingPage(false, TrackingUrl);
        exit(true);
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        var in_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        this.Validation.ValidateShipmentCreation(in_Shipment);

        if ErrorMessageMgt.GetLastErrorID() = 0 then begin
            this.RequestBuilder.CreateShipmentObject(in_Shipment, true).WriteTo(RequestJson);

            Tracing.StartTrace();

            IsRequestSuccessful := this.ApiClient.RequestShipmentPrices(RequestJson, HttpResponseMessage);

            Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

            if IsRequestSuccessful then begin
                HttpResponseMessage.Content().ReadAs(ResponseJson);
                Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
                if HttpResponseMessage.IsSuccessStatusCode() then begin
                    if not this.ResponseHandler.ProcessFetchShippingRatesResponse(in_Shipment, ResponseJson) then
                        ErrorMessageMgt.LogSimpleErrorMessage(this.NoRateReturnedErr);
                end else
                    this.ResponseHandler.LogErrorResponse(ResponseJson);
            end else
                this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

            Tracing.EndTrace();
        end;

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        var out_CombinedShipment: Record "PVS Combined Shipment Header"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        this.Validation.ValidateShipmentCreation(out_CombinedShipment);

        if ErrorMessageMgt.GetLastErrorID() = 0 then begin
            this.RequestBuilder.CreateShipmentObject(out_CombinedShipment, true).WriteTo(RequestJson);

            Tracing.StartTrace();

            IsRequestSuccessful := this.ApiClient.RequestShipmentPrices(RequestJson, HttpResponseMessage);

            Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

            if IsRequestSuccessful then begin
                HttpResponseMessage.Content().ReadAs(ResponseJson);
                Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
                if HttpResponseMessage.IsSuccessStatusCode() then begin
                    if not this.ResponseHandler.ProcessFetchShippingRatesResponse(out_CombinedShipment, ResponseJson) then
                        ErrorMessageMgt.LogSimpleErrorMessage(this.NoRateReturnedErr);
                end else
                    this.ResponseHandler.LogErrorResponse(ResponseJson);
            end else
                this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

            Tracing.EndTrace();
        end;

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    local procedure TryGetTrackingUrl(in_SenderReference: Text; var out_TrackingUrl: Text): Boolean
    var
        DeliverySetup: Record "SINS Delivery Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        SetupFieldNotSetErr: Label '%1 is not set in the nShift Delivery setup.', Comment = '%1 = Field caption';
        TrackingUrlHasQueryErr: Label '%1 in the nShift Delivery setup must not contain query parameters. The extension adds them.', Comment = '%1 = Tracking Url field caption';
    begin
        DeliverySetup.Get();
        if DeliverySetup."Shipment Tracking Url" = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(SetupFieldNotSetErr, DeliverySetup.FieldCaption("Shipment Tracking Url")));
            exit(false);
        end;

        if DeliverySetup.TrackingUrlHasQuery() then begin
            ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(TrackingUrlHasQueryErr, DeliverySetup.FieldCaption("Shipment Tracking Url")));
            exit(false);
        end;

        if DeliverySetup."User ID".Trim() = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(SetupFieldNotSetErr, DeliverySetup.FieldCaption("User ID")));
            exit(false);
        end;

        out_TrackingUrl := DeliverySetup.GetTrackingUrl(in_SenderReference);
        exit(true);
    end;

    local procedure OpenTrackingPage(in_IsBatch: Boolean; in_TrackingUrl: Text)
    begin
        if in_IsBatch or not GuiAllowed() then
            exit;

        Hyperlink(in_TrackingUrl);
    end;

    procedure IsEnabled(): Boolean
    var
        DeliverySetup: Record "SINS Delivery Setup";
    begin
        exit(DeliverySetup.IsEnabled());
    end;

    procedure IsDelivery(in_ShippingAgentCode: Code[10]): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if ShippingAgent.Get(in_ShippingAgentCode) then
            exit(ShippingAgent."PVS Shipping Integration" = Enum::"PVS Shipping Integration"::"SINS nShift Delivery");
    end;
}