namespace PrintVis.ShippingIntegration.EasyPost.Enums;

enum 80512 "SIEP Contents Type"
{
    Extensible = false;

    value(0; merchandise)
    {
        Caption = 'Merchandise';
    }
    value(1; documents)
    {
        Caption = 'Documents';
    }
    value(2; gift)
    {
        Caption = 'Gift';
    }
    value(3; returned_goods)
    {
        Caption = 'Returned goods';
    }
    value(4; sample)
    {
        Caption = 'Sample';
    }
    value(5; dangerous_goods)
    {
        Caption = 'Dangerous goods';
    }
    value(6; humanitarian_donation)
    {
        Caption = 'Humanitarian donation';
    }
    value(7; other)
    {
        Caption = 'Other';
    }
}
