permissionsetextension 80580 "PTE Esko Ext" extends "PVS 365 CIM"
{
    Permissions =
        TableData "PTE Esko Setup" = RIMD,
        TableData "PTE Esko Manufacturing" = RIMD,
        Table "PTE Esko Setup" = X,
        Table "PTE Esko Manufacturing" = X,
        Codeunit "PTE Esko JDF Vendor Mgt" = X,
        Codeunit "PTE Esko JDF Management" = X,
        Codeunit "PTE Esko JDF Subscribers" = X,
        Page "PTE Esko Setup" = X,
        Page "PTE Esko Manufacturing Preview" = X,
        Page "PTE Esko Manufacturing List" = X,
        Page "PTE Esko Manufacturing Card" = X;
}