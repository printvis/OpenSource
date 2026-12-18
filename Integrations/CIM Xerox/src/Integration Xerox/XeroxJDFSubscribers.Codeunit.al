codeunit 80610 "PTE Xerox JDF Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddVendorSpecificDeviceClass', '', false, false)]
    local procedure OnAddVendorSpecificDeviceClass(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; DeviceRec: Record "PVS CIM Device")
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Xerox" then
            exit;

        if DeviceRec."Device Type" = 'PRT' then
            JDFmgt.Attribute(in_JDF, 'DeviceClass', 'PrinterDestination');
    end;
}