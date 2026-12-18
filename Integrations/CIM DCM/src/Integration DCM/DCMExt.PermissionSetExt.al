permissionsetextension 80560 "PTE DCM Ext" extends "PVS 365 CIM"
{
    Permissions =
        TableData "PTE DCM Input Mask" = RIMD,
        TableData "PTE DCM Moxa Entry" = R,
        TableData "PTE DCM Moxa Status" = RIMD,
        Table "PTE DCM Input Mask" = X,
        Table "PTE DCM Moxa Entry" = X,
        Table "PTE DCM Moxa Status" = X,
        Codeunit "PTE DCM Session Looper" = X,
        Codeunit "PTE DCM Error Handler" = X,
        Codeunit "PTE DCM Status Looper" = X,
        Codeunit "PTE DCM Management" = X,
        Codeunit "PTE DCM Subscribers" = X,
        Page "PTE DCM Moxa Status" = X,
        Page "PTE DCM Moxa Entries List" = X,
        Page "PTE DCM Device Input Mask" = X;
}