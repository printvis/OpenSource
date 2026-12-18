namespace PrintVis.ShippingIntegration.Shipmondo.Configuration;

enum 80551 "SISM Label Scale By"
{
    Extensible = true;

    value(0; "Not Set")
    {
        Caption = 'Not Set';
    }
    value(1; Height)
    {
        Caption = 'Height';
    }
    value(2; Width)
    {
        Caption = 'Width';
    }
}