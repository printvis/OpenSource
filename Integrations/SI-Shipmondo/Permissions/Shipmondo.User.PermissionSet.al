namespace PrintVis.ShippingIntegration.Shipmondo.Permissions;

using PrintVis.ShippingIntegration.Shipmondo;
using PrintVis.ShippingIntegration.Shipmondo.API;
using PrintVis.ShippingIntegration.Shipmondo.Configuration;

permissionset 80550 "SISM - User"
{
    Assignable = true;
    Caption = 'PrintVis Shipmondo - User';
    Permissions =
        table "SISM Print Client" = X,
        tabledata "SISM Print Client" = R,
        table "SISM Setup" = X,
        tabledata "SISM Setup" = R,
        codeunit "SISM API Client" = X,
        codeunit "SISM Event Handler" = X,
        codeunit "SISM Implementation" = X,
        codeunit "SISM Mgt" = X,
        codeunit "SISM Req. Builder" = X,
        codeunit "SISM Resp. Handler" = X,
        codeunit "SISM Validation" = X,
        page "SISM Print Clients" = X,
        page "SISM Setup" = X;
}
