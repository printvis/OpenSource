namespace PrintVis.ShippingIntegration.EasyPost.Extensions;
using PrintVis.ShippingIntegration.EasyPost.Configuration;
using PrintVis.ShippingIntegration.EasyPost.Core;

pageextension 80516 "SIEP Shipment Card" extends "PVS Shipment Card"
{
    layout
    {
        addafter("Address Verified")
        {
            field("SIEP Ship-to Address Verified"; Rec."SIEP Ship-to Address Verified")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = IsEasyPostShipment;
            }
        }
        addlast(Details)
        {
            field("SIEP Predefined Package"; Rec."SIEP Predefined Package")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
        }
        addlast(Customs)
        {
            field("SIEP Contents Type"; Rec."SIEP Contents Type")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Contents Explanation"; Rec."SIEP Contents Explanation")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Customs Certify"; Rec."SIEP Customs Certify")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Customs Signer"; Rec."SIEP Customs Signer")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Non Delivery Option"; Rec."SIEP Non Delivery Option")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Restriction Type"; Rec."SIEP Restriction Type")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
            field("SIEP Restriction Comments"; Rec."SIEP Restriction Comments")
            {
                ApplicationArea = All;
                Visible = IsEasyPostShipment;
            }
        }
        addafter(Customs)
        {
            part("SIEP Customs Items"; "SIEP Customs Items")
            {
                ApplicationArea = All;
                SubPageLink = ID = field(ID), Job = field(Job), Shipment = field(Shipment);
                Visible = IsEasyPostShipment;
            }
        }
    }

    actions
    {
        addbefore("SI Create Shipment")
        {
            action("SIEP Verify Address")
            {
                ApplicationArea = All;
                Caption = 'Verify Address';
                Visible = IsEasyPostShipment;
                Image = ShipAddress;

                trigger OnAction()
                var
                    ShippingIntegration: Codeunit "PVS Shipping Integration";
                begin
                    ShippingIntegration.ExecuteShippingAction(Enum::"PVS Shipping Action"::"SIEP Verify Address", Rec);
                end;
            }
        }
        addafter("SI Cancel Shipment")
        {
            action("SIEP Buy Shipment")
            {
                ApplicationArea = All;
                Caption = 'Buy Shipment';
                Visible = IsEasyPostShipment;
                Image = NewTransferOrder;

                trigger OnAction()
                var
                    ShippingIntegration: Codeunit "PVS Shipping Integration";
                begin
                    ShippingIntegration.ExecuteShippingAction(Enum::"PVS Shipping Action"::"SIEP Buy Shipment", Rec);
                end;
            }
        }
        addbefore("SI Create Shipment Promoted")
        {
            actionref("SIEP Verify Address Promoted"; "SIEP Verify Address") { }
        }
        addafter("SI Cancel Shipment Promoted")
        {
            actionref("SIEP Buy Shipment Promoted"; "SIEP Buy Shipment") { }
        }
    }

    trigger OnOpenPage()
    begin
        EasyPostEnabled := EasyPostMgt.IsEnabled();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        IsEasyPostShipment := EasyPostEnabled and EasyPostMgt.IsEasyPost(Rec."Shipping Agent Code");
    end;

    var
        EasyPostMgt: Codeunit "SIEP Mgt.";
        EasyPostEnabled, IsEasyPostShipment: Boolean;
}
