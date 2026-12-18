namespace PrintVis.OpenSource.NShift.Delivery.API;
using Microsoft.Foundation.Shipping;
using PrintVis.OpenSource.NShift.Common;

codeunit 80543 "SINS Delivery Req. Builder"
{
    Access = Internal;

    var
        ShippingIntegration: Codeunit "PVS Shipping Integration";
        UnitConversion: Codeunit "SINS Unit Conversion";

    procedure CreateShipmentObject(var out_Shipment: Record "PVS Job Shipment"; in_Rates: Boolean): JsonObject
    var
        ShippingAgentServices: Record "Shipping Agent Services";
        RootObject, ShipmentObject : JsonObject;
    begin
        ShippingAgentServices.Get(out_Shipment."Shipping Agent Code", out_Shipment."Shipping Agent Service Code");

        ShipmentObject.Add('orderNo', out_Shipment."Order No.");
        ShipmentObject.Add('senderReference', this.GetSenderReference(out_Shipment));

        this.AddSenderPart(ShipmentObject, out_Shipment."SINS Sender Quick ID");

        this.AddReceiverAddressPart(ShipmentObject,
            StrSubstNo('%1 %2', out_Shipment.Name, out_Shipment."Name 2").Trim(),
            out_Shipment.Address,
            out_Shipment."Address 2",
            out_Shipment.City,
            out_Shipment."Post Code",
            out_Shipment."Country/Region Code",
            out_Shipment.Contact,
            out_Shipment."Ship-to PhoneNo.",
            out_Shipment."Ship-to EMail");

        this.AddServicePart(ShipmentObject, ShippingAgentServices."PVS External Service Id");

        this.AddParcelsPartFromShipmentLine(ShipmentObject, out_Shipment);

        RootObject.Add('shipment', ShipmentObject);

        if in_Rates then
            this.AddAdditionalSurcharges(
                RootObject,
                out_Shipment."SINS Add. Surcharges Percent",
                out_Shipment."SINS Add. Surcharges Amount")
        else
            this.AddConfigPart(RootObject);

        exit(RootObject);
    end;

    procedure CreateShipmentObject(var out_CombinedShipment: Record "PVS Combined Shipment Header"; in_Rates: Boolean): JsonObject
    var
        ShippingAgentServices: Record "Shipping Agent Services";
        RootObject, ShipmentObject : JsonObject;
    begin
        ShippingAgentServices.Get(out_CombinedShipment."Shipping Agent Code", out_CombinedShipment."Shipping Agent Service Code");

        ShipmentObject.Add('orderNo', out_CombinedShipment."No.");
        ShipmentObject.Add('senderReference', this.GetSenderReference(out_CombinedShipment));

        this.AddSenderPart(ShipmentObject, out_CombinedShipment."SINS Sender Quick ID");

        this.AddReceiverAddressPart(ShipmentObject,
            StrSubstNo('%1 %2', out_CombinedShipment.Name, out_CombinedShipment."Name 2").Trim(),
            out_CombinedShipment.Address,
            out_CombinedShipment."Address 2",
            out_CombinedShipment.City,
            out_CombinedShipment."Post Code",
            out_CombinedShipment."Country/Region Code",
            out_CombinedShipment.Contact,
            out_CombinedShipment."Ship-to PhoneNo.",
            out_CombinedShipment."Ship-to EMail");

        this.AddServicePart(ShipmentObject, ShippingAgentServices."PVS External Service Id");

        this.AddParcelsPart(ShipmentObject, out_CombinedShipment);

        RootObject.Add('shipment', ShipmentObject);

        if in_Rates then
            this.AddAdditionalSurcharges(RootObject, out_CombinedShipment."SINS Add. Surcharges Percent", out_CombinedShipment."SINS Add. Surcharges Amount")
        else
            this.AddConfigPart(RootObject);

        exit(RootObject);
    end;

    procedure GetSenderReference(in_Shipment: Record "PVS Job Shipment"): Text
    begin
        exit(StrSubstNo('%1-%2', in_Shipment."Order No.", in_Shipment.Shipment));
    end;

    procedure GetSenderReference(in_CombinedShipment: Record "PVS Combined Shipment Header"): Text
    begin
        exit(in_CombinedShipment."No.");
    end;

    local procedure AddParcelsPartFromShipmentLine(var out_ParentObject: JsonObject; in_Shipment: Record "PVS Job Shipment")
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
        PackageType: Record "PVS Pallet Types";
        Parcels: JsonArray;
    begin
        ShipmentPackage.Reset();
        ShipmentPackage.SetRange(ID, in_Shipment.ID);
        ShipmentPackage.SetRange(Job, in_Shipment.Job);
        ShipmentPackage.SetRange(Shipment, in_Shipment.Shipment);
        if ShipmentPackage.FindSet() then
            repeat
                PackageType.Get(ShipmentPackage."Shipping Agent Code", ShipmentPackage."Package Type");
                Parcels.Add(this.CreateParcelObject(PackageType."External Pallet Code",
                    ShipmentPackage."No. of Packages",
                    ShipmentPackage.Weight,
                    ShipmentPackage.Height,
                    ShipmentPackage.Length,
                    ShipmentPackage.Width,
                    ShipmentPackage."Content Type Code"));
            until ShipmentPackage.Next() = 0;

        out_ParentObject.Add('parcels', Parcels);
    end;

    local procedure AddParcelsPart(var out_ParentObject: JsonObject; in_CombinedShipment: Record "PVS Combined Shipment Header")
    var
        PalletType: Record "PVS Pallet Types";
        ExternalPalletCode: Code[50];
        Parcels: JsonArray;
    begin
        PalletType.Get(in_CombinedShipment."Shipping Agent Code", in_CombinedShipment."Pallet Type");
        ExternalPalletCode := PalletType."External Pallet Code";

        Parcels.Add(this.CreateParcelObject(ExternalPalletCode,
            in_CombinedShipment."No. Of Pallets",
            in_CombinedShipment."Weight Per Pallet",
            0,
            0,
            0,
            in_CombinedShipment."Content Type Code"));

        out_ParentObject.Add('parcels', Parcels);
    end;

    local procedure CreateParcelObject(in_PackageCode: Text;
        in_Copies: Integer;
        in_Weight: Decimal;
        in_Height: Decimal;
        in_Length: Decimal;
        in_Width: Decimal;
        in_ContentTypeCode: Code[50]): JsonObject
    var
        ParcelObject: JsonObject;
        Contents: Text;
    begin
        ParcelObject.Add('copies', in_Copies);
        ParcelObject.Add('weight', this.UnitConversion.ToKg(in_Weight));
        ParcelObject.Add('valuePerParcel', true);
        ParcelObject.Add('packageCode', in_PackageCode);
        ParcelObject.Add('height', this.UnitConversion.ToCm(in_Height));
        ParcelObject.Add('length', this.UnitConversion.ToCm(in_Length));
        ParcelObject.Add('width', this.UnitConversion.ToCm(in_Width));

        Contents := this.GetPackageContents(in_ContentTypeCode);
        if (Contents <> '') then
            ParcelObject.Add('contents', Contents);

        exit(ParcelObject);
    end;

    local procedure GetPackageContents(in_ContentTypeCode: Code[50]): Text
    var
        ContentType: Record "PVS Content Type";
        Contents: Text;
    begin
        if not ContentType.Get(in_ContentTypeCode) then
            Clear(ContentType);

        Contents := ContentType.Description;
        if (Contents = '') then
            Contents := ContentType.Code;

        exit(Contents);
    end;

    local procedure AddSenderPart(var out_ParentObject: JsonObject; in_QuickId: Text)
    var
        Sender: JsonObject;
    begin
        Sender.Add('quickId', in_QuickId);

        out_ParentObject.Add('sender', Sender);
    end;

    local procedure AddReceiverAddressPart(var out_ParentObject: JsonObject;
        in_Name: Text;
        in_Address: Text;
        in_Address2: Text;
        in_City: Text;
        in_PostCode: Text;
        in_CountryCode: Text;
        in_Contact: Text;
        in_Phone: Text;
        in_Email: Text)
    var
        ReceiverAddress: JsonObject;
    begin
        ReceiverAddress.Add('name', in_Name);
        ReceiverAddress.Add('address1', in_Address);
        if (in_Address2 <> '') then
            ReceiverAddress.Add('address2', in_Address2);
        ReceiverAddress.Add('city', in_City);
        ReceiverAddress.Add('zipcode', in_PostCode);
        ReceiverAddress.Add('country', in_CountryCode);
        ReceiverAddress.Add('contact', in_Contact);
        ReceiverAddress.Add('phone', in_Phone);
        ReceiverAddress.Add('email', in_Email);

        out_ParentObject.Add('receiver', ReceiverAddress);
    end;

    local procedure AddServicePart(var out_ParentObject: JsonObject; in_ExternalServiceId: Text)
    var
        Service: JsonObject;
    begin
        Service.Add('id', in_ExternalServiceId);
        Service.Add('normalShipment', true);

        out_ParentObject.Add('service', Service);
    end;

    local procedure AddAdditionalSurcharges(var out_ParentObject: JsonObject; in_AdditionalSurchargesPercent: Decimal; in_AdditionalSurchargesAmount: Decimal)
    var
        Surcharges: JsonObject;
    begin
        if (in_AdditionalSurchargesPercent <> 0) then
            Surcharges.Add('percent', in_AdditionalSurchargesPercent);
        if (in_AdditionalSurchargesAmount <> 0) then
            Surcharges.Add('amount', in_AdditionalSurchargesAmount);

        out_ParentObject.Add('additionalSurcharges', Surcharges);
    end;

    local procedure AddConfigPart(var out_ParentObject: JsonObject)
    begin
        out_ParentObject.Add('printConfig', this.CreatePrintConfigObject());
    end;

    procedure CreatePrintConfigObject(): JsonObject
    var
        Config: JsonObject;
    begin
        Config.Add('target1Media', 'thermo-190');
        Config.Add('target1Type', 'pdf');

        exit(Config);
    end;
}