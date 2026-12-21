namespace PrintVis.ShippingIntegration.Shipmondo;

pageextension 80550 "SISM Shipment Card" extends "PVS Shipment Card"
{
    layout
    {

        addafter(Info)
        {
            group("SISM Shipmondo")
            {
                Caption = 'Shipmondo';
                Visible = ShipmondoVisible;

                field("SISM Printer Name"; Rec."SISM Printer Name")
                {
                    ApplicationArea = All;
                }
                field("SISM Printer Label Format"; Rec."SISM Printer Label Format")
                {
                    ApplicationArea = All;
                }
                field("SISM Printer Hostname"; Rec."SISM Printer Hostname")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        addlast("SI Shipping")
        {
            action("SISM Print Job")
            {
                ApplicationArea = All;
                Caption = 'Print Job';
                Visible = ShipmondoVisible;
                Image = Print;

                trigger OnAction()
                var
                    ShippingIntegration: Codeunit "PVS Shipping Integration";
                begin
                    ShippingIntegration.ExecuteShippingAction(Enum::"PVS Shipping Action"::"SISM Print Job", Rec);
                end;
            }
        }
        addlast("SI Shipping Promoted")
        {
            actionref("SISM Print Job Promoted"; "SISM Print Job") { }
        }
    }

    trigger OnOpenPage()
    begin
        ShipmondoEnabled := ShipmondoMgt.IsEnabled();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        ShipmondoVisible := ShipmondoEnabled and ShipmondoMgt.IsShipmondo(Rec."Shipping Agent Code");
    end;

    var
        ShipmondoMgt: Codeunit "SISM Mgt";
        ShipmondoEnabled, ShipmondoVisible: Boolean;
}