namespace PrintVis.ShippingIntegration.EasyPost.Core;

using Microsoft.Foundation.Shipping;
using Microsoft.Inventory.Location;
using PrintVis.ShippingIntegration.EasyPost;
using PrintVis.ShippingIntegration.EasyPost.Configuration;

codeunit 80516 "SIEP Event Handler"
{
    Access = Internal;
    Permissions = tabledata "SIEP Option" = rd;
    SingleInstance = true;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnExecuteShippingAction', '', false, false)]
    local procedure ShippingIntegrationOnExecuteShippingAction(in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "PVS Shipping Integration";
        in_IsCombinedShipment: Boolean;
        var out_Shipment: Record "PVS Job Shipment";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line";
        var out_Result: Boolean;
        var out_IsHandled: Boolean)
    var
        EasyPostIntegration: Interface "SIEP Integration";
    begin
        if not (in_Integration is "SIEP Integration") then
            exit;

        case in_ShippingAction of
            Enum::"PVS Shipping Action"::"SIEP Verify Address":
                begin
                    EasyPostIntegration := in_Integration as "SIEP Integration";
                    out_Result := this.VerifyAddress(in_ShippingAction,
                        EasyPostIntegration,
                        in_IsCombinedShipment,
                        out_Shipment,
                        out_CombinedShipment,
                        out_CombinedShipmentLine);
                    out_IsHandled := true;
                end;
            Enum::"PVS Shipping Action"::"SIEP Buy Shipment":
                begin
                    EasyPostIntegration := in_Integration as "SIEP Integration";
                    out_Result := this.BuyShipment(in_ShippingAction,
                        EasyPostIntegration,
                        in_IsCombinedShipment,
                        out_Shipment,
                        out_CombinedShipment,
                        out_CombinedShipmentLine);
                    out_IsHandled := true;
                end;
        end;
    end;

    local procedure VerifyAddress(in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "SIEP Integration";
        in_IsCombinedShipment: Boolean;
        var out_Shipment: Record "PVS Job Shipment";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        if in_IsCombinedShipment then
            exit(in_Integration.VerifyAddress(in_ShippingAction, out_CombinedShipment, out_CombinedShipmentLine));
        exit(in_Integration.VerifyAddress(in_ShippingAction, out_Shipment));
    end;

    local procedure BuyShipment(in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "SIEP Integration";
        in_IsCombinedShipment: Boolean;
        var out_Shipment: Record "PVS Job Shipment";
        var out_CombinedShipment: Record "PVS Combined Shipment Header";
        var out_CombinedShipmentLine: Record "PVS Combined Shipment Line"): Boolean
    begin
        if in_IsCombinedShipment then
            exit(in_Integration.BuyShipment(in_ShippingAction, out_CombinedShipment, out_CombinedShipmentLine));
        exit(in_Integration.BuyShipment(in_ShippingAction, out_Shipment));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnRegisterShippingApps', '', true, false)]
    local procedure RegisterEasyPostShippingApp(var out_ShippingApps: Record "PVS Shipping Apps")
    var
        EasyPostSetup: Record "SIEP Setup";
        ShippingIntegrationLbl: Label 'EasyPost (Open Source)';
    begin
        EasyPostSetup.Initialize();

        if EasyPostSetup.Enabled then
            out_ShippingApps.Status := out_ShippingApps.Status::Enabled
        else
            out_ShippingApps.Status := out_ShippingApps.Status::Disabled;

        out_ShippingApps.InsertShippingApp(out_ShippingApps, ShippingIntegrationLbl, EasyPostSetup.RecordId(), Page::"SIEP Setup");
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Sender Code', false, false)]
    local procedure OnAfterValidateJobShipmentSenderCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    var
        SenderAddress: Record "PVS Sender Address";
    begin
        if not SenderAddress.Get(Rec."Sender Code") then
            Clear(SenderAddress);

        Rec."SIEP Sender Address Id" := SenderAddress."SIEP Address Id";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromDefaultAddress', '', false, false)]
    local procedure OnAfterSetSenderAddressFromDefaultAddress(var JobShipment: Record "PVS Job Shipment"; ShippingSetup: Record "PVS Shipping Setup")
    begin
        JobShipment."SIEP Sender Address Id" := ShippingSetup."SIEP Address Id";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromLocation', '', false, false)]
    local procedure OnAfterSetSenderAddressFromLocation(var JobShipment: Record "PVS Job Shipment"; Location: Record Location)
    begin
        JobShipment."SIEP Sender Address Id" := Location."SIEP Address Id";
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterSetSenderAddressFromSenderAddress', '', false, false)]
    local procedure OnAfterSetSenderAddressFromSenderAddress(var JobShipment: Record "PVS Job Shipment"; SenderAddress: Record "PVS Sender Address")
    begin
        JobShipment."SIEP Sender Address Id" := SenderAddress."SIEP Address Id";
    end;

    [EventSubscriber(ObjectType::Table, Database::Location, 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyLocation(var Rec: Record Location; var xRec: Record Location; RunTrigger: Boolean)
    var
        StoredLocation: Record Location;
    begin
        if Rec.IsTemporary() or not RunTrigger then
            exit;
        if not StoredLocation.Get(Rec.Code) then
            exit;
        if this.AddressKey(Rec.Name, Rec."Name 2", Rec.Address, Rec."Address 2", Rec."Post Code", Rec.City, Rec.County, Rec."Country/Region Code") <>
           this.AddressKey(StoredLocation.Name, StoredLocation."Name 2", StoredLocation.Address, StoredLocation."Address 2", StoredLocation."Post Code", StoredLocation.City, StoredLocation.County, StoredLocation."Country/Region Code")
        then begin
            Rec."SIEP Address Id" := '';
            Rec."SIEP Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Sender Address", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifySenderAddress(var Rec: Record "PVS Sender Address"; var xRec: Record "PVS Sender Address"; RunTrigger: Boolean)
    var
        StoredSenderAddress: Record "PVS Sender Address";
    begin
        if Rec.IsTemporary() or not RunTrigger then
            exit;
        if not StoredSenderAddress.Get(Rec.RecordId()) then
            exit;
        if this.AddressKey(Rec.Name, Rec."Name 2", Rec.Address, Rec."Address 2", Rec."Post Code", Rec.City, Rec.County, Rec."Country/Region Code") <>
           this.AddressKey(StoredSenderAddress.Name, StoredSenderAddress."Name 2", StoredSenderAddress.Address, StoredSenderAddress."Address 2", StoredSenderAddress."Post Code", StoredSenderAddress.City, StoredSenderAddress.County, StoredSenderAddress."Country/Region Code")
        then begin
            Rec."SIEP Address Id" := '';
            Rec."SIEP Address Verified" := false;
        end;
    end;

    local procedure AddressKey(in_Name: Text; in_Name2: Text; in_Address: Text; in_Address2: Text; in_PostCode: Text; in_City: Text; in_County: Text; in_CountryCode: Text): Text
    begin
        exit(StrSubstNo('%1|%2|%3|%4|%5|%6|%7|%8', in_Name, in_Name2, in_Address, in_Address2, in_PostCode, in_City, in_County, in_CountryCode));
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Shipping Setup", 'OnBeforeModifyEvent', '', false, false)]
    local procedure OnBeforeModifyShippingSetup(var Rec: Record "PVS Shipping Setup"; var xRec: Record "PVS Shipping Setup"; RunTrigger: Boolean)
    var
        StoredShippingSetup: Record "PVS Shipping Setup";
        EasyPostMgt: Codeunit "SIEP Mgt.";
    begin
        if Rec.IsTemporary() or not RunTrigger then
            exit;

        if not EasyPostMgt.IsEnabled() then
            exit;

        if not StoredShippingSetup.Get(Rec.RecordId()) then
            exit;

        if this.AddressKey(Rec.Name, Rec."Name 2", Rec.Address, Rec."Address 2", Rec."Post Code", Rec.City, Rec.County, Rec."Country/Region Code") <>
           this.AddressKey(StoredShippingSetup.Name, StoredShippingSetup."Name 2", StoredShippingSetup.Address, StoredShippingSetup."Address 2", StoredShippingSetup."Post Code", StoredShippingSetup.City, StoredShippingSetup.County, StoredShippingSetup."Country/Region Code")
        then begin
            Rec."SIEP Address Id" := '';
            Rec."SIEP Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Name', false, false)]
    local procedure OnAfterValidateJobShipmentName(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec.Name <> Rec.Name then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Name 2', false, false)]
    local procedure OnAfterValidateJobShipmentName2(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Name 2" <> Rec."Name 2" then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Address', false, false)]
    local procedure OnAfterValidateJobShipmentAddress(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec.Address <> Rec.Address then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Address 2', false, false)]
    local procedure OnAfterValidateJobShipmentAddress2(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Address 2" <> Rec."Address 2" then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Post Code', false, false)]
    local procedure OnAfterValidateJobShipmentPostCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Post Code" <> Rec."Post Code" then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'City', false, false)]
    local procedure OnAfterValidateJobShipmentCity(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec.City <> Rec.City then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'County', false, false)]
    local procedure OnAfterValidateJobShipmentCounty(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec.County <> Rec.County then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Country/Region Code', false, false)]
    local procedure OnAfterValidateJobShipmentCountryRegionCode(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Country/Region Code" <> Rec."Country/Region Code" then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Ship-to EMail', false, false)]
    local procedure OnAfterValidateJobShipmentShipToEmail(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Ship-to EMail" <> Rec."Ship-to EMail" then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Ship-to PhoneNo.', false, false)]
    local procedure OnAfterValidateJobShipmentShipToPhoneNo(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec."Ship-to PhoneNo." <> Rec."Ship-to PhoneNo." then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS Job Shipment", 'OnAfterValidateEvent', 'Contact', false, false)]
    local procedure OnAfterValidateJobShipmentContact(var Rec: Record "PVS Job Shipment"; var xRec: Record "PVS Job Shipment")
    begin
        if xRec.Contact <> Rec.Contact then begin
            Rec."SIEP Ship-to Address Id" := '';
            Rec."SIEP Ship-to Address Verified" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnBeforeExecuteShippingAction', '', false, false)]
    local procedure ShippingIntegrationOnBeforeExecuteShippingAction(in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "PVS Shipping Integration";
        var out_Shipment: Record "PVS Job Shipment";
        var out_Result: Boolean;
        var out_IsHandled: Boolean)
    var
        EasyPostMgt: Codeunit "SIEP Mgt.";
    begin
        if (in_ShippingAction <> Enum::"PVS Shipping Action"::"View Shipping Rates") then
            exit;

        if not (EasyPostMgt.IsEnabled() and EasyPostMgt.IsEasyPost(out_Shipment."Shipping Agent Code")) then
            exit;

        EasyPostMgt.OpenShipmentRates(out_Shipment, true);

        out_Result := true;
        out_IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shipping Integration Evts.", 'OnAfterExecuteShippingAction', '', false, false)]
    local procedure ShippingIntegrationOnAfterExecuteShippingAction(
        in_ShippingAction: Enum "PVS Shipping Action";
        in_Integration: Interface "PVS Shipping Integration";
        in_IsCombinedShipment: Boolean;
        in_IsBatchMode: Boolean;
       var out_Shipment: Record "PVS Job Shipment";
       var out_CombinedShipment: Record "PVS Combined Shipment Header";
       var out_CombinedShipmentLine: Record "PVS Combined Shipment Line";
       var out_Result: Boolean)
    var
        JobShipmentRate: Record "PVS Job Shipment Rate";
        EasyPostMgt: Codeunit "SIEP Mgt.";
    begin
        if (in_ShippingAction <> Enum::"PVS Shipping Action"::"Create Shipment") or in_IsBatchMode then
            exit;

        if not (EasyPostMgt.IsEnabled() and EasyPostMgt.IsEasyPost(out_Shipment."Shipping Agent Code")) then
            exit;

        JobShipmentRate.SetRange("Source Record ID", out_Shipment.RecordId);
        if JobShipmentRate.IsEmpty() then
            exit;

        Commit();
        EasyPostMgt.OpenShipmentRates(out_Shipment, false);
    end;

    [EventSubscriber(ObjectType::Table, Database::"Shipping Agent", 'OnAfterDeleteEvent', '', false, false)]
    local procedure DeleteEasyPostOptionsOnAfterDeleteShippingAgent(var Rec: Record "Shipping Agent"; RunTrigger: Boolean)
    var
        EasyPostOption: Record "SIEP Option";
    begin
        if Rec.IsTemporary() then
            exit;

        EasyPostOption.SetRange("Shipping Agent Code", Rec.Code);
        EasyPostOption.DeleteAll();
    end;
}
