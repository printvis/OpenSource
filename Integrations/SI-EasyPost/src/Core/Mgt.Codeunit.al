namespace PrintVis.ShippingIntegration.EasyPost.Core;

using System.Utilities;
using Microsoft.Inventory.Location;
using Microsoft.Foundation.Shipping;
using PrintVis.ShippingIntegration.EasyPost.API;
using PrintVis.ShippingIntegration.EasyPost.Configuration;

codeunit 80511 "SIEP Mgt."
{
    var
        ErrorHelper: Codeunit "PVS Error Logging Management";
        Tracing: Codeunit "PVS Shipping Integration Trc.";
        EasyPostAPIClient: codeunit "SIEP API Client";
        RequestBuilder: codeunit "SIEP Request Builder";
        ResponseHandler: codeunit "SIEP Resp. Handler";
        Validator: Codeunit "SIEP Validator";

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_ShippingSetup: Record "PVS Shipping Setup") Result: Boolean
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(out_ShippingSetup);
        Result := this.VerifyAddress(in_Action, RecRef);
        RecRef.SetTable(out_ShippingSetup);
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_SenderAddress: Record "PVS Sender Address") Result: Boolean
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(out_SenderAddress);
        Result := this.VerifyAddress(in_Action, RecRef);
        RecRef.SetTable(out_SenderAddress);
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_Location: Record "Location") Result: Boolean
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(out_Location);
        Result := this.VerifyAddress(in_Action, RecRef);
        RecRef.SetTable(out_Location);
    end;

    procedure VerifyAddress(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment") Result: Boolean
    var
        RecRef: RecordRef;
    begin
        RecRef.GetTable(out_Shipment);
        Result := this.VerifyAddress(in_Action, RecRef);
        RecRef.SetTable(out_Shipment);
    end;

    local procedure VerifyAddress(in_Action: enum "PVS Shipping Action"; var out_RecRef: RecordRef): Boolean
    var
        ResponseJson: Text;
    begin
        if this.CallApi(in_Action, 'POST', 'addresses', this.ToText(this.RequestBuilder.CreateVerifyAddressObject(out_RecRef)), ResponseJson) then
            this.ResponseHandler.ProcessVerifyAddress(out_RecRef, ResponseJson);
        exit(this.NoErrors());
    end;

    procedure CreateOrder(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        EasyPostSetup: Record "SIEP Setup";
        ResponseJson: Text;
    begin
        EasyPostSetup.Get();

        this.Validator.CreateOrderValidate(out_Shipment);
        if not this.NoErrors() then
            exit(false);

        if this.CallApi(in_Action, 'POST', 'orders', this.ToText(this.RequestBuilder.CreateCreateOrderObject(out_Shipment, EasyPostSetup."Label Size", EasyPostSetup."Label Type")), ResponseJson) then
            this.ResponseHandler.ProcessCreateOrderResponse(out_Shipment, ResponseJson);
        exit(this.NoErrors());
    end;

    procedure BuyOrder(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        EasyPostSetup: Record "SIEP Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        NotCreatedErr: Label 'Create the shipment in EasyPost before buying it.';
        ResponseJson: Text;
    begin
        if (out_Shipment."Shipment Status" <> out_Shipment."Shipment Status"::"Shipment Created") or (out_Shipment."Shipment Reference No." = '') then begin
            ErrorMessageMgt.LogSimpleErrorMessage(NotCreatedErr);
            exit(false);
        end;

        EasyPostSetup.Get();
        if not this.CallApi(in_Action, 'POST', StrSubstNo('orders/%1/buy', out_Shipment."Shipment Reference No."), this.ToText(this.RequestBuilder.CreateBuyOrderBody(out_Shipment)), ResponseJson) then
            exit(false);

        this.ResponseHandler.ProcessBuyOrderResponse(out_Shipment, EasyPostSetup."Label Type", ResponseJson);
        Commit();
        this.DownloadLabels(in_Action, out_Shipment, EasyPostSetup."Label Type");
        exit(this.NoErrors());
    end;

    procedure FetchRates(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        NotCreatedErr: Label 'Create the shipment in EasyPost before fetching rates.';
        ResponseJson: Text;
    begin
        if (out_Shipment."Shipment Status" <> out_Shipment."Shipment Status"::"Shipment Created") or (out_Shipment."Shipment Reference No." = '') then begin
            ErrorMessageMgt.LogSimpleErrorMessage(NotCreatedErr);
            exit(false);
        end;

        if this.CallApi(in_Action, 'GET', StrSubstNo('orders/%1', out_Shipment."Shipment Reference No."), '', ResponseJson) then
            this.ResponseHandler.ProcessFetchRatesResponse(out_Shipment, ResponseJson);
        exit(this.NoErrors());
    end;

    procedure FetchLabels(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        EasyPostSetup: Record "SIEP Setup";
        ErrorMessageMgt: Codeunit "Error Message Management";
        NotBoughtErr: Label 'Buy the shipment before fetching labels.';
        ResponseJson: Text;
    begin
        if in_Action = in_Action::"Create Shipment" then
            exit(true);

        if out_Shipment."Shipment Status" <> out_Shipment."Shipment Status"::"SIEP Courier Booked" then begin
            ErrorMessageMgt.LogSimpleErrorMessage(NotBoughtErr);
            exit(false);
        end;

        EasyPostSetup.Get();
        if this.CallApi(in_Action, 'GET', StrSubstNo('orders/%1', out_Shipment."Shipment Reference No."), '', ResponseJson) then
            if this.ResponseHandler.ProcessOrderLabels(out_Shipment, EasyPostSetup."Label Type", ResponseJson) then
                this.DownloadLabels(in_Action, out_Shipment, EasyPostSetup."Label Type");
        exit(this.NoErrors());
    end;

    local procedure DownloadLabels(in_Action: enum "PVS Shipping Action"; in_Shipment: Record "PVS Job Shipment"; in_LabelType: Enum "PVS Label Type")
    var
        JobShipmentLabel: Record "PVS Job Shipment Label";
        ErrorMessageMgt: Codeunit "Error Message Management";
        HttpResponseMessage: HttpResponseMessage;
        LabelInStream: InStream;
        ShipmentObject: JsonObject;
        NoLabelUrlErr: Label 'EasyPost returned no label for shipment %1.', Comment = '%1 = EasyPost shipment ID';
        LabelOutStream: OutStream;
        LabelUrl, ResponseJson : Text;
    begin
        JobShipmentLabel.SetRange("Source Record ID", in_Shipment.RecordId);
        JobShipmentLabel.SetFilter("SIEP Shipment ID", '<>%1', '');
        if JobShipmentLabel.FindSet(true) then
            repeat
                LabelUrl := JobShipmentLabel."SIEP Label Url";
                if LabelUrl = '' then
                    if this.CallApi(in_Action, 'GET', StrSubstNo('shipments/%1/label?file_format=%2', JobShipmentLabel."SIEP Shipment ID", this.RequestBuilder.GetLabelFormat(in_LabelType)), '', ResponseJson) then
                        if ShipmentObject.ReadFrom(ResponseJson) then
                            LabelUrl := this.ResponseHandler.GetLabelUrl(ShipmentObject, in_LabelType);

                if LabelUrl = '' then
                    ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(NoLabelUrlErr, JobShipmentLabel."SIEP Shipment ID"))
                else
                    if this.EasyPostAPIClient.DownloadFile(LabelUrl, HttpResponseMessage) then begin
                        HttpResponseMessage.Content().ReadAs(LabelInStream);
                        JobShipmentLabel."Label Base64".CreateOutStream(LabelOutStream);
                        CopyStream(LabelOutStream, LabelInStream);
                        JobShipmentLabel."SIEP Label Url" := CopyStr(LabelUrl, 1, MaxStrLen(JobShipmentLabel."SIEP Label Url"));
                        JobShipmentLabel.Modify();
                    end else
                        this.ErrorHelper.LogHttpClientError(HttpResponseMessage);
            until JobShipmentLabel.Next() = 0;
    end;

    procedure RefundShipment(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        RefundNotAcceptedErr: Label 'EasyPost refund for shipment %1 returned status %2.', Comment = '%1 = EasyPost shipment ID, %2 = EasyPost refund status';
        RefundStatus, ResponseJson, ShipmentId : Text;
    begin
        if out_Shipment."Shipment Status" = out_Shipment."Shipment Status"::"SIEP Courier Booked" then begin
            if not this.CallApi(in_Action, 'GET', StrSubstNo('orders/%1', out_Shipment."Shipment Reference No."), '', ResponseJson) then
                exit(false);

            foreach ShipmentId in this.ResponseHandler.GetShipmentIdsToRefund(ResponseJson) do
                if this.CallApi(in_Action, 'POST', StrSubstNo('shipments/%1/refund', ShipmentId), '', ResponseJson) then begin
                    RefundStatus := this.ResponseHandler.GetRefundStatus(ResponseJson);
                    if not (RefundStatus in ['submitted', 'refunded']) then
                        ErrorMessageMgt.LogSimpleErrorMessage(StrSubstNo(RefundNotAcceptedErr, ShipmentId, RefundStatus));
                end;

            if not this.NoErrors() then
                exit(false);
        end;

        this.ResponseHandler.ProcessCancelShipmentResponse(out_Shipment);
        exit(true);
    end;

    local procedure CallApi(in_Action: enum "PVS Shipping Action"; in_Method: Text; in_Resource: Text; in_RequestJson: Text; var out_ResponseJson: Text): Boolean
    var
        IsSent: Boolean;
        HttpResponseMessage: HttpResponseMessage;
    begin
        this.Tracing.StartTrace();
        IsSent := this.EasyPostAPIClient.SendRequest(in_Method, in_Resource, in_RequestJson, HttpResponseMessage);
        this.Tracing.Log('', in_Action, in_RequestJson, IsSent);
        if not IsSent then begin
            this.ErrorHelper.LogHttpClientError(HttpResponseMessage);
            this.Tracing.EndTrace();
            exit(false);
        end;

        HttpResponseMessage.Content().ReadAs(out_ResponseJson);
        this.Tracing.Log('', in_Action, out_ResponseJson, HttpResponseMessage.IsSuccessStatusCode());
        this.Tracing.EndTrace();

        if not HttpResponseMessage.IsSuccessStatusCode() then
            this.ResponseHandler.LogErrorResponse(HttpResponseMessage.HttpStatusCode(), out_ResponseJson);
        exit(HttpResponseMessage.IsSuccessStatusCode());
    end;

    local procedure ToText(in_Json: JsonObject) Result: Text
    begin
        in_Json.WriteTo(Result);
    end;

    local procedure NoErrors(): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
    begin
        exit(ErrorMessageMgt.GetLastErrorID() = 0);
    end;

    procedure FetchShipmentStatus(
        in_Action: enum "PVS Shipping Action";
        var out_Shipment: Record "PVS Job Shipment"): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        NoTrackingUrlErr: Label 'No tracking URL found for shipment';
    begin
        out_Shipment.TestField("Shipment Status", Enum::"PVS Shipment Status"::"SIEP Courier Booked");
        if (out_Shipment."Tracking Url" <> '') then begin
            Hyperlink(out_Shipment."Tracking URL");
            exit(true);
        end;

        ErrorMessageMgt.LogSimpleErrorMessage(NoTrackingUrlErr);
        exit(false);
    end;

    procedure ActivateErrorHandlingFor(var out_ErrorMessageMgt: codeunit "Error Message Management";
        var out_ErrorMessageHandler: Codeunit "Error Message Handler";
        var out_ErrorContextElement: Codeunit "Error Context Element";
        in_SourceRecordId: RecordId)
    begin
        out_ErrorMessageMgt.Activate(out_ErrorMessageHandler);
        out_ErrorMessageMgt.PushContext(out_ErrorContextElement, in_SourceRecordId, 0, '');
    end;

    procedure IsEasyPost(in_ShippingAgentCode: Code[10]): Boolean
    var
        ShippingAgent: Record "Shipping Agent";
    begin
        if ShippingAgent.Get(in_ShippingAgentCode) then
            exit(ShippingAgent."PVS Shipping Integration" = Enum::"PVS Shipping Integration"::"SIEP EasyPost");

        exit(false);
    end;

    procedure OpenShipmentRates(var out_Shipment: Record "PVS Job Shipment"; in_ApplyServiceCodeFilter: Boolean)
    var
        JobShipmentRate: Record "PVS Job Shipment Rate";
        JobShipmentRates: Page "PVS Job Shipment Rates";
    begin
        if (out_Shipment."Shipping Agent Code" <> '') then
            JobShipmentRate.SetRange("Shipping Agent Code", out_Shipment."Shipping Agent Code");
        if in_ApplyServiceCodeFilter and (out_Shipment."Shipping Agent Service Code" <> '') then
            JobShipmentRate.SetRange("Shipping Agent Service Code", out_Shipment."Shipping Agent Service Code");

        JobShipmentRate.SetRange("Source Record ID", out_Shipment.RecordId);

        Clear(JobShipmentRates);
        JobShipmentRates.SetTableView(JobShipmentRate);
        JobShipmentRates.LookupMode(true);
        if JobShipmentRates.RunModal() = Action::LookupOK then begin
            JobShipmentRates.GetRecord(JobShipmentRate);

            if (out_Shipment."Shipping Agent Code" <> JobShipmentRate."Shipping Agent Code") then
                out_Shipment.Validate("Shipping Agent Code", JobShipmentRate."Shipping Agent Code");
            if (out_Shipment."Shipping Agent Service Code" <> JobShipmentRate."Shipping Agent Service Code") then
                out_Shipment.Validate("Shipping Agent Service Code", JobShipmentRate."Shipping Agent Service Code");
            out_Shipment."SIEP Rate Id" := JobShipmentRate."SIEP Rate Id";
            out_Shipment."Cost Amount" := JobShipmentRate.Rate;
            out_Shipment.Modify();
        end;
    end;

    procedure IsEnabled(): Boolean
    var
        EasyPostSetup: Record "SIEP Setup";
    begin
        exit(EasyPostSetup.IsEnabled());
    end;
}
