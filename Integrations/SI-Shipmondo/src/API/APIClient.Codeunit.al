namespace PrintVis.ShippingIntegration.Shipmondo.API;

using System.Reflection;
using System.Text;
using PrintVis.ShippingIntegration.Shipmondo.Configuration;

codeunit 80553 "SISM API Client"
{
    Access = Internal;

    procedure RequestCreateShipmentQuote(in_JsonBody: Text; var out_HttpResponseMessage: HttpResponseMessage): Boolean
    begin
        exit(this.SendRequest('POST', 'quotes', in_JsonBody, out_HttpResponseMessage));
    end;

    procedure RequestCreateShipment(in_JsonBody: Text; var out_HttpResponseMessage: HttpResponseMessage): Boolean
    begin
        exit(this.SendRequest('POST', 'shipments', in_JsonBody, out_HttpResponseMessage));
    end;

    procedure RequestRetrieveLabels(
        in_ShipmentId: Text;
        in_LabelFormat: Enum "SISM Label Format";
        in_ScaleBy: Enum "SISM Label Scale By";
        in_ScaleSize: Integer;
        var out_HttpResponseMessage: HttpResponseMessage
    ): Boolean
    var
        LabelFormatName, QueryParameters, ScaleByName : Text;
    begin
        LabelFormatName := this.GetLabelFormatName(in_LabelFormat);
        if LabelFormatName <> '' then
            this.AddQueryParam(QueryParameters, 'label_format', LabelFormatName);

        ScaleByName := this.GetScaleByName(in_ScaleBy);
        if ScaleByName <> '' then
            this.AddQueryParam(QueryParameters, 'scale_by', ScaleByName);

        if (in_ScaleSize > 0) then
            this.AddQueryParam(QueryParameters, 'scale_size', Format(in_ScaleSize));

        if QueryParameters <> '' then
            QueryParameters := StrSubstNo('?%1', QueryParameters);

        exit(this.SendRequest('GET', StrSubstNo('shipments/%1/labels%2', in_ShipmentId, QueryParameters), '', out_HttpResponseMessage));
    end;

    procedure RequestCancelShipment(in_ShipmentId: Text; var out_HttpResponseMessage: HttpResponseMessage): Boolean
    begin
        exit(this.SendRequest('PUT', StrSubstNo('shipments/%1/cancel', in_ShipmentId), '', out_HttpResponseMessage));
    end;

    procedure RequestPrintJob(in_JsonBody: Text; var out_HttpResponseMessage: HttpResponseMessage): Boolean
    begin
        exit(this.SendRequest('POST', 'print_jobs', in_JsonBody, out_HttpResponseMessage));
    end;

    procedure RequestGetPrinters(var out_HttpResponseMessage: HttpResponseMessage): Boolean
    begin
        exit(this.SendRequest('GET', 'printers', '', out_HttpResponseMessage));
    end;

    procedure RequestFetchPickupPoints(
        in_ServiceCode: Text;
        in_CountryCode: Text;
        in_PostCode: Text;
        in_Address: Text;
        var out_HttpResponseMessage: HttpResponseMessage): Boolean
    var
        TypeHelper: Codeunit "Type Helper";
        QueryParameters: Text;
    begin
        QueryParameters := StrSubstNo('?carrier_code=%1&country_code=%2&zipcode=%3',
            TypeHelper.UrlEncode(in_ServiceCode),
            TypeHelper.UrlEncode(in_CountryCode),
            TypeHelper.UrlEncode(in_PostCode));

        if (in_Address <> '') then
            QueryParameters += StrSubstNo('&address=%1', TypeHelper.UrlEncode(in_Address));

        exit(this.SendRequest('GET', StrSubstNo('pickup_points%1', QueryParameters), '', out_HttpResponseMessage));
    end;

    local procedure SendRequest(
        in_Method: Text;
        in_Resource: Text;
        in_Body: Text;
        var out_HttpResponseMessage: HttpResponseMessage): Boolean
    var
        Setup: Record "SISM Setup";
        Client: HttpClient;
        Content: HttpContent;
        ContentHeader: HttpHeaders;
        HttpRequestMessage: HttpRequestMessage;
        RequestUrl: Text;
    begin
        Setup.Get();

        Setup.TestField("Server Url");

        RequestUrl := this.GetRequestUrl(Setup, in_Resource);

        if in_Body <> '' then begin
            Content.WriteFrom(in_Body);
            Content.GetHeaders(ContentHeader);
            ContentHeader.Clear();
            ContentHeader.Add('Content-Type', 'application/json');
            HttpRequestMessage.Content := Content;
        end;

        HttpRequestMessage.Method(in_Method);
        HttpRequestMessage.SetRequestUri(RequestUrl);

        this.AddAuthHeader(Client);

        exit(Client.Send(HttpRequestMessage, out_HttpResponseMessage));
    end;

    procedure AddAuthHeader(var out_HttpClient: HttpClient)
    begin
        this.AddBaseAuthHeader(out_HttpClient);
    end;

    local procedure AddBaseAuthHeader(var out_HttpClient: HttpClient)
    var
        Setup: Record "SISM Setup";
        Convert: Codeunit "Base64 Convert";
        AuthString: SecretText;
    begin
        Setup.Get();

        AuthString := SecretText.SecretStrSubstNo('Basic %1', Convert.ToBase64(SecretText.SecretStrSubstNo('%1:%2', Setup.Username, Setup.GetPassword())));

        out_HttpClient.DefaultRequestHeaders().Add('Authorization', AuthString);
    end;

    local procedure GetRequestUrl(in_Setup: Record "SISM Setup"; in_Resource: Text): Text
    begin
        exit(StrSubstNo('%1/%2', in_Setup."Server Url", in_Resource));
    end;

    /// <summary>
    /// Maps a label format enum value to the corresponding Shipmondo API string (e.g. '10x19_pdf').
    /// </summary>
    /// <param name="in_LabelFormat">The label format to map.</param>
    /// <returns>The Shipmondo API label format string, or empty text when not set.</returns>
    procedure GetLabelFormatName(in_LabelFormat: Enum "SISM Label Format"): Text
    begin
        case in_LabelFormat of
            Enum::"SISM Label Format"::A4Pdf:
                exit('a4_pdf');
            Enum::"SISM Label Format"::Label10x19Pdf:
                exit('10x19_pdf');
            Enum::"SISM Label Format"::Label10x19Png:
                exit('10x19_png');
            Enum::"SISM Label Format"::Label10x19Zpl:
                exit('10x19_zpl');
            Enum::"SISM Label Format"::CompactPng:
                exit('compact_png');
            Enum::"SISM Label Format"::CompactPdf:
                exit('compact_pdf');
            Enum::"SISM Label Format"::CompactZpl:
                exit('compact_zpl');
        end;

        exit('');
    end;

    /// <summary>
    /// Maps a label scale-by enum value to the corresponding Shipmondo API string ('height' or 'width').
    /// </summary>
    /// <param name="in_ScaleBy">The scale-by value to map.</param>
    /// <returns>The Shipmondo API scale-by string, or empty text when not set.</returns>
    procedure GetScaleByName(in_ScaleBy: Enum "SISM Label Scale By"): Text
    begin
        case in_ScaleBy of
            Enum::"SISM Label Scale By"::Height:
                exit('height');
            Enum::"SISM Label Scale By"::Width:
                exit('width');
        end;

        exit('');
    end;

    local procedure AddQueryParam(
        var out_QueryParameters: Text;
        in_Name: Text;
        in_Value: Text)
    begin
        if in_Value = '' then
            exit;

        if out_QueryParameters = '' then
            out_QueryParameters := StrSubstNo('%1=%2', in_Name, in_Value)
        else
            out_QueryParameters += StrSubstNo('&%1=%2', in_Name, in_Value);
    end;
}