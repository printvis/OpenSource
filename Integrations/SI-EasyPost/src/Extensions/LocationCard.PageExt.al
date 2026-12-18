namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

using PrintVis.ShippingIntegration.EasyPost.Core;
using System.Utilities;
using Microsoft.Inventory.Location;

pageextension 80510 "SIEP Location Card" extends "Location Card"
{
    layout
    {
        addfirst(AddressDetails)
        {
            field("SIEP Address Verified"; Rec."SIEP Address Verified")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = EasyPostEnabled;
            }
            field("SIEP Address Id"; Rec."SIEP Address Id")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = EasyPostEnabled;
            }
        }
    }

    actions
    {
        addlast(Promoted)
        {
            actionref("SIEP Verify Address Promoted"; "SIEP Verify Address") { }
        }
        addlast(Processing)
        {
            group("SIEP Actions")
            {
                Caption = 'EasyPost';
                ShowAs = SplitButton;

                action("SIEP Verify Address")
                {
                    ApplicationArea = All;
                    Caption = 'Verify Address';
                    Enabled = EasyPostEnabled;
                    Image = ShipAddress;
                    Visible = EasyPostEnabled;

                    trigger OnAction()
                    var
                        EasyPostMgt: Codeunit "SIEP Mgt.";
                    begin
                        if not EasyPostMgt.VerifyAddress(Enum::"PVS Shipping Action"::"SIEP Verify Address", Rec) then
                            ErrorMessageHandler.ShowErrors();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        EasyPostMgt.ActivateErrorHandlingFor(ErrorMessageMgt, ErrorMessageHandler, ErrorContextElement, Rec.RecordId());
    end;

    trigger OnAfterGetRecord()
    begin
        EasyPostEnabled := EasyPostMgt.IsEnabled();
    end;

    var
        ErrorContextElement: Codeunit "Error Context Element";
        ErrorMessageHandler: Codeunit "Error Message Handler";
        ErrorMessageMgt: Codeunit "Error Message Management";
        EasyPostMgt: Codeunit "SIEP Mgt.";
        EasyPostEnabled: Boolean;
}
