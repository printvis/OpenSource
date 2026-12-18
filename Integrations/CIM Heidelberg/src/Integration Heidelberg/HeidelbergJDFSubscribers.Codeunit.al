codeunit 80590 "PTE Heidelberg JDF Subscribers"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforeDeviceLinkPart', '', false, false)]
    local procedure OnBeforeDeviceLinkPart(ControllerRec: Record "PVS CIM Controller"; ProcessRec: Record "PVS CIM JDF Process"; Partition: Boolean; var IncludePart: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        IncludePart := false;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforePrintingSheetsConditions', '', false, false)]
    local procedure OnBeforePrintingSheetsConditions(ControllerRec: Record "PVS CIM Controller"; ProcessRec: Record "PVS CIM JDF Process"; var IncludeConditions: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        IncludeConditions := false;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforeJobPartColorIntentColorsUsed', '', false, false)]
    local procedure OnBeforeJobPartColorIntentColorsUsed(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; ProductPartRec: Record "PVS CIM JDF Product Part"; Is_Front: Boolean; var ShowColorsUsed: Boolean; var ShowNumColors: Boolean; var SkipColorantLoop: Boolean)
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        ShowNumColors := false;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforeJobPartProcessNodeInfoExit', '', false, false)]
    local procedure OnBeforeJobPartProcessNodeInfoExit(ControllerRec: Record "PVS CIM Controller"; ProcessRec: Record "PVS CIM JDF Process"; Pool: Boolean; var ShouldExit: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        ShouldExit := false;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforeJobPartNodeInfoExit', '', false, false)]
    local procedure OnBeforeJobPartNodeInfoExit(ControllerRec: Record "PVS CIM Controller"; PlanUnitRec: Record "PVS Job Planning Unit"; DeviceRec: Record "PVS CIM Device"; Pool: Boolean; var ShouldExit: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        ShouldExit := false;
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddPrivateNameSpace', '', false, false)]
    local procedure OnAddPrivateNameSpace(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        JDFmgt.NameSpace(in_JDF, 'xmlns:HDM', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('HDM'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Builder", 'OnAddPrivateNameSpaceToJMF', '', false, false)]
    local procedure OnAddPrivateNameSpaceToJMF(var JMFCommand: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Heidelberg" then
            exit;

        JMFCommand.WritePrefix('HDM', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('HDM'));
    end;
}