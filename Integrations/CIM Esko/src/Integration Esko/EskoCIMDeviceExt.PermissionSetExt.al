permissionsetextension 80581 "PTE Esko CIM Device Ext" extends "PVSPV-BC CIM-DEVICE"
{
    Permissions =
        page "PTE Esko Manufacturing Card" = X,
        page "PTE Esko Manufacturing List" = X,
        page "PTE Esko Manufacturing Preview" = X,
        page "PTE Esko Setup" = X,
        tabledata "PTE Esko Manufacturing" = RIMD,
        tabledata "PTE Esko Setup" = RIMD;
}
