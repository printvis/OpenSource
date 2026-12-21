namespace PrintVis.ShippingIntegration.Shipmondo.Configuration;

enum 80550 "SISM Label Format"
{
    value(0; "Not Set")
    {
        Caption = 'Not Set';
    }
    value(10; A4Pdf)
    {
        Caption = 'A4 PDF';
    }
    value(20; Label10x19Pdf)
    {
        Caption = 'Label 10x19 PDF';
    }
    value(30; Label10x19Png)
    {
        Caption = 'Label 10x19 PNG';
    }
    value(40; Label10x19Zpl)
    {
        Caption = 'Label 10x19 ZPL';
    }
    value(50; CompactPng)
    {
        Caption = 'Compact PNG';
    }
    value(60; CompactPdf)
    {
        Caption = 'Compact PDF';
    }
    value(70; CompactZpl)
    {
        Caption = 'Compact ZPL';
    }
}