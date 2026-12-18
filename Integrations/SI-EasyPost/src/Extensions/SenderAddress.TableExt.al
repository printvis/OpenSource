namespace PrintVis.ShippingIntegration.EasyPost.Extensions;

tableextension 80514 "SIEP Sender Address" extends "PVS Sender Address"
{
    fields
    {
        field(80510; "SIEP Address Verified"; Boolean)
        {
            Caption = 'Address Verified';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies whether the address has been verified by EasyPost.';
        }
        field(80511; "SIEP Address Id"; Text[100])
        {
            Caption = 'EasyPost Address Id';
            DataClassification = CustomerContent;
            ToolTip = 'Specifies the EasyPost ID of the verified address.';
        }
    }
}