namespace PrintVis.ShippingIntegration.EasyPost.Permissions;

using PrintVis.ShippingIntegration.EasyPost.API;
using PrintVis.ShippingIntegration.EasyPost.Configuration;
using PrintVis.ShippingIntegration.EasyPost.Core;

permissionset 80511 "SIEP - User"
{
    Assignable = true;
    Caption = 'PrintVis EasyPost - User';
    Permissions =
        table "SIEP Customs Item" = X,
        tabledata "SIEP Customs Item" = RIMD,
        table "SIEP Option" = X,
        tabledata "SIEP Option" = R,
        table "SIEP Setup" = X,
        tabledata "SIEP Setup" = R,
        codeunit "SIEP API Client" = X,
        codeunit "SIEP Event Handler" = X,
        codeunit "SIEP Implementation" = X,
        codeunit "SIEP Mgt." = X,
        codeunit "SIEP Request Builder" = X,
        codeunit "SIEP Resp. Handler" = X,
        codeunit "SIEP Validator" = X,
        page "SIEP Customs Items" = X,
        page "SIEP Options" = X,
        page "SIEP Setup" = X;
}
