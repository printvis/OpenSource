namespace PrintVis.OpenSource.NShift.Ship.API;

using Microsoft.Foundation.Shipping;
using PrintVis.OpenSource.NShift.Common;
using PrintVis.OpenSource.NShift.Ship.Setup;

codeunit 80537 "SINS Ship Req. Builder"
{
    Access = Internal;

    var
        Utilities: codeunit "PVS Shipping Integration Util";
        UnitConversion: Codeunit "SINS Unit Conversion";

    procedure CreateRequestBody(in_DataObject: JsonObject; in_OptionsObject: JsonObject): Text
    var
        BodyObject: JsonObject;
        RequestJson: Text;
    begin
        Clear(BodyObject);
        BodyObject.Add('data', in_DataObject);
        BodyObject.Add('options', in_OptionsObject);
        BodyObject.WriteTo(RequestJson);

        exit(RequestJson);
    end;

    procedure CreateOptionsObject(in_Setup: Record "SINS Ship Setup"): JsonObject
    var
        OptionsObject: JsonObject;
    begin
        OptionsObject.Add('Labels', Format(in_Setup."Label Type"));
        if in_Setup."Enable Price Calculation" then
            OptionsObject.Add('PriceCalculation', 1)
        else
            OptionsObject.Add('PriceCalculation', 0);

        exit(OptionsObject);
    end;

    procedure CreateLabelReprintBody(in_ShpCSID: Text; in_Setup: Record "SINS Ship Setup"): Text
    var
        ShpCSID: BigInteger;
        DataObject: JsonObject;
    begin
        Evaluate(ShpCSID, in_ShpCSID);
        DataObject.Add('ShpCSID', ShpCSID);

        exit(this.CreateRequestBody(DataObject, this.CreateOptionsObject(in_Setup)));
    end;

    procedure CreateShipmentObject(in_Shipment: Record "PVS Job Shipment"): JsonObject
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        ShippingIntegration: Codeunit "PVS Shipping Integration";
        PickupDate: Date;
        References: JsonArray;
        ReferenceObject, ShipmentObject : JsonObject;
        PickupEndTime, PickupStartTime : Time;
    begin
        ShippingAgent.Get(in_Shipment."Shipping Agent Code");

        ShippingAgentService.Get(in_Shipment."Shipping Agent Code", in_Shipment."Shipping Agent Service Code");
        ShippingAgentService.TestField("PVS External Service Id");

        ShipmentObject.Add('OrderNo', in_Shipment."Order No.");

        PickupDate := in_Shipment."Pickup Date";
        PickupStartTime := in_Shipment."Pickup Start Time";
        PickupEndTime := in_Shipment."Pickup End Time";
        if (PickupDate <> 0D) then
            ShipmentObject.Add('PickupDt', this.Utilities.GetISO8601DateTime(PickupDate, PickupStartTime));

        ShipmentObject.Add('ProdConceptID', ShippingAgentService."PVS External Service Id");

        if (ShippingAgent."Account No." <> '') then begin
            ShipmentObject.Add('PayerAccountAtCarrier', ShippingAgent."Account No.");
            ShipmentObject.Add('SenderAccountAtCarrier', ShippingAgent."Account No.");
        end;

        this.AddAddressesPart(ShipmentObject, in_Shipment, ShippingAgentService."PVS Normalize Post Code");

        ReferenceObject.Add('Kind', 12);
        ReferenceObject.Add('Value', StrSubstNo('%1-%2', in_Shipment."Order No.", in_Shipment.Shipment));
        References.Add(ReferenceObject);

        if (PickupDate <> 0D) and
            (PickupStartTime <> 0T) and
            (PickupEndTime <> 0T) then begin

            Clear(ReferenceObject);
            ReferenceObject.Add('Kind', 108);
            ReferenceObject.Add('Value', this.Utilities.GetISO8601DateTime(PickupDate, PickupStartTime));
            References.Add(ReferenceObject);

            Clear(ReferenceObject);
            ReferenceObject.Add('Kind', 109);
            ReferenceObject.Add('Value', this.Utilities.GetISO8601DateTime(PickupDate, PickupEndTime));
            References.Add(ReferenceObject);
        end;

        if References.Count() > 0 then
            ShipmentObject.Add('References', References);

        this.AddLinesPartFromShipmentPackage(ShipmentObject, in_Shipment);

        exit(ShipmentObject);
    end;

    procedure CreateShipmentObject(in_CombinedShipment: Record "PVS Combined Shipment Header"): JsonObject
    var
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        PickupDate: Date;
        References: JsonArray;
        ReferenceObject, ShipmentObject : JsonObject;
        PickupEndTime, PickupStartTime : Time;
    begin
        ShippingAgent.Get(in_CombinedShipment."Shipping Agent Code");

        ShippingAgentService.Get(in_CombinedShipment."Shipping Agent Code", in_CombinedShipment."Shipping Agent Service Code");
        ShippingAgentService.TestField("PVS External Service Id");

        ShipmentObject.Add('OrderNo', in_CombinedShipment."No.");

        PickupDate := in_CombinedShipment."Pickup Date";
        PickupStartTime := in_CombinedShipment."Pickup Start Time";
        PickupEndTime := in_CombinedShipment."Pickup End Time";
        if (PickupDate <> 0D) then
            ShipmentObject.Add('PickupDt', this.Utilities.GetISO8601DateTime(PickupDate, PickupStartTime));

        ShipmentObject.Add('ProdConceptID', ShippingAgentService."PVS External Service Id");

        if (ShippingAgent."Account No." <> '') then begin
            ShipmentObject.Add('PayerAccountAtCarrier', ShippingAgent."Account No.");
            ShipmentObject.Add('SenderAccountAtCarrier', ShippingAgent."Account No.");
        end;

        this.AddAddressesPart(ShipmentObject, in_CombinedShipment, ShippingAgentService."PVS Normalize Post Code");

        ReferenceObject.Add('Kind', 12);
        ReferenceObject.Add('Value', in_CombinedShipment."No.");
        References.Add(ReferenceObject);

        if (PickupDate <> 0D) and
            (PickupStartTime <> 0T) and
            (PickupEndTime <> 0T) then begin

            Clear(ReferenceObject);
            ReferenceObject.Add('Kind', 108);
            ReferenceObject.Add('Value', this.Utilities.GetISO8601DateTime(PickupDate, PickupStartTime));
            References.Add(ReferenceObject);

            Clear(ReferenceObject);
            ReferenceObject.Add('Kind', 109);
            ReferenceObject.Add('Value', this.Utilities.GetISO8601DateTime(PickupDate, PickupEndTime));
            References.Add(ReferenceObject);
        end;

        if References.Count() > 0 then
            ShipmentObject.Add('References', References);

        this.AddLinesPart(ShipmentObject, in_CombinedShipment);

        exit(ShipmentObject);
    end;

    local procedure AddAddressesPart(
        var out_ParentObject: JsonObject;
        in_Shipment: Record "PVS Job Shipment";
        in_NormalizePostCode: Boolean)
    var
        Addresses: JsonArray;
    begin
        // 1 - Receiver
        // 2 - Sender
        // 4 - Payer
        // 9 - ReturnTo
        // 10 - DropPoint

        Clear(Addresses);

        Addresses.Add(this.CreateAddressObject(1,
            in_Shipment.Name,
            in_Shipment."Name 2",
            in_Shipment.Address,
             in_Shipment."Address 2",
            in_Shipment."Post Code",
            in_NormalizePostCode,
            in_Shipment.City,
            in_Shipment."Country/Region Code",
            in_Shipment."Ship-to PhoneNo.",
            in_Shipment."Ship-to EMail",
            in_Shipment.Contact));

        Addresses.Add(this.CreateAddressObject(2,
            in_Shipment."Sender Name",
            in_Shipment."Sender Name 2",
            in_Shipment."Sender Address",
            in_Shipment."Sender Address 2",
            in_Shipment."Sender Post Code",
            in_NormalizePostCode,
            in_Shipment."Sender City",
            in_Shipment."Sender Country/Region Code",
            in_Shipment."Sender Phone No.",
            in_Shipment."Sender E-Mail",
            in_Shipment."Sender Contact"));

        out_ParentObject.Add('Addresses', Addresses);
    end;

    local procedure AddAddressesPart(
        var out_ParentObject: JsonObject;
        in_CombinedShipment: Record "PVS Combined Shipment Header";
        in_NormalizePostCode: Boolean)
    var
        Addresses: JsonArray;
    begin
        // 1 - Receiver
        // 2 - Sender
        // 4 - Payer
        // 9 - ReturnTo
        // 10 - DropPoint

        Clear(Addresses);

        Addresses.Add(this.CreateAddressObject(1,
            in_CombinedShipment.Name,
            in_CombinedShipment."Name 2",
            in_CombinedShipment.Address,
            in_CombinedShipment."Address 2",
            in_CombinedShipment."Post Code",
            in_NormalizePostCode,
            in_CombinedShipment.City,
            in_CombinedShipment."Country/Region Code",
            in_CombinedShipment."Ship-to PhoneNo.",
            in_CombinedShipment."Ship-to EMail",
            in_CombinedShipment.Contact));

        Addresses.Add(this.CreateAddressObject(2,
            in_CombinedShipment."Sender Name",
            in_CombinedShipment."Sender Name 2",
            in_CombinedShipment."Sender Address",
            in_CombinedShipment."Sender Address 2",
            in_CombinedShipment."Sender Post Code",
            in_NormalizePostCode,
            in_CombinedShipment."Sender City",
            in_CombinedShipment."Sender Country/Region Code",
            in_CombinedShipment."Sender Phone No.",
            in_CombinedShipment."Sender E-Mail",
            in_CombinedShipment."Sender Contact"));

        out_ParentObject.Add('Addresses', Addresses);
    end;

    local procedure CreateAddressObject(in_KindType: Integer;
        in_Name: Text;
        in_Name2: Text;
        in_Address: Text;
        in_Address2: Text;
        in_PostCode: Text;
        in_NormalizePostCode: Boolean;
        in_City: Text;
        in_CountryCode: Text;
        in_Phone: Text;
        in_Email: Text;
        in_Attention: Text): JsonObject
    var
        JObject: JsonObject;
    begin
        if in_NormalizePostCode then
            in_PostCode := this.Utilities.SanitizeText(in_PostCode);

        JObject.Add('Kind', in_KindType);
        JObject.Add('Name1', in_Name);
        if (in_Name2 <> '') then
            JObject.Add('Name2', in_Name2);
        JObject.Add('Street1', in_Address);
        if (in_Address2 <> '') then
            JObject.Add('Street2', in_Address2);
        JObject.Add('PostCode', in_PostCode);
        JObject.Add('City', in_City);
        JObject.Add('CountryCode', in_CountryCode);
        JObject.Add('Phone', in_Phone);
        JObject.Add('Email', in_Email);
        JObject.Add('Attention', in_Attention);

        exit(JObject);
    end;

    local procedure AddLinesPartFromShipmentPackage(
        var out_ParentObject: JsonObject;
        in_Shipment: Record "PVS Job Shipment")
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
        PalletType: Record "PVS Pallet Types";
        Lines: JsonArray;
    begin
        ShipmentPackage.Reset();
        ShipmentPackage.SetRange(ID, in_Shipment.ID);
        ShipmentPackage.SetRange(Job, in_Shipment.Job);
        ShipmentPackage.SetRange(Shipment, in_Shipment.Shipment);
        if ShipmentPackage.FindSet() then
            repeat
                PalletType.Get(ShipmentPackage."Shipping Agent Code", ShipmentPackage."Package Type");

                Lines.Add(this.CreateLineObject(PalletType."External Pallet Code",
                    ShipmentPackage."No. of Packages",
                    ShipmentPackage.Weight,
                    ShipmentPackage.Height,
                    ShipmentPackage.Length,
                    ShipmentPackage.Width,
                    ShipmentPackage."Content Type Code"));
            until ShipmentPackage.Next() = 0;

        out_ParentObject.Add('Lines', Lines);
    end;

    local procedure AddLinesPart(var out_ParentObject: JsonObject; in_CombinedShipment: Record "PVS Combined Shipment Header")
    var
        PalletType: Record "PVS Pallet Types";
        ExternalPalletCode: Code[50];
        Weight: Decimal;
        Quantity: Integer;
        Lines: JsonArray;
    begin
        PalletType.Get(in_CombinedShipment."Shipping Agent Code", in_CombinedShipment."Pallet Type");
        Quantity := in_CombinedShipment."No. Of Pallets";
        Weight := in_CombinedShipment."Weight Per Pallet";
        ExternalPalletCode := PalletType."External Pallet Code";

        Lines.Add(this.CreateLineObject(ExternalPalletCode,
            Quantity,
            Weight,
            0,
            0,
            0,
            in_CombinedShipment."Content Type Code"));

        out_ParentObject.Add('Lines', Lines);
    end;

    local procedure CreateLineObject(in_ExternalPalletCode: Code[50];
        in_Numbers: Integer;
        in_Weight: Decimal;
        in_PackageHeight: Decimal;
        in_PackageLength: Decimal;
        in_PackageWidth: Decimal;
        in_ContentTypeCode: Code[50]): JsonObject
    var
        ContentType: Record "PVS Content Type";
        References: JsonArray;
        JObject, ReferenceObject : JsonObject;
    begin
        JObject.Add('Number', in_Numbers);
        JObject.Add('PkgWeight', this.UnitConversion.ToKg(in_Weight) * 1000);
        JObject.Add('GoodsTypeID', in_ExternalPalletCode);
        JObject.Add('Height', this.UnitConversion.ToCm(in_PackageHeight));
        JObject.Add('Length', this.UnitConversion.ToCm(in_PackageLength));
        JObject.Add('Width', this.UnitConversion.ToCm(in_PackageWidth));

        if in_ContentTypeCode <> '' then begin
            ContentType.Get(in_ContentTypeCode);
            Clear(ReferenceObject);
            ReferenceObject.Add('Kind', 23);
            ReferenceObject.Add('Value', ContentType.Description);
            References.Add(ReferenceObject);
        end;

        if References.Count() > 0 then
            JObject.Add('References', References);

        exit(JObject);
    end;
}