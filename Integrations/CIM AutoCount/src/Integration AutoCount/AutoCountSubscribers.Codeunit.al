codeunit 80621 "PTE AutoCount Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Cost Center Monitor", 'OnBeforeSetCIMDeviceType', '', false, false)]
    local procedure OnBeforeSetCIMDeviceType(var CostCenterMonitor: Record "PVS Cost Center Monitor"; CIMDevice: Record "PVS CIM Device"; var IsHandled: Boolean)
    var
        Controller: Record "PVS CIM Controller";
    begin
        if IsHandled then
            exit;
        if CIMDevice."Controller Code" = '' then
            exit;
        if not Controller.Get(CIMDevice."Controller Code") then
            exit;
        if Controller."CIM System" <> Controller."CIM System"::"PTE AutoCount" then
            exit;

        CostCenterMonitor."Device Type" := CostCenterMonitor."Device Type"::DCM;
        CostCenterMonitor.Modify();
        IsHandled := true;
    end;
}
