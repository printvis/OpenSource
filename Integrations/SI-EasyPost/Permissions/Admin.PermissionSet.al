namespace PrintVis.ShippingIntegration.EasyPost.Permissions;

using PrintVis.ShippingIntegration.EasyPost.Configuration;

permissionset 80510 "SIEP - Admin"
{
    Assignable = true;
    Caption = 'PrintVis EasyPost - Admin';
    IncludedPermissionSets = "SIEP - User";
    Permissions =
        tabledata "SIEP Customs Item" = RIMD,
        tabledata "SIEP Option" = RIMD,
        tabledata "SIEP Setup" = RIMD;
}
