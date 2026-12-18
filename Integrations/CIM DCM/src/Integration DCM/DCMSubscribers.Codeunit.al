codeunit 80564 "PTE DCM Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Job Queue - CIM/DCM", 'OnGetDCMSessionLooperId', '', false, false)]
    local procedure OnGetDCMSessionLooperId(var DCMSessionLooperId: Integer)
    begin
        DCMSessionLooperId := Codeunit::"PTE DCM Session Looper";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shop Floor Management", 'Find_DCMDevice', '', false, false)]
    local procedure FindDCMDevice(inCostCenterCode: Code[20]; var IsFound: Boolean; var IsHandled: Boolean)
    var
        CostCenterRec: Record "PVS Cost Center";
        CIMDeviceRec: Record "PVS CIM Device";
        DCMManagement: Codeunit "PTE DCM Management";
    begin
        if IsHandled then
            exit;
        IsFound := false;
        if CostCenterRec.Get(inCostCenterCode) then
            if CIMDeviceRec.Get(CostCenterRec."PVS CIM Device Code") and (CostCenterRec."PVS CIM Device Code" <> '') then
                IsFound := DCMManagement.IsDCMDevice(CIMDeviceRec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Shop Floor Management", 'Find_DCMSwitches', '', false, false)]
    local procedure FindDCMSwitches(inCostCenterCode: Code[20]; var IsFound: Boolean)
    var
        CostCenterRec: Record "PVS Cost Center";
        CIMDeviceRec: Record "PVS CIM Device";
        DCMManagement: Codeunit "PTE DCM Management";
    begin
        IsFound := false;
        if CostCenterRec.Get(inCostCenterCode) then
            if CIMDeviceRec.Get(CostCenterRec."PVS CIM Device Code") and (CostCenterRec."PVS CIM Device Code" <> '') then
                if DCMManagement.IsDCMDevice(CIMDeviceRec) then
                    IsFound := CIMDeviceRec."Enable Switches";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Cost Center Monitor Mgt", 'OnAfterSetCostCenterMonitorValue', '', false, false)]
    local procedure OnAfterSetCostCenterMonitorValue(var Rec: Record "PVS Cost Center Monitor")
    var
        DCMMoxaStatus: Record "PTE DCM Moxa Status";
        CIMDevice: Record "PVS CIM Device";
        CostCenter: Record "PVS Cost Center";
    begin
        if Rec."Device Type" <> Rec."Device Type"::DCM then
            exit;

        if CostCenter.Get(Rec."Cost Center Code") then;
        if CostCenter."PVS CIM Device Code" <> '' then
            if CIMDevice.Get(CostCenter."PVS CIM Device Code") then
                Rec."Max Speed" := CIMDevice."Max Speed";

        if DCMMoxaStatus.Get(Rec."Cost Center Code") then
            Rec."Current Speed" := Round(DCMMoxaStatus."PTE DCM Running Speed", 1, '=')
        else
            Rec."Current Speed" := 0;

        Rec.Modify();
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Webservice", 'OnWriteMoxa', '', false, false)]
    local procedure OnWriteMoxa(inDatastring: Text; inControllerCode: Text; var IsHandled: Boolean)
    var
        DCMMoxaEntry: Record "PTE DCM Moxa Entry";
    begin
        if IsHandled then
            exit;

        DCMMoxaEntry.Init();
        DCMMoxaEntry."PTE DCM CIM Controller Code" := inControllerCode;
        DCMMoxaEntry."PTE DCM Data String" := inDatastring;
        DCMMoxaEntry."PTE DCM DateTime (Added)" := CurrentDateTime();
        DCMMoxaEntry."PTE DCM Time Milliseconds" := Time() - 000000T;
        DCMMoxaEntry.Insert(true);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Page, Page::"PVS Shop Floor Machine Counter", 'OnGetDeviceStatus', '', false, false)]
    local procedure OnGetDeviceStatus(ShopFloorCounter: Record "PVS Shop Floor Machine Counter"; var DeviceStatus: Text)
    var
        DCMInputMask: Record "PTE DCM Input Mask";
    begin
        DCMInputMask.SetRange("PTE DCM Entry No.", ShopFloorCounter."Last Input Mask Entry");
        if DCMInputMask.FindFirst() then
            DeviceStatus := Format(DCMInputMask."PTE DCM Device Status");
    end;
}
