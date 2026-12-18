permissionsetextension 80561 "PTE DCM CIM Device Ext" extends "PVSPV-BC CIM-DEVICE"
{
    Permissions =
        page "PTE DCM Device Input Mask" = X,
        tabledata "PTE DCM Input Mask" = RIMD,
        tabledata "PTE DCM Moxa Status" = RIMD;
}
