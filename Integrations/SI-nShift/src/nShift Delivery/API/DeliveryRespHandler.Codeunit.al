namespace PrintVis.OpenSource.NShift.Delivery.API;

using PrintVis.OpenSource.NShift.Delivery.Setup;
using System.Text;
using System.Utilities;

codeunit 80544 "SINS Delivery Resp. Handler"
{
    Access = Internal;

    var
        RequestBuilder: Codeunit "SINS Delivery Req. Builder";

    procedure ProcessCreateShipmentResponse(var out_Shipment: Record "PVS Job Shipment"; in_ResponseJson: Text): Boolean
    var
        JsonMgt: Codeunit "JSON Management";
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        PrintsJson: Text;
        ShpId: Text;
        ShpNo: Text;
    begin
        JsonToken.ReadFrom(in_ResponseJson);
        JsonArray := JsonToken.AsArray();

        if not JsonArray.Get(0, JsonToken) then
            exit(false);

        JsonMgt.InitializeFromString(Format(JsonToken));

        ShpId := JsonMgt.GetValue('id');
        if ShpId = '' then
            exit(false);
        ShpNo := JsonMgt.GetValue('shipmentNo');

        PrintsJson := JsonMgt.GetValue('prints');
        if PrintsJson <> '' then
            this.ProcessFetchLabelsResponse(out_Shipment.RecordId, PrintsJson);

        this.UpdateShipment(out_Shipment, ShpId, ShpNo, out_Shipment."Order No.", this.RequestBuilder.GetSenderReference(out_Shipment));

        exit(true);
    end;

    procedure ProcessFetchLabelsResponse(in_SourceRecordID: RecordId; in_ResponseJson: Text): Boolean
    var
        JsonMgt, PrintJsonMgt : Codeunit "JSON Management";
        Index, LabelNo : Integer;
        PrintJson: Text;
    begin
        JsonMgt.InitializeCollection(in_ResponseJson);
        for Index := 0 to JsonMgt.GetCollectionCount() - 1 do begin
            JsonMgt.GetObjectFromCollectionByIndex(PrintJson, Index);
            PrintJsonMgt.InitializeFromString(PrintJson);
            if (PrintJsonMgt.GetValue('description') = 'Label') and (PrintJsonMgt.GetValue('type') = 'pdf') then begin
                LabelNo += 1;
                this.SaveShipmentLabel(in_SourceRecordID, PrintJsonMgt.GetValue('data'), LabelNo);
            end;
        end;

        exit(LabelNo > 0);
    end;

    local procedure SaveShipmentLabel(in_SourceRecordID: RecordID; in_LabelContent: Text; in_i: Integer)
    var
        ShipmentLabel: Record "PVS Job Shipment Label";
        Convert: Codeunit "Base64 Convert";
        LabelOutStream: OutStream;
    begin
        Clear(ShipmentLabel);
        ShipmentLabel."Source Record ID" := in_SourceRecordID;
        ShipmentLabel."Package No." := Format(in_i);
        ShipmentLabel."Label Base64".CreateOutStream(LabelOutStream);
        Convert.FromBase64(in_LabelContent, LabelOutStream);
        ShipmentLabel."Label Type" := Enum::"PVS Label Type"::PDF;
        ShipmentLabel.Insert();
    end;

    procedure ProcessCreateShipmentResponse(var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line";
        in_ResponseJson: Text): Boolean
    var
        Shipment: Record "PVS Job Shipment";
        JsonMgt: Codeunit "JSON Management";
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        PrintsJson: Text;
        ShpId: Text;
        ShpNo: Text;
    begin
        JsonToken.ReadFrom(in_ResponseJson);
        JsonArray := JsonToken.AsArray();

        if not JsonArray.Get(0, JsonToken) then
            exit(false);

        JsonMgt.InitializeFromString(Format(JsonToken));

        ShpId := JsonMgt.GetValue('id');
        if ShpId = '' then
            exit(false);
        ShpNo := JsonMgt.GetValue('shipmentNo');

        PrintsJson := JsonMgt.GetValue('prints');
        if PrintsJson <> '' then
            this.ProcessFetchLabelsResponse(out_CombinedShipment.RecordId, PrintsJson);

        if out_CombinedShipmentLine.FindSet() then
            repeat
                Shipment.Get(out_CombinedShipmentLine.ID, out_CombinedShipmentLine.Job, out_CombinedShipmentLine.Shipment);
                this.UpdateShipment(Shipment, ShpId, ShpNo, out_CombinedShipment."No.", this.RequestBuilder.GetSenderReference(out_CombinedShipment));
            until out_CombinedShipmentLine.Next() = 0;

        out_CombinedShipment."Shipment Status" := Enum::"PVS Shipment Status"::"Shipment Created";
        out_CombinedShipment."Shipment Id" := CopyStr(ShpId, 1, MaxStrLen(out_CombinedShipment."Shipment Id"));
        out_CombinedShipment."Shipment Reference No." := CopyStr(ShpNo, 1, MaxStrLen(out_CombinedShipment."Shipment Reference No."));
        out_CombinedShipment."Track and Trace No." := CopyStr(out_CombinedShipment."Shipment Reference No.", 1, MaxStrLen(out_CombinedShipment."Track and Trace No."));
        if (out_CombinedShipment."Track and Trace No." = '') then
            out_CombinedShipment."Track and Trace No." := out_CombinedShipment."No.";
        out_CombinedShipment."Tracking Url" := CopyStr(
            this.GetTrackingUrl(this.RequestBuilder.GetSenderReference(out_CombinedShipment)),
            1,
            MaxStrLen(out_CombinedShipment."Tracking Url"));
        out_CombinedShipment.Modify();

        exit(true);
    end;

    procedure ProcessCancelShipmentResponse(var out_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        out_Shipment."Shipment Status" := out_Shipment."Shipment Status"::Cancelled;
        out_Shipment."Shipment Id" := '';
        out_Shipment."Shipment Reference No." := '';
        out_Shipment."SINS Shipment Tag" := '';
        out_Shipment."Track and Trace No." := '';
        out_Shipment."Tracking Url" := '';
        out_Shipment.Modify();

        exit(true);
    end;

    procedure ProcessCancelShipmentResponse(var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    var
        Shipment: Record "PVS Job Shipment";
    begin
        if out_CombinedShipmentLine.FindSet() then
            repeat
                Shipment.Get(out_CombinedShipmentLine.ID, out_CombinedShipmentLine.Job, out_CombinedShipmentLine.Shipment);
                this.ProcessCancelShipmentResponse(Shipment);
            until out_CombinedShipmentLine.Next() = 0;

        out_CombinedShipment."Shipment Status" := Enum::"PVS Shipment Status"::Cancelled;
        out_CombinedShipment."Shipment Id" := '';
        out_CombinedShipment."Shipment Reference No." := '';
        out_CombinedShipment."SINS Shipment Tag" := '';
        out_CombinedShipment."Track and Trace No." := '';
        out_CombinedShipment."Tracking Url" := '';
        out_CombinedShipment.Modify();

        exit(true);
    end;

    procedure ProcessFetchShippingRatesResponse(var out_Shipment: Record "PVS Job Shipment"; in_ResponseJson: Text): Boolean
    var
        ShipmentRate: Record "PVS Job Shipment Rate";
        Rate: Decimal;
    begin
        if not this.GetRateFromResponse(in_ResponseJson, Rate) then
            exit(false);

        ShipmentRate.Init();
        ShipmentRate."Source Record ID" := out_Shipment.RecordId;
        ShipmentRate."Shipping Agent Code" := out_Shipment."Shipping Agent Code";
        ShipmentRate."Shipping Agent Service Code" := out_Shipment."Shipping Agent Service Code";
        ShipmentRate.Rate := Rate;
        ShipmentRate.Insert();

        exit(true);
    end;

    procedure ProcessFetchShippingRatesResponse(var out_CombinedShipment: Record "PVS Combined Shipment Header"; in_ResponseJson: Text): Boolean
    var
        ShipmentRate: Record "PVS Job Shipment Rate";
        Rate: Decimal;
    begin
        if not this.GetRateFromResponse(in_ResponseJson, Rate) then
            exit(false);

        ShipmentRate.Init();
        ShipmentRate."Source Record ID" := out_CombinedShipment.RecordId;
        ShipmentRate."Shipping Agent Code" := out_CombinedShipment."Shipping Agent Code";
        ShipmentRate."Shipping Agent Service Code" := out_CombinedShipment."Shipping Agent Service Code";
        ShipmentRate.Rate := Rate;
        ShipmentRate.Insert();

        exit(true);
    end;

    local procedure GetRateFromResponse(in_ResponseJson: Text; var out_Rate: Decimal): Boolean
    var
        JsonObject: JsonObject;
        PriceToken: JsonToken;
    begin
        JsonObject.ReadFrom(in_ResponseJson);

        if not JsonObject.Get('priceWithAdditionalSurcharges', PriceToken) then
            if not JsonObject.Get('price', PriceToken) then
                exit(false);

        if PriceToken.AsValue().IsNull() then
            exit(false);

        out_Rate := PriceToken.AsValue().AsDecimal();
        exit(true);
    end;

    procedure LogErrorResponse(in_ResponseJson: Text)
    var
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        IsLogged: Boolean;
        JsonToken, StatusToken : JsonToken;
    begin
        if JsonToken.ReadFrom(in_ResponseJson) then
            if not JsonToken.IsArray() then
                IsLogged := this.LogApiError(this.GetTextValue(JsonToken, 'code'), this.GetTextValue(JsonToken, 'message'))
            else
                foreach StatusToken in JsonToken.AsArray() do
                    if this.GetTextValue(StatusToken, 'type') <> 'ignorable' then
                        if this.LogApiError(this.GetTextValue(StatusToken, 'field'), this.GetTextValue(StatusToken, 'message')) then
                            IsLogged := true;

        if not IsLogged then
            ErrorLoggingMgmt.LogResponseError(in_ResponseJson);
    end;

    local procedure LogApiError(in_Prefix: Text; in_Message: Text): Boolean
    var
        ErrorMessageMgt: Codeunit "Error Message Management";
        PrefixedErrorTxt: Label '%1: %2', Locked = true, Comment = '%1 = API field or error code, %2 = API error message';
    begin
        if in_Message = '' then
            exit(false);

        if in_Prefix <> '' then
            in_Message := StrSubstNo(PrefixedErrorTxt, in_Prefix, in_Message);

        ErrorMessageMgt.LogSimpleErrorMessage(in_Message);
        exit(true);
    end;

    local procedure GetTextValue(in_JsonToken: JsonToken; in_Key: Text): Text
    var
        ValueToken: JsonToken;
    begin
        if not in_JsonToken.IsObject() then
            exit('');
        if not in_JsonToken.AsObject().Get(in_Key, ValueToken) then
            exit('');
        if not ValueToken.IsValue() then
            exit('');
        if ValueToken.AsValue().IsNull() then
            exit('');

        exit(ValueToken.AsValue().AsText());
    end;

    local procedure UpdateShipment(
        var out_Shipment: Record "PVS Job Shipment";
        in_ShpId: Text;
        in_ShpNo: Text;
        in_OrderNo: Text;
        in_SenderReference: Text)
    begin
        out_Shipment."Shipment Status" := Enum::"PVS Shipment Status"::"Shipment Created";
        out_Shipment."Shipment Id" := CopyStr(in_ShpId, 1, MaxStrLen(out_Shipment."Shipment Id"));
        out_Shipment."Shipment Reference No." := CopyStr(in_ShpNo, 1, MaxStrLen(out_Shipment."Shipment Reference No."));
        out_Shipment."SINS Shipment Tag" := '';

        out_Shipment."Track and Trace No." := CopyStr(out_Shipment."Shipment Reference No.", 1, MaxStrLen(out_Shipment."Track and Trace No."));
        if (out_Shipment."Track and Trace No." = '') then
            out_Shipment."Track and Trace No." := CopyStr(in_OrderNo, 1, MaxStrLen(out_Shipment."Track and Trace No."));

        out_Shipment."Tracking Url" := CopyStr(this.GetTrackingUrl(in_SenderReference), 1, MaxStrLen(out_Shipment."Tracking Url"));
        out_Shipment.Modify();
    end;

    local procedure GetTrackingUrl(in_SenderReference: Text): Text
    var
        DeliverySetup: Record "SINS Delivery Setup";
    begin
        if not DeliverySetup.Get() then
            exit('');

        exit(DeliverySetup.GetTrackingUrl(in_SenderReference));
    end;
}