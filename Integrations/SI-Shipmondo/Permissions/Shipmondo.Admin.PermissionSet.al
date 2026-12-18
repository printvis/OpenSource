namespace PrintVis.ShippingIntegration.Shipmondo.Permissions;

using PrintVis.ShippingIntegration.Shipmondo.Configuration;

permissionset 80551 "SISM - Admin"
{
    Assignable = true;
    Caption = 'PrintVis Shipmondo - Admin';
    IncludedPermissionSets = "SISM - User";
    Permissions =
        tabledata "SISM Print Client" = RIMD,
        tabledata "SISM Setup" = RIMD,
        codeunit "SISM Assisted Setup" = X,
        page "SISM Assisted Setup" = X;
}
