namespace PrintVis.ShippingIntegration.EasyPost.Configuration;

page 80512 "SIEP Customs Items"
{
    ApplicationArea = All;
    AutoSplitKey = true;
    Caption = 'Customs Items';
    DelayedInsert = true;
    LinksAllowed = false;
    PageType = ListPart;
    SourceTable = "SIEP Customs Item";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Description; Rec.Description)
                {
                    ShowMandatory = true;
                }
                field("Tariff Number"; Rec."Tariff Number") { }
                field("Origin Country"; Rec."Origin Country") { }
                field(Quantity; Rec.Quantity) { }
                field(Value; Rec.Value) { }
                field(Weight; Rec.Weight) { }
            }
        }
    }
}
