namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

using PrintVis.ShippingIntegration.EasyPost.Configuration;
using PrintVis.ShippingIntegration.EasyPost.Enums;

tableextension 80510 "SIEP Job Shipment" extends "PVS Job Shipment"
{
    fields
    {
        field(80510; "SIEP Sender Address Id"; Text[100])
        {
            Caption = 'EasyPost Sender Address Id';
            DataClassification = CustomerContent;
        }
        field(80511; "SIEP Ship-to Address Id"; Text[100])
        {
            Caption = 'EasyPost Address Id';
            DataClassification = CustomerContent;
        }
        field(80512; "SIEP Ship-to Address Verified"; Boolean)
        {
            Caption = 'EasyPost Address Verified';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the ship-to address has been verified by EasyPost.';
        }
        field(80513; "SIEP Predefined Package"; Text[50])
        {
            Caption = 'Predefined Package';
            DataClassification = CustomerContent;
            TableRelation = "SIEP Option".Code where(Type = const("Predefined Package"), "Shipping Agent Code" = field("Shipping Agent Code"));
            ToolTip = 'Specifies the carrier predefined package sent to EasyPost instead of package dimensions.';
        }
        field(80514; "SIEP Rate Id"; Text[100])
        {
            Caption = 'Rate Id';
            DataClassification = SystemMetadata;
        }
        field(80515; "SIEP Customs Certify"; Boolean)
        {
            Caption = 'Customs Certify';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the customs information is certified by the customs signer.';
        }
        field(80516; "SIEP Customs Signer"; Text[100])
        {
            Caption = 'Customs Signer';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the name of the person who certifies the customs information.';
        }
        field(80517; "SIEP Non Delivery Option"; Option)
        {
            Caption = 'Non Delivery Option';
            DataClassification = CustomerContent;
            OptionCaption = 'Return,Abandon';
            OptionMembers = return,abandon;
            ToolTip = 'Specifies whether an undeliverable international shipment is returned or abandoned.';
        }
        field(80518; "SIEP Contents Explanation"; Text[255])
        {
            Caption = 'Contents Explanation';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the description of the contents. Required when the contents type is Other.';
        }
        field(80519; "SIEP Restriction Type"; Enum "SIEP Restriction Type")
        {
            Caption = 'Restriction Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the customs restriction type of the shipment.';
        }
        field(80520; "SIEP Restriction Comments"; Text[100])
        {
            Caption = 'Restriction Comments';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the restriction comments. Required when a restriction type is selected.';
        }
        field(80521; "SIEP Contents Type"; Enum "SIEP Contents Type")
        {
            Caption = 'Contents Type';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the EasyPost customs contents type of the shipment.';
        }
    }
}
