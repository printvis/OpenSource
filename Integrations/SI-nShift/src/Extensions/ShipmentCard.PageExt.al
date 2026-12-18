pageextension 80533 "SINS Shipment Card" extends "PVS Shipment Card"
{
    layout
    {
        addlast(Sender)
        {
            field("SINS Quick ID"; Rec."SINS Sender Quick ID")
            {
                ApplicationArea = All;
                Editable = false;
                Visible = DeliveryVisible;
            }
        }
    }

    trigger OnOpenPage()
    begin
        DeliveryEnabled := DeliveryShptMgt.IsEnabled();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        DeliveryVisible := DeliveryEnabled and DeliveryShptMgt.IsDelivery(Rec."Shipping Agent Code");
    end;

    var
        DeliveryShptMgt: Codeunit "SINS Delivery Shpt. Mgt.";
        DeliveryEnabled, DeliveryVisible: Boolean;
}