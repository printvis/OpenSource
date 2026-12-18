namespace PrintVis.ShippingIntegration.Shipmondo.API;
using Microsoft.Foundation.Shipping;
using PrintVis.ShippingIntegration.Shipmondo.Configuration;

codeunit 80554 "SISM Req. Builder"
{
    Access = Internal;

    procedure CreateShipmentQuoteObject(in_JobShipment: Record "PVS Job Shipment"): JsonObject
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
        ShippingAgentService: Record "Shipping Agent Services";
        ParcelsArray: JsonArray;
        ReceiverObject, RequestObject, SenderObject, ServicePointObject : JsonObject;
    begin
        ShippingAgentService.Get(in_JobShipment."Shipping Agent Code", in_JobShipment."Shipping Agent Service Code");

        RequestObject.Add('product_code', ShippingAgentService."PVS External Service Id");
        if (ShippingAgentService."SISM Required Services" <> '') then
            RequestObject.Add('service_codes', ShippingAgentService."SISM Required Services");

        SenderObject := this.CreateAddressObject(in_JobShipment."Sender Name",
            in_JobShipment."Sender Name 2",
            in_JobShipment."Sender Address",
            in_JobShipment."Sender Address 2",
            in_JobShipment."Sender Post Code",
            in_JobShipment."Sender City",
            in_JobShipment."Sender Country/Region Code",
            in_JobShipment."Sender E-Mail",
            in_JobShipment."Sender Phone No.",
            in_JobShipment."Sender Mobile Phone No.",
            in_JobShipment."Sender Name" + in_JobShipment."Sender Name 2");
        RequestObject.Add('sender', SenderObject);

        if ShippingAgentService."SISM Req. Service Point" then begin
            in_JobShipment.TestField("Pickup Point Id");
            ServicePointObject := this.CreateServicePointObject(in_JobShipment."Pickup Point Id");
            RequestObject.Add('service_point', ServicePointObject);
            RequestObject.Add('automatic_select_service_point', false);
        end;

        ReceiverObject := this.CreateAddressObject(in_JobShipment.Name,
            in_JobShipment."Name 2",
            in_JobShipment."Address",
            in_JobShipment."Address 2",
            in_JobShipment."Post Code",
            in_JobShipment.City,
            in_JobShipment."Country/Region Code",
            in_JobShipment."Ship-to EMail",
            in_JobShipment."Ship-to PhoneNo.",
            '',
            in_JobShipment.Contact);
        RequestObject.Add('receiver', ReceiverObject);

        ParcelsArray := this.CreateParcelArray(in_JobShipment);

        RequestObject.Add('parcels', ParcelsArray);

        exit(RequestObject);
    end;

    local procedure CreateServicePointObject(in_ID: Text): JsonObject
    var
        ServicePointObject: JsonObject;
    begin
        ServicePointObject.Add('id', in_ID);
        exit(ServicePointObject);
    end;

    procedure CreateShipmentObject(in_JobShipment: Record "PVS Job Shipment"): JsonObject
    var
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        ShipmondoSetup: Record "SISM Setup";
        ApiClient: Codeunit "SISM API Client";
        ParcelsArray: JsonArray;
        PrintAtObject, ReceiverObject, RequestObject, SenderObject, ServicePointObject : JsonObject;
        LabelFormatName, ScaleByName : Text;
    begin
        ShippingAgent.Get(in_JobShipment."Shipping Agent Code");
        ShippingAgentService.Get(in_JobShipment."Shipping Agent Code", in_JobShipment."Shipping Agent Service Code");

        ShipmondoSetup.Get();

        // Requesting a label_format makes Shipmondo include the labels in the create-shipment response,
        // which removes the need for a separate GET /shipments/{id}/labels call.
        LabelFormatName := ApiClient.GetLabelFormatName(ShipmondoSetup."Label Format");
        if LabelFormatName <> '' then begin
            RequestObject.Add('label_format', LabelFormatName);

            ScaleByName := ApiClient.GetScaleByName(ShipmondoSetup."Scale By");
            if (ScaleByName <> '') and (ShipmondoSetup."Scale Size" > 0) then
                RequestObject.Add('label_scale', this.CreateLabelScaleObject(ScaleByName, ShipmondoSetup."Scale Size"));
        end;

        if (ShippingAgent."PVS Carrier Account ID" <> '') then begin
            RequestObject.Add('own_agreement', true);
            RequestObject.Add('customer_number', ShippingAgent."PVS Carrier Account ID");
        end else
            RequestObject.Add('own_agreement', false);

        RequestObject.Add('product_code', ShippingAgentService."PVS External Service Id");
        RequestObject.Add('service_codes', ShippingAgentService."SISM Required Services");

        RequestObject.Add('reference', in_JobShipment."Order No.");

        SenderObject := this.CreateAddressObject(in_JobShipment."Sender Name",
            in_JobShipment."Sender Name 2",
            in_JobShipment."Sender Address",
            in_JobShipment."Sender Address 2",
            in_JobShipment."Sender Post Code",
            in_JobShipment."Sender City",
            in_JobShipment."Sender Country/Region Code",
            in_JobShipment."Sender E-Mail",
            in_JobShipment."Sender Phone No.",
            in_JobShipment."Sender Mobile Phone No.",
            in_JobShipment."Sender Name" + in_JobShipment."Sender Name 2");
        RequestObject.Add('sender', SenderObject);

        if ShippingAgentService."SISM Req. Service Point" then begin
            in_JobShipment.TestField("Pickup Point Id");
            ServicePointObject := this.CreateServicePointObject(in_JobShipment."Pickup Point Id");
            RequestObject.Add('service_point', ServicePointObject);
            RequestObject.Add('automatic_select_service_point', false);
        end;

        ReceiverObject := this.CreateAddressObject(in_JobShipment.Name,
            in_JobShipment."Name 2",
            in_JobShipment."Address",
            in_JobShipment."Address 2",
            in_JobShipment."Post Code",
            in_JobShipment.City,
            in_JobShipment."Country/Region Code",
            in_JobShipment."Ship-to EMail",
            in_JobShipment."Ship-to PhoneNo.",
            '',
            in_JobShipment.Contact);
        RequestObject.Add('receiver', ReceiverObject);

        if in_JobShipment."SISM Print Label" then begin
            PrintAtObject := this.CreatePrintAtObject(in_JobShipment."SISM Printer Name");
            RequestObject.Add('print', in_JobShipment."SISM Print Label");
            RequestObject.Add('print_at', PrintAtObject)
        end;

        ParcelsArray := this.CreateParcelArray(in_JobShipment);

        RequestObject.Add('parcels', ParcelsArray);

        exit(RequestObject);
    end;

    local procedure CreateLabelScaleObject(in_ScaleBy: Text; in_ScaleSize: Integer): JsonObject
    var
        LabelScaleObject: JsonObject;
    begin
        LabelScaleObject.Add('scale_by', in_ScaleBy);
        LabelScaleObject.Add('size', in_ScaleSize);
        exit(LabelScaleObject);
    end;

    local procedure CreatePrintAtObject(in_PrinterName: Text): JsonObject
    var
        PrintClient: Record "SISM Print Client";
        PrintAtObject: JsonObject;
    begin
        PrintClient.Get(in_PrinterName);

        PrintAtObject.Add('printer_name', PrintClient.Name);
        PrintAtObject.Add('host_name', PrintClient.Hostname);
        PrintAtObject.Add('label_format', this.GetPrintLabelFormat(PrintClient."Label Format"));

        exit(PrintAtObject);
    end;

    local procedure CreateAddressObject(
        in_Name: Text;
        in_Name2: Text;
        in_Address: Text;
        in_Address2: Text;
        in_Zipcode: Text;
        in_City: Text;
        in_CountryCode: Text;
        in_Email: Text;
        in_Phone: Text;
        in_MobilePhone: Text;
        in_Attention: Text): JsonObject
    var
        AddressObject: JsonObject;
    begin
        AddressObject.Add('name', in_Name + in_Name2);
        AddressObject.Add('address1', in_Address);
        if (in_Address2 <> '') then
            AddressObject.Add('address2', in_Address2);
        AddressObject.Add('zipcode', in_Zipcode);
        AddressObject.Add('city', in_City);
        AddressObject.Add('country_code', in_CountryCode);
        if (in_Email <> '') then
            AddressObject.Add('email', in_Email);

        if (in_Phone <> '') then
            AddressObject.Add('telephone', in_Phone);

        if (in_MobilePhone <> '') then
            AddressObject.Add('mobile', in_MobilePhone);

        AddressObject.Add('attention', in_Attention);

        exit(AddressObject);
    end;

    local procedure CreateParcelArray(in_JobShipment: Record "PVS Job Shipment"): JsonArray
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
        PalletType: Record "PVS Pallet Types";
        ParcelsArray: JsonArray;
    begin
        ShipmentPackage.Reset();
        ShipmentPackage.SetRange(ID, in_JobShipment.ID);
        ShipmentPackage.SetRange(Job, in_JobShipment.Job);
        ShipmentPackage.SetRange(Shipment, in_JobShipment.Shipment);
        if ShipmentPackage.FindSet() then
            repeat
                PalletType.Get(ShipmentPackage."Shipping Agent Code", ShipmentPackage."Package Type");
                ParcelsArray.Add(this.CreatePackageParcel(
                    PalletType."External Pallet Code",
                    ShipmentPackage."No. of Packages",
                    ShipmentPackage.Weight,
                    ShipmentPackage.Length,
                    ShipmentPackage.Width,
                    ShipmentPackage.Height,
                    ShipmentPackage."Content Type Code",
                    ShipmentPackage.Reference,
                    ShipmentPackage.Comment));
            until ShipmentPackage.Next() = 0;

        exit(ParcelsArray);
    end;

    local procedure CreatePackageParcel(
        in_ExternalPalletCode: Code[50];
        in_Quantity: Integer;
        in_Weight: Decimal;
        in_Length: Decimal;
        in_Width: Decimal;
        in_Height: Decimal;
        in_ContentTypeCode: Code[50];
        in_Reference: Text;
        in_Comment: Text): JsonObject
    var
        DimensionFactor, WeightFactor : Decimal;
        ParcelObject: JsonObject;
    begin
        this.GetUnitFactors(WeightFactor, DimensionFactor);

        Clear(ParcelObject);
        ParcelObject.Add('quantity', in_Quantity);
        ParcelObject.Add('weight', Round(in_Weight * WeightFactor, 1));
        ParcelObject.Add('length', Round(in_Length * DimensionFactor, 1));
        ParcelObject.Add('width', Round(in_Width * DimensionFactor, 1));
        ParcelObject.Add('height', Round(in_Height * DimensionFactor, 1));

        if in_Reference <> '' then
            ParcelObject.Add('reference', in_Reference);

        if in_Comment <> '' then
            ParcelObject.Add('comment', in_Comment);

        this.AddContentTypeDescription(ParcelObject, in_ContentTypeCode);

        if in_ExternalPalletCode <> '' then
            ParcelObject.Add('packaging', in_ExternalPalletCode);

        exit(ParcelObject);
    end;

    local procedure AddContentTypeDescription(var out_ParcelObject: JsonObject; in_ContentTypeCode: Code[50])
    var
        ContentType: Record "PVS Content Type";
    begin
        if in_ContentTypeCode <> '' then begin
            ContentType.Get(in_ContentTypeCode);
            if ContentType.Description <> '' then
                out_ParcelObject.Add('description', ContentType.Description);
        end;
    end;

    procedure RequestPrintJob(in_JobShipment: Record "PVS Job Shipment"; in_DocumentType: Text): JsonObject
    var
        PrintClient: Record "SISM Print Client";
        DocumentId: BigInteger;
        PrintJobObject: JsonObject;
    begin
        PrintClient.Get(in_JobShipment."SISM Printer Name");

        Evaluate(DocumentId, in_JobShipment."Shipment Reference No.");
        PrintJobObject.Add('document_id', DocumentId);
        PrintJobObject.Add('document_type', in_DocumentType);
        PrintJobObject.Add('host_name', PrintClient.Hostname);
        PrintJobObject.Add('printer_name', PrintClient.Name);
        PrintJobObject.Add('label_format', this.GetPrintLabelFormat(PrintClient."Label Format"));

        exit(PrintJobObject);
    end;

    local procedure GetPrintLabelFormat(in_PrinterLabelFormat: Text): Text
    begin
        case in_PrinterLabelFormat of
            'zpl':
                exit('10x19_zpl');
            '10x19':
                exit('10x19_pdf');
            'a4':
                exit('a4_pdf');
        end;

        exit(in_PrinterLabelFormat);
    end;

    local procedure GetUnitFactors(var out_WeightFactor: Decimal; var out_DimensionFactor: Decimal)
    var
        PVSOption: Codeunit "PVS Option";
    begin
        if PVSOption.IsImperial() then begin
            out_WeightFactor := 453.59237;
            out_DimensionFactor := 2.54;
            exit;
        end;

        out_WeightFactor := 1000;
        out_DimensionFactor := 1;
    end;
}