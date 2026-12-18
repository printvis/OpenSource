namespace PrintVis.ShippingIntegration.Shipmondo;

using PrintVis.ShippingIntegration.Shipmondo.API;
using Microsoft.Foundation.Shipping;
using System.Utilities;
using PrintVis.ShippingIntegration.Shipmondo.Configuration;

codeunit 80551 "SISM Mgt"
{
    Access = Internal;

    var
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        ShippingIntegrationUtil: Codeunit "PVS Shipping Integration Util";
        ApiClient: Codeunit "SISM API Client";
        RequestBuilder: Codeunit "SISM Req. Builder";
        ResponseHandler: Codeunit "SISM Resp. Handler";

    procedure CreateShipmentQuote(
        in_Action: enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        ShippingIntegration: Codeunit "PVS Shipping Integration";
        Validation: Codeunit "SISM Validation";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        Requests: List of [Text];
        Responses: List of [Text];
        RequestJson,
        ResponseJson : Text;
    begin
        if not Validation.ValidateShipmentCreation(out_JobShipment) then
            exit(false);

        this.RequestBuilder.CreateShipmentQuoteObject(out_JobShipment).WriteTo(RequestJson);
        Requests.Add(RequestJson);

        this.Tracing.StartTrace();

        foreach RequestJson in Requests do
            if (RequestJson <> '') then begin
                IsRequestSuccessful := this.ApiClient.RequestCreateShipmentQuote(RequestJson, HttpResponseMessage);

                this.Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

                if IsRequestSuccessful then begin
                    if HttpResponseMessage.IsSuccessStatusCode() then begin
                        HttpResponseMessage.Content().ReadAs(ResponseJson);
                        Responses.Add(ResponseJson);
                    end else
                        this.ErrorLoggingMgmt.LogResponseError(ResponseJson);

                    this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
                end else
                    this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);
            end;

        this.Tracing.EndTrace();

        if Responses.Count() > 0 then
            this.ResponseHandler.ProcessCreateShipmentQuoteResponse(out_JobShipment, Responses);

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CreateShipment(
        in_Action: enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        ShippingIntegration: Codeunit "PVS Shipping Integration";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        this.RequestBuilder.CreateShipmentObject(out_JobShipment).WriteTo(RequestJson);

        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCreateShipment(RequestJson, HttpResponseMessage);

        this.Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode() then
                this.ResponseHandler.ProcessCreateShipmentResponse(out_JobShipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure CancelShipment(
        in_Action: Enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        out_JobShipment.TestField("Shipment Status", enum::"PVS Shipment Status"::"Shipment Created");
        out_JobShipment.TestField("Shipment Reference No.");

        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestCancelShipment(out_JobShipment."Shipment Reference No.", HttpResponseMessage);

        this.Tracing.Log('', in_Action, out_JobShipment."Shipment Reference No.", IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessCancelShipmentResponse(out_JobShipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure RetrieveLabels(
        in_Action: Enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ShipmondoSetup: Record "SISM Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        ShipmondoSetup.Get();

        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestRetrieveLabels(out_JobShipment."Shipment Reference No.",
            ShipmondoSetup."Label Format",
            ShipmondoSetup."Scale By",
            ShipmondoSetup."Scale Size",
            HttpResponseMessage);

        this.Tracing.Log('', in_Action, out_JobShipment."Shipment Reference No.", IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessRetrieveLabelsResponse(out_JobShipment, ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure RetrieveShipmentStatus(
        in_Action: Enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment"): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
        ShipmondoSetup: Record "SISM Setup";
        TrackingUrl: Text;
    begin
        ShipmondoSetup.Get();
        ShipmondoSetup.TestField("Shipment Tracking Url");
        out_JobShipment.TestField("Track and Trace No.");

        ShippingAgent.Get(out_JobShipment."Shipping Agent Code");
        ShippingAgent.TestField("PVS External ID");

        TrackingUrl := StrSubstNo('%1/%2/%3',
         ShipmondoSetup."Shipment Tracking Url",
         Format(ShippingAgent."PVS External ID").ToLower(),
         out_JobShipment."Track and Trace No.");

        Hyperlink(TrackingUrl);

        exit(true);
    end;

    procedure IsEnabled(): Boolean
    var
        ShipmondoSetup: Record "SISM Setup";
    begin
        exit(ShipmondoSetup.Get() and ShipmondoSetup.Enabled);
    end;

    procedure IsShipmondo(in_ShippingAgentCode: Code[10]): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if not ShippingAgent.Get(in_ShippingAgentCode) then
            exit(false);

        exit(ShippingAgent."PVS Shipping Integration" = Enum::"PVS Shipping Integration"::"SISM Shipmondo");
    end;

    procedure PrintJob(
        in_Action: enum "PVS Shipping Action";
        in_JobShipment: Record "PVS Job Shipment";
        in_DocumentType: Text): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        RequestJson,
        ResponseJson : Text;
    begin
        in_JobShipment.TestField("Shipment Reference No.");
        in_JobShipment.TestField("SISM Printer Name");

        this.RequestBuilder.RequestPrintJob(in_JobShipment, in_DocumentType).WriteTo(RequestJson);

        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestPrintJob(RequestJson, HttpResponseMessage);

        this.Tracing.Log('', in_Action, RequestJson, IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessPrintJobResponse(ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchPickupPoints(
        in_Action: Enum "PVS Shipping Action";
        var out_JobShipment: Record "PVS Job Shipment";
        var out_PickupPoints: Record "PVS Pickup Point"): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        ShippingAgent.Get(out_JobShipment."Shipping Agent Code");
        ShippingAgent.TestField(ShippingAgent."PVS External ID");

        exit(this.FetchPickupPoints(
            in_Action,
            ShippingAgent."PVS External ID",
            out_JobShipment."Country/Region Code",
            out_JobShipment."Post Code",
            out_JobShipment."Address",
            out_PickupPoints));
    end;

    local procedure FetchPickupPoints(
        in_Action: Enum "PVS Shipping Action";
        in_ServiceCode: Text;
        in_CountryCode: Code[10];
        in_PostCode: Code[20];
        in_Address: Text;
        var out_PickupPoints: Record "PVS Pickup Point"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        out_PickupPoints.Reset();
        out_PickupPoints.DeleteAll();

        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestFetchPickupPoints(in_ServiceCode, in_CountryCode, in_PostCode, in_Address, HttpResponseMessage);

        this.Tracing.Log('', in_Action, '', IsRequestSuccessful);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', in_Action, ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessFetchPickupPointsResponse(ResponseJson, out_PickupPoints)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure GetPrinters(): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        IsRequestSuccessful: Boolean;
        HttpResponseMessage: HttpResponseMessage;
        ResponseJson: Text;
    begin
        this.Tracing.StartTrace();

        IsRequestSuccessful := this.ApiClient.RequestGetPrinters(HttpResponseMessage);

        if IsRequestSuccessful then begin
            HttpResponseMessage.Content().ReadAs(ResponseJson);
            this.Tracing.Log('', Enum::"PVS Shipping Action"::"SISM Get Printers", ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
            if HttpResponseMessage.IsSuccessStatusCode then
                this.ResponseHandler.ProcessGetPrintersResponse(ResponseJson)
            else
                this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        end else
            this.ErrorLoggingMgmt.LogHttpClientError(HttpResponseMessage);

        this.Tracing.EndTrace();

        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure ActivateErrorHandlingFor(
        var out_ErrorMessageMgt: codeunit "Error Message Management";
        var out_ErrorMessageHandler: Codeunit "Error Message Handler";
        var out_ErrorContextElement: Codeunit "Error Context Element";
        in_SourceRecordId: RecordId)
    begin
        out_ErrorMessageMgt.Activate(out_ErrorMessageHandler);
        out_ErrorMessageMgt.PushContext(out_ErrorContextElement, in_SourceRecordId, 0, '');
    end;
}
