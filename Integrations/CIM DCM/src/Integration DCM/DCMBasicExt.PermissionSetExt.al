permissionsetextension 80563 "PTE DCM Basic Ext" extends "PVS 365 Basic"
{
    Permissions =
        tabledata "PTE DCM Input Mask" = R,
        tabledata "PTE DCM Moxa Status" = R,
        codeunit "PTE DCM Management" = X,
        codeunit "PTE DCM Session Looper" = X,
        codeunit "PTE DCM Error Handler" = X,
        codeunit "PTE DCM Subscribers" = X;
}
