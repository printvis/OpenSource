namespace PrintVis.OpenSource.NShift.Delivery;

using Microsoft.Foundation.Shipping;
using PrintVis.OpenSource.NShift.Delivery.API;

codeunit 80546 "SINS Delivery Partner Import"
{
    Access = Internal;

    var
        ErrorLoggingMgmt: Codeunit "PVS Error Logging Management";
        ApiClient: Codeunit "SINS Delivery API Client";
        ResponseHandler: Codeunit "SINS Delivery Resp. Handler";
        CodeAlreadyExistsErr: Label '%1 %2 already exists and is not linked to nShift id %3. Set its %4 to %3 to reuse it, or rename it.', Comment = '%1 = table caption, %2 = code, %3 = nShift id, %4 = external id field caption';
        MissingIdErr: Label 'nShift Delivery returned a %1 without an id.', Comment = '%1 = table caption';

    procedure ImportPartner()
    var
        ShippingAgentCode: Code[10];
        PackageCodeCount, ServiceCount : Integer;
        Partner: JsonObject;
        PackageCodeToken, ServiceToken : JsonToken;
        ImportedMsg: Label 'Shipping Agent %1 imported with %2 services and %3 new package types.', Comment = '%1 = shipping agent code, %2 = number of services, %3 = number of new package types';
    begin
        if not this.SelectPartner(this.GetPartners(), Partner) then
            exit;

        ShippingAgentCode := this.UpsertShippingAgent(Partner);

        foreach ServiceToken in this.GetArray(Partner, 'services') do begin
            this.UpsertService(ShippingAgentCode, ServiceToken.AsObject());
            ServiceCount += 1;
            foreach PackageCodeToken in this.GetArray(ServiceToken.AsObject(), 'packageCodes') do
                if this.UpsertPalletType(ShippingAgentCode, PackageCodeToken.AsObject()) then
                    PackageCodeCount += 1;
        end;

        Message(ImportedMsg, ShippingAgentCode, ServiceCount, PackageCodeCount);
    end;

    local procedure GetPartners() Partners: JsonArray
    var
        HttpResponseMessage: HttpResponseMessage;
        NoPartnersErr: Label 'nShift Delivery returned no partners.';
        NotAuthorizedErr: Label 'nShift Delivery rejected the request (HTTP %1). Check the API key and that your nShift account has the REST API Store license.', Comment = '%1 = HTTP status code';
        RequestFailedErr: Label 'Could not connect to nShift Delivery: %1', Comment = '%1 = platform error text';
        ResponseJson: Text;
    begin
        if not this.ApiClient.RequestPartners(HttpResponseMessage) then
            Error(RequestFailedErr, GetLastErrorText());

        HttpResponseMessage.Content().ReadAs(ResponseJson);

        if HttpResponseMessage.HttpStatusCode() in [401, 403] then
            Error(NotAuthorizedErr, HttpResponseMessage.HttpStatusCode());
        if not HttpResponseMessage.IsSuccessStatusCode() then
            this.ResponseHandler.LogErrorResponse(ResponseJson);

        if not Partners.ReadFrom(ResponseJson) then
            this.ErrorLoggingMgmt.LogResponseError(ResponseJson);
        if Partners.Count() = 0 then
            Error(NoPartnersErr);
    end;

    local procedure SelectPartner(in_Partners: JsonArray; var out_Partner: JsonObject): Boolean
    var
        Choice: Integer;
        PartnerToken: JsonToken;
        MenuOptionTxt: Label '%1 (%2)', Locked = true;
        SelectPartnerLbl: Label 'Select the nShift partner to import:';
        Options: TextBuilder;
    begin
        foreach PartnerToken in in_Partners do begin
            if Options.Length() > 0 then
                Options.Append(',');
            Options.Append(StrSubstNo(MenuOptionTxt,
                ConvertStr(this.GetText(PartnerToken.AsObject(), 'description'), ',', ';'),
                ConvertStr(this.GetText(PartnerToken.AsObject(), 'id'), ',', ';')));
        end;

        Choice := StrMenu(Options.ToText(), 0, SelectPartnerLbl);
        if Choice = 0 then
            exit(false);

        in_Partners.Get(Choice - 1, PartnerToken);
        out_Partner := PartnerToken.AsObject();
        exit(true);
    end;

    local procedure UpsertShippingAgent(in_Partner: JsonObject): Code[10]
    var
        ShippingAgent: Record "Shipping Agent";
        PartnerId: Text;
    begin
        PartnerId := this.GetText(in_Partner, 'id');
        if PartnerId = '' then
            Error(MissingIdErr, ShippingAgent.TableCaption());

        ShippingAgent.SetRange("PVS External ID", PartnerId);
        if ShippingAgent.FindFirst() then
            exit(ShippingAgent.Code);

        ShippingAgent.Init();
        ShippingAgent.Code := CopyStr(PartnerId, 1, MaxStrLen(ShippingAgent.Code));
        if ShippingAgent.Find() then
            Error(CodeAlreadyExistsErr, ShippingAgent.TableCaption(), ShippingAgent.Code, PartnerId, ShippingAgent.FieldCaption("PVS External ID"));

        ShippingAgent.Name := CopyStr(this.GetText(in_Partner, 'description'), 1, MaxStrLen(ShippingAgent.Name));
        ShippingAgent."PVS Shipping Integration" := Enum::"PVS Shipping Integration"::"SINS nShift Delivery";
        ShippingAgent."PVS External ID" := CopyStr(PartnerId, 1, MaxStrLen(ShippingAgent."PVS External ID"));
        ShippingAgent.Insert(true);
        exit(ShippingAgent.Code);
    end;

    local procedure UpsertService(in_ShippingAgentCode: Code[10]; in_Service: JsonObject)
    var
        ShippingAgentServices: Record "Shipping Agent Services";
        ServiceId: Text;
    begin
        ServiceId := this.GetText(in_Service, 'id');
        if ServiceId = '' then
            Error(MissingIdErr, ShippingAgentServices.TableCaption());

        ShippingAgentServices.SetRange("Shipping Agent Code", in_ShippingAgentCode);
        ShippingAgentServices.SetRange("PVS External Service Id", ServiceId);
        if not ShippingAgentServices.FindFirst() then begin
            ShippingAgentServices.Init();
            ShippingAgentServices."Shipping Agent Code" := in_ShippingAgentCode;
            ShippingAgentServices.Code := CopyStr(ServiceId, 1, MaxStrLen(ShippingAgentServices.Code));
            if ShippingAgentServices.Find() then
                Error(CodeAlreadyExistsErr, ShippingAgentServices.TableCaption(), ShippingAgentServices.Code, ServiceId, ShippingAgentServices.FieldCaption("PVS External Service Id"));
            ShippingAgentServices."PVS External Service Id" := ServiceId;
            ShippingAgentServices.Insert(true);
        end;

        ShippingAgentServices.Description := CopyStr(this.GetText(in_Service, 'description'), 1, MaxStrLen(ShippingAgentServices.Description));
        ShippingAgentServices.Modify(true);
    end;

    local procedure UpsertPalletType(in_ShippingAgentCode: Code[10]; in_PackageCode: JsonObject): Boolean
    var
        PalletType: Record "PVS Pallet Types";
        PackageCodeId: Code[50];
    begin
        PackageCodeId := CopyStr(this.GetText(in_PackageCode, 'id'), 1, MaxStrLen(PackageCodeId));
        if PackageCodeId = '' then
            exit(false);

        PalletType.SetRange("Shipping Agent Code", in_ShippingAgentCode);
        PalletType.SetRange("External Pallet Code", PackageCodeId);
        if PalletType.FindFirst() then
            exit(false);

        PalletType.Init();
        PalletType."Shipping Agent Code" := in_ShippingAgentCode;
        PalletType.Code := CopyStr(PackageCodeId, 1, MaxStrLen(PalletType.Code));
        if PalletType.Find() then
            Error(CodeAlreadyExistsErr, PalletType.TableCaption(), PalletType.Code, PackageCodeId, PalletType.FieldCaption("External Pallet Code"));
        PalletType.Description := CopyStr(this.GetText(in_PackageCode, 'description'), 1, MaxStrLen(PalletType.Description));
        PalletType."External Pallet Code" := PackageCodeId;
        PalletType.Insert(true);
        exit(true);
    end;

    local procedure GetArray(in_Object: JsonObject; in_Key: Text): JsonArray
    var
        EmptyArray: JsonArray;
        Token: JsonToken;
    begin
        if in_Object.Get(in_Key, Token) then
            if Token.IsArray() then
                exit(Token.AsArray());
        exit(EmptyArray);
    end;

    local procedure GetText(in_Object: JsonObject; in_Key: Text): Text
    var
        Token: JsonToken;
    begin
        if in_Object.Get(in_Key, Token) then
            if Token.IsValue() then
                if not Token.AsValue().IsNull() then
                    exit(Token.AsValue().AsText());
    end;
}
