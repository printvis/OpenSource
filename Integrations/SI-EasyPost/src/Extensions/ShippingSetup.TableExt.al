namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

tableextension 80515 "SIEP Shipping Setup" extends "PVS Shipping Setup"
{
    fields
    {
        field(80510; "SIEP Address Id"; Text[100])
        {
            Caption = 'Address Id';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the EasyPost ID of the verified address.';
        }
        field(80511; "SIEP Address Verified"; Boolean)
        {
            Caption = 'Address Verified';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the address has been verified by EasyPost.';
        }
    }
}