namespace PrintVis.OpenSource.NShift.Ship;
using PrintVis.OpenSource.NShift.Ship.API;

using PrintVis.OpenSource.NShift.Ship.Setup;
using System.Utilities;
using Microsoft.Foundation.Shipping;

codeunit 80539 "SINS Ship Shpt. Mgt."
{
    Access = Internal;

    var
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        ApiClient: Codeunit "SINS Ship API Client";
        RequestBuilder: Codeunit "SINS Ship Req. Builder";
        ResponseHandler: Codeunit "SINS Ship Resp. Handler";
        Validation: Codeunit "SINS Ship Validation";
        ShipmentTagMissingErr: Label 'The shipment has no nShift Shipment Tag, so it cannot be cancelled in nShift.';

    procedure CreateShipment(in_Action: Enum "PVS Shipping Action"; in_IsBatch: Boolean; var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin

        ShipSetup.Get();

        this.Validation.ValidateShipmentCreation(out_Shipment);

        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        RequestJson := this.RequestBuilder.CreateRequestBody(
            this.RequestBuilder.CreateShipmentObject(out_Shipment),
            this.RequestBuilder.CreateOptionsObject(ShipSetup));

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCreateShipment(RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessCreateShipmentResponse(out_Shipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CreateShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        ShipSetup.Get();

        this.Validation.ValidateShipmentCreation(out_CombinedShipment);

        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        RequestJson := this.RequestBuilder.CreateRequestBody(
            this.RequestBuilder.CreateShipmentObject(out_CombinedShipment),
            this.RequestBuilder.CreateOptionsObject(ShipSetup));

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCreateShipment(RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessCreateShipmentResponse(out_CombinedShipment, out_CombinedShipmentLine, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        if out_Shipment."SINS Shipment Tag" = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(this.ShipmentTagMissingErr);
            exit(false);
        end;

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCancelShipment(out_Shipment."SINS Shipment Tag", HttpResponseMessage);

        Tracing.Log('', in_Action, StrSubstNo('%1: %2', out_Shipment.FieldCaption("SINS Shipment Tag"), out_Shipment."SINS Shipment Tag"), IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessCancelShipmentResponse(out_Shipment)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        if out_CombinedShipment."SINS Shipment Tag" = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(this.ShipmentTagMissingErr);
            exit(false);
        end;

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCancelShipment(out_CombinedShipment."SINS Shipment Tag", HttpResponseMessage);

        Tracing.Log('', in_Action, StrSubstNo('%1: %2', out_CombinedShipment.FieldCaption("SINS Shipment Tag"), out_CombinedShipment."SINS Shipment Tag"), IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessCancelShipmentResponse(out_CombinedShipment, out_CombinedShipmentLine)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchLabels(in_Action: Enum "PVS Shipping Action"; in_SourceRecordID: RecordId; in_ShipmentId: Text): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ShipmentIdMissingErr: Label 'The shipment has no nShift Shipment Id. Cancel the shipment and create it again.';
        RequestJson,
        ResponseJson : Text;
    begin
        if in_ShipmentId = '' then begin
            ErrorMessageMgt.LogSimpleErrorMessage(ShipmentIdMissingErr);
            exit(false);
        end;

        ShipSetup.Get();

        RequestJson := this.RequestBuilder.CreateLabelReprintBody(in_ShipmentId, ShipSetup);

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestLabelReprint(RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessFetchLabelsResponse(in_SourceRecordID, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchShipmentStatus(in_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        if (in_Shipment."Tracking Url" <> '') then begin
            Hyperlink(in_Shipment."Tracking Url");
            exit(true);
        end;

        exit(false);
    end;

    procedure FetchShipmentStatus(in_CombinedShipment: Record "PVS Combined Shipment Header"): Boolean
    begin
        if (in_CombinedShipment."Tracking Url" <> '') then begin
            Hyperlink(in_CombinedShipment."Tracking Url");
            exit(true);
        end;

        exit(false);
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var in_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        ShipSetup.Get();

        this.Validation.ValidateShipmentCreation(in_Shipment);

        if ErrorMessageMgt.GetLastErrorID() <> 0 then
            exit(false);

        RequestJson := this.RequestBuilder.CreateRequestBody(
            this.RequestBuilder.CreateShipmentObject(in_Shipment),
            this.RequestBuilder.CreateOptionsObject(ShipSetup));

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestShipmentPrices(RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessFetchShippingRatesResponse(in_Shipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchShippingRates(
        in_Action: Enum "PVS Shipping Action";
        in_IsBatch: Boolean;
        var in_CombinedShipment: Record "PVS Combined Shipment Header"): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        ShipSetup.Get();

        // this.Validation.ValidateShipmentCreation(in_CombinedShipment);

        RequestJson := this.RequestBuilder.CreateRequestBody(this.RequestBuilder.CreateShipmentObject(in_CombinedShipment),
            this.RequestBuilder.CreateOptionsObject(ShipSetup));

        Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestShipmentPrices(RequestJson, HttpResponseMessage);

        Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessFetchShippingRatesResponse(in_CombinedShipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure IsEnabled(): Boolean
    var
        ShipSetup: Record "SINS Ship Setup";
    begin
        exit(ShipSetup.IsEnabled());
    end;

    procedure IsShip(in_ShippingAgentCode: Code[10]): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if ShippingAgent.Get(in_ShippingAgentCode) then
            exit(ShippingAgent."PVS Shipping Integration" = Enum::"PVS Shipping Integration"::"SINS nShift Ship");
    end;
}
