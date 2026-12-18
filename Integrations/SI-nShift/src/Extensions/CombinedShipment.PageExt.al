pageextension 80534 "SINS Combined Shipment" extends "PVS Combined Shipment"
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

    trigger OnAfterGetRecord()
    begin
        if ShipShptMgt.IsEnabled() then
            if ShipShptMgt.IsShip(Rec."Shipping Agent Code") then begin
                this.CreateShipmentEnabled := true;
                this.CancelShipmentEnabled := true;
                this.TrackShipmentEnabled := true;
                this.FetchRatesEnabled := true;
                this.ViewRatesEnabled := true;
                this.FetchLabelsEnabled := false;
                this.ViewLabelsEnabled := true;
            end;

        if DeliveryShptMgt.IsEnabled() then
            if DeliveryShptMgt.IsDelivery(Rec."Shipping Agent Code") then begin
                this.CreateShipmentEnabled := true;
                this.CancelShipmentEnabled := true;
                this.TrackShipmentEnabled := true;
                this.FetchRatesEnabled := true;
                this.ViewRatesEnabled := true;
                this.FetchLabelsEnabled := true;
                this.ViewLabelsEnabled := true;
            end;
    end;

    var
        DeliveryShptMgt: Codeunit "SINS Delivery Shpt. Mgt.";
        ShipShptMgt: Codeunit "SINS Ship Shpt. Mgt.";
        DeliveryEnabled, DeliveryVisible: Boolean;
}