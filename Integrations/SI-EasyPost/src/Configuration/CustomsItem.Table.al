namespace PrintVis.ShippingIntegration.EasyPost.Configuration;

using Microsoft.Foundation.Address;

table 80512 "SIEP Customs Item"
{
    Caption = 'Customs Item';
    DataClassification = CustomerContent;

    fields
    {
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            NotBlank = true;
            ToolTip = 'Specifies the description of the customs item.';
        }
        field(5; "Tariff Number"; Text[100])
        {
            Caption = 'Tariff Number';
            ToolTip = 'Specifies the harmonized tariff number of the customs item.';
        }
        field(6; "Origin Country"; Code[10])
        {
            Caption = 'Origin Country';
            TableRelation = "Country/Region";
            ToolTip = 'Specifies the country/region where the customs item was produced.';
        }
        field(7; Quantity; Decimal)
        {
            BlankZero = true;
            Caption = 'Quantity';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the quantity of the customs item.';
        }
        field(8; Value; Decimal)
        {
            BlankZero = true;
            Caption = 'Value';
            DecimalPlaces = 2 : 2;
            ToolTip = 'Specifies the total value of all units of the customs item line.';
        }
        field(9; Weight; Decimal)
        {
            BlankZero = true;
            Caption = 'Weight';
            CaptionClass = 'PVS,SHIPPKG-WEIGHT';
            DecimalPlaces = 0 : 5;
            ToolTip = 'Specifies the total weight of all units of the customs item line, in the same unit as the package weight.';
        }
        field(10; ID; Integer)
        {
            Caption = 'ID';
        }
        field(11; Job; Integer)
        {
            Caption = 'Job';
        }
        field(12; Shipment; Integer)
        {
            Caption = 'Shipment';
        }
        field(13; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
    }

    keys
    {
        key(PK; ID, Job, Shipment, "Line No.")
        {
            Clustered = true;
        }
    }
}
