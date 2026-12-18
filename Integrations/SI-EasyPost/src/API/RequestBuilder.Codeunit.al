namespace PrintVis.ShippingIntegration.EasyPost.API;

using Microsoft.Finance.GeneralLedger.Setup;
using Microsoft.Foundation.Address;
using Microsoft.Foundation.Company;
using Microsoft.Inventory.Location;
using Microsoft.Foundation.Shipping;
using PrintVis.ShippingIntegration.EasyPost.Configuration;
using PrintVis.ShippingIntegration.EasyPost.Enums;

codeunit 80513 "SIEP Request Builder"
{
    procedure CreateVerifyAddressObject(in_RecRef: RecordRef): JsonObject
    var
        Location: Record Location;
        Shipment: Record "PVS Job Shipment";
        SenderAddress: Record "PVS Sender Address";
        ShippingSetup: Record "PVS Shipping Setup";
        FldRef: FieldRef;
        AddressObject: JsonObject;
        RootObject: JsonObject;
        Address: Text;
        Address2: Text;
        AddressId: Text;
        City: Text;
        CountryCode: Text;
        County: Text;
        Email: Text;
        Name: Text;
        Name2: Text;
        Phone: Text;
        PostCode: Text;

    begin
        case in_RecRef.Number of
            Database::"PVS Shipping Setup":
                begin
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("SIEP Address Id"));
                    AddressId := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo(Name));
                    Name := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("Name 2"));
                    Name2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo(Address));
                    Address := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("Address 2"));
                    Address2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("Post Code"));
                    PostCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo(City));
                    City := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo(County));
                    County := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("Country/Region Code"));
                    CountryCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("Phone No."));
                    Phone := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(ShippingSetup.FieldNo("E-Mail"));
                    Email := Format(FldRef.Value);
                end;
            Database::"PVS Sender Address":
                begin
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("SIEP Address Id"));
                    AddressId := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo(Name));
                    Name := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("Name 2"));
                    Name2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo(Address));
                    Address := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("Address 2"));
                    Address2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("Post Code"));
                    PostCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo(City));
                    City := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo(County));
                    County := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("Country/Region Code"));
                    CountryCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("Phone No."));
                    Phone := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(SenderAddress.FieldNo("E-Mail"));
                    Email := Format(FldRef.Value);
                end;
            Database::Location:
                begin
                    FldRef := in_RecRef.Field(Location.FieldNo("SIEP Address Id"));
                    AddressId := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo(Name));
                    Name := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("Name 2"));
                    Name2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo(Address));
                    Address := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("Address 2"));
                    Address2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("Post Code"));
                    PostCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo(City));
                    City := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo(County));
                    County := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("Country/Region Code"));
                    CountryCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("Phone No."));
                    Phone := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Location.FieldNo("E-Mail"));
                    Email := Format(FldRef.Value);
                end;
            Database::"PVS Job Shipment":
                begin
                    FldRef := in_RecRef.Field(Shipment.FieldNo("SIEP Ship-to Address Id"));
                    AddressId := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo(Name));
                    Name := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Name 2"));
                    Name2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo(Address));
                    Address := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Address 2"));
                    Address2 := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Post Code"));
                    PostCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo(City));
                    City := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo(County));
                    County := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Country/Region Code"));
                    CountryCode := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Ship-to PhoneNo."));
                    Phone := Format(FldRef.Value);
                    FldRef := in_RecRef.Field(Shipment.FieldNo("Ship-to EMail"));
                    Email := Format(FldRef.Value);
                end;
        end;

        AddressObject := this.CreateAddressObject(
            AddressId,
            Name,
            Name2,
            Address,
            Address2,
            PostCode,
            City,
            County,
            CountryCode,
            Phone,
            Email,
            true);

        RootObject.Add('address', AddressObject);
        RootObject.Add('verify', true);
        exit(RootObject);
    end;

    procedure CreateCreateOrderObject(
        in_Shipment: Record "PVS Job Shipment";
        in_LabelSize: Enum "SIEP Label Size";
        in_LabelType: Enum "PVS Label Type"): JsonObject
    var
        CarrierAccountsArray, ShipmentsArray : JsonArray;
        FromAddressObject, OrderObject, RootObject, ToAddressObject : JsonObject;
    begin
        FromAddressObject := this.CreateAddressObject(in_Shipment."SIEP Sender Address Id",
            in_Shipment."Sender Name",
            in_Shipment."Name 2",
            in_Shipment."Sender Address",
            in_Shipment."Sender Address 2",
            in_Shipment."Sender Post Code",
            in_Shipment."Sender City",
            '',//in_Shipment.sender coun
            in_Shipment."Sender Country/Region Code",
            in_Shipment."Sender Phone No.",
            in_Shipment."Sender E-Mail",
            false);
        OrderObject.Add('from_address', FromAddressObject);

        ToAddressObject := this.CreateAddressObject(in_Shipment."SIEP Ship-to Address Id",
                    in_Shipment.Name,
                    in_Shipment."Name 2",
                    in_Shipment.Address,
                    in_Shipment."Address 2",
                    in_Shipment."Post Code",
                    in_Shipment.City,
                    in_Shipment.County,
                    in_Shipment."Country/Region Code",
                    in_Shipment."Ship-to PhoneNo.",
                    in_Shipment."Ship-to EMail",
                    false);

        OrderObject.Add('to_address', ToAddressObject);

        if (in_Shipment."Order No." <> '') then
            OrderObject.Add('reference', Format(StrSubstNo('%1-%2', in_Shipment."Order No.", in_Shipment.ID)))
        else
            OrderObject.Add('reference', Format(StrSubstNo('%1-%2', in_Shipment.ID, in_Shipment.ID)));

        CarrierAccountsArray := this.CreateCarrierAccountsArray(in_Shipment."Shipping Agent Code");
        if (CarrierAccountsArray.Count() > 0) then
            OrderObject.Add('carrier_accounts', CarrierAccountsArray);

        this.AddShipmentsArrayFromShipmentLine(ShipmentsArray, in_Shipment, in_LabelSize, in_LabelType);

        OrderObject.add('shipments', ShipmentsArray);

        RootObject.Add('order', OrderObject);

        exit(RootObject);
    end;

    local procedure AddShipmentsArrayFromShipmentLine(
        var out_Shipment: JsonArray;
        in_Shipment: Record "PVS Job Shipment";
        in_LabelSize: Enum "SIEP Label Size";
        in_LabelType: Enum "PVS Label Type"): JsonArray
    var
        ShipmentPackage: Record "PVS Job Shipment Package";
    begin
        ShipmentPackage.Reset();
        ShipmentPackage.SetRange(ID, in_Shipment.ID);
        ShipmentPackage.SetRange(Job, in_Shipment.Job);
        ShipmentPackage.SetRange(Shipment, in_Shipment.Shipment);
        if ShipmentPackage.FindSet() then
            repeat
                this.CreateOrderShipmentBody(
                    out_Shipment,
                    in_Shipment,
                    ShipmentPackage,
                    in_LabelSize,
                    in_LabelType);
            until ShipmentPackage.Next() = 0;
    end;

    procedure CreateBuyOrderBody(in_Shipment: Record "PVS Job Shipment"): JsonObject
    var
        ShippingAgent: Record "Shipping Agent";
        ShippingAgentService: Record "Shipping Agent Services";
        JObject: JsonObject;
    begin
        ShippingAgent.Get(in_Shipment."Shipping Agent Code");
        ShippingAgentService.Get(in_Shipment."Shipping Agent Code", in_Shipment."Shipping Agent Service Code");

        JObject.Add('carrier', ShippingAgent."PVS External ID");
        JObject.Add('service', ShippingAgentService."PVS External Service Id");

        exit(JObject);
    end;

    local procedure CreateOrderShipmentBody(
        var out_Parcels: JsonArray;
        in_Shipment: Record "PVS Job Shipment";
        in_ShipmentPackage: Record "PVS Job Shipment Package";
        in_LabelSize: Enum "SIEP Label Size";
        in_LabelType: Enum "PVS Label Type")
    var
        Counter: Integer;
        Options, Parcel, ParcelObject : JsonObject;
    begin
        for Counter := 1 to in_ShipmentPackage."No. of Packages" do begin

            Clear(Parcel);
            ParcelObject := this.CreateParcelBody(
                in_ShipmentPackage.Length,
                in_ShipmentPackage.Width,
                in_ShipmentPackage.Height,
                in_ShipmentPackage.Weight,
                in_Shipment."SIEP Predefined Package");

            Parcel.Add('parcel', ParcelObject);

            Clear(Options);
            Options.Add('label_format', this.GetLabelFormat(in_LabelType));
            Options.Add('label_size', format(in_LabelSize));
            Options.Add('payment', this.CreatePaymentObject(in_Shipment));
            Options.Add('print_custom_1', in_Shipment."Label Reference 1");
            Options.Add('print_custom_2', in_Shipment."Label Reference 2");
            Options.Add('print_custom_3', in_Shipment."Label Reference 3");
            if in_Shipment."Reference Code 1" <> '' then
                Options.Add('print_custom_1_code', in_Shipment."Reference Code 1");
            if in_Shipment."Reference Code 2" <> '' then
                Options.Add('print_custom_2_code', in_Shipment."Reference Code 2");
            if in_Shipment."Reference Code 3" <> '' then
                Options.Add('print_custom_3_code', in_Shipment."Reference Code 3");
            Parcel.Add('options', Options);

            if this.IsInternational(in_Shipment) then
                Parcel.Add('customs_info', this.CreateCustomsInfoBody(in_Shipment));

            Parcel.Add('reference', StrSubstNo('%1-%2', in_ShipmentPackage."Line No.", Counter));

            out_Parcels.Add(Parcel);
        end;
    end;

    procedure CreateCustomsInfoBody(in_Shipment: Record "PVS Job Shipment"): JsonObject
    var
        ContentsType: Enum "SIEP Contents Type";
        RestrictionType: Enum "SIEP Restriction Type";
        JObject: JsonObject;
    begin
        ContentsType := in_Shipment."SIEP Contents Type";
        RestrictionType := in_Shipment."SIEP Restriction Type";
        JObject.Add('contents_type', ContentsType.Names().Get(ContentsType.Ordinals().IndexOf(ContentsType.AsInteger())));
        JObject.Add('contents_explanation', in_Shipment."SIEP Contents Explanation");
        JObject.Add('customs_certify', in_Shipment."SIEP Customs Certify");
        JObject.Add('customs_signer', in_Shipment."SIEP Customs Signer");
        if in_Shipment."SIEP Non Delivery Option" = in_Shipment."SIEP Non Delivery Option"::abandon then
            JObject.Add('non_delivery_option', 'abandon')
        else
            JObject.Add('non_delivery_option', 'return');
        JObject.Add('restriction_type', RestrictionType.Names().Get(RestrictionType.Ordinals().IndexOf(RestrictionType.AsInteger())));
        if RestrictionType <> RestrictionType::none then
            JObject.Add('restriction_comments', in_Shipment."SIEP Restriction Comments");
        JObject.Add('customs_items', this.GetCustomsItems(in_Shipment));
        exit(JObject);
    end;

    local procedure GetCustomsItems(in_Shipment: Record "PVS Job Shipment"): JsonArray
    var
        GLSetup: Record "General Ledger Setup";
        CustomsItem: Record "SIEP Customs Item";
        JArray: JsonArray;
        JObject: JsonObject;
    begin
        if not GLSetup.Get() then
            Clear(GLSetup);

        CustomsItem.SetRange(ID, in_Shipment.ID);
        CustomsItem.SetRange(Job, in_Shipment.Job);
        CustomsItem.SetRange(Shipment, in_Shipment.Shipment);
        if CustomsItem.FindSet() then
            repeat
                Clear(JObject);
                JObject.Add('description', CustomsItem.Description);
                JObject.Add('quantity', CustomsItem.Quantity);
                JObject.Add('value', CustomsItem.Value);
                if GLSetup."LCY Code" <> '' then
                    JObject.Add('currency', GLSetup."LCY Code");
                JObject.Add('weight', this.ToOunces(CustomsItem.Weight));
                if CustomsItem."Tariff Number" <> '' then
                    JObject.Add('hs_tariff_number', CustomsItem."Tariff Number");
                JObject.Add('origin_country', this.GetIsoCountryCode(CustomsItem."Origin Country"));
                JArray.Add(JObject);
            until CustomsItem.Next() = 0;
        exit(JArray);
    end;

    procedure GetIsoCountryCode(in_CountryCode: Code[10]): Text
    var
        CompanyInformation: Record "Company Information";
        CountryRegion: Record "Country/Region";
    begin
        if (in_CountryCode = '') and CompanyInformation.Get() then
            in_CountryCode := CompanyInformation."Country/Region Code";
        if CountryRegion.Get(in_CountryCode) and (CountryRegion."ISO Code" <> '') then
            exit(CountryRegion."ISO Code");
        exit(in_CountryCode);
    end;

    procedure IsInternational(in_Shipment: Record "PVS Job Shipment"): Boolean
    begin
        exit(this.GetIsoCountryCode(in_Shipment."Sender Country/Region Code") <> this.GetIsoCountryCode(in_Shipment."Country/Region Code"));
    end;

    procedure GetLabelFormat(in_LabelType: Enum "PVS Label Type"): Text
    begin
        case in_LabelType of
            in_LabelType::PNG:
                exit('PNG');
            in_LabelType::PDF:
                exit('PDF');
            in_LabelType::ZPL:
                exit('ZPL');
            in_LabelType::EPL:
                exit('EPL2');
        end;
    end;

    procedure ToOunces(in_Weight: Decimal): Decimal
    var
        PVSOption: Codeunit "PVS Option";
    begin
        if PVSOption.IsImperial() then
            exit(Round(in_Weight * 16, 0.1, '>'));
        exit(Round(in_Weight * 35.274, 0.1, '>'));
    end;

    procedure ToInches(in_Length: Decimal): Decimal
    var
        PVSOption: Codeunit "PVS Option";
    begin
        if PVSOption.IsImperial() then
            exit(Round(in_Length, 0.1, '>'));
        exit(Round(in_Length / 2.54, 0.1, '>'));
    end;

    local procedure CreateParcelBody(
        in_PackageLength: Decimal;
        in_PackageWidth: Decimal;
        in_PackageHeight: Decimal;
        in_PackageWeight: Decimal;
        in_PredefinedPackage: Text): JsonObject
    var
        Height, Length, Weight, Width : Decimal;
        JObject: JsonObject;
    begin
        Length := this.ToInches(in_PackageLength);
        Width := this.ToInches(in_PackageWidth);
        Height := this.ToInches(in_PackageHeight);
        Weight := this.ToOunces(in_PackageWeight);

        if Length <> 0 then
            JObject.Add('length', Length);
        if Width <> 0 then
            JObject.Add('width', Width);
        if Height <> 0 then
            JObject.Add('height', Height);

        JObject.Add('weight', Weight);

        if in_PredefinedPackage <> '' then
            JObject.Add('predefined_package', in_PredefinedPackage);

        exit(JObject);
    end;

    procedure CreatePaymentObject(in_JobShipment: Record "PVS Job Shipment"): JsonObject
    var
        PaymentObject: JsonObject;
    begin
        case in_JobShipment."Payment Type" of
            in_JobShipment."Payment Type"::SENDER:
                PaymentObject.Add('type', 'SENDER');
            in_JobShipment."Payment Type"::RECEIVER:
                PaymentObject.Add('type', 'RECEIVER');
            in_JobShipment."Payment Type"::THIRD_PARTY:
                PaymentObject.Add('type', 'THIRD_PARTY');
        end;

        if in_JobShipment."Payment Type" in [in_JobShipment."Payment Type"::RECEIVER, in_JobShipment."Payment Type"::THIRD_PARTY] then begin
            PaymentObject.Add('account', in_JobShipment."Payment Account No.");
            PaymentObject.Add('country', this.GetIsoCountryCode(in_JobShipment."Payment Country/Region"));
            PaymentObject.Add('postal_code', in_JobShipment."Payment Postal Code");
        end;

        exit(PaymentObject);
    end;

    local procedure CreateAddressObject(in_AddressId: Text;
        in_Name: Text;
        in_Name2: Text;
        in_Address: Text;
        in_Address2: Text;
        in_PostCode: Text;
        in_City: Text;
        in_County: Text;
        in_CountryCode: Text;
        in_Phone: Text;
        in_Email: Text;
        in_verify: Boolean): JsonObject
    var
        JObject: JsonObject;
    begin
        if (in_AddressId <> '') and (not in_verify) then
            JObject.Add('id', in_AddressId)
        else begin
            JObject.Add('street1', in_Address);
            if (in_Address2 <> '') then
                JObject.Add('street2', in_Address2);
            JObject.Add('city', in_City);
            JObject.Add('state', in_County);
            JObject.Add('zip', in_PostCode);
            JObject.Add('country', this.GetIsoCountryCode(CopyStr(in_CountryCode, 1, 10)));
            JObject.Add('name', in_Name);
            // JObject.Add('company', contact/);
            JObject.Add('phone', in_Phone);
            JObject.Add('email', in_Email);
        end;

        exit(JObject);
    end;

    local procedure CreateCarrierAccountsArray(in_ShippingAgentCode: Code[10]): JsonArray
    var
        ShippingAgent: Record "Shipping Agent";
        AccountsJArray: JsonArray;
    begin
        if in_ShippingAgentCode <> '' then
            if ShippingAgent.Get(in_ShippingAgentCode) then
                if ShippingAgent."PVS Carrier Account ID" <> '' then
                    AccountsJArray.Add(ShippingAgent."PVS Carrier Account ID");

        exit(AccountsJArray);
    end;
}