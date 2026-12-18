namespace PrintVis.ShippingIntegration.EasyPost.Enums;

enum 80510 "SIEP Restriction Type"
{
    Extensible = true;

    value(0; "none")
    {
        Caption = ' ';
    }
    value(10; other)
    {
        Caption = 'Other';
    }
    value(20; quarantine)
    {
        Caption = 'Quarantine';
    }
    value(3; sanitary_phytosanitary_inspection)
    {
        Caption = 'Sanitary phytosanitary inspection';
    }
}
