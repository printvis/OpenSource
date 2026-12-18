codeunit 80570 "PTE Eco3 JDF Subscribers"
{
    local procedure WriteGenericLog(in_TableID: Integer; in_ID: Integer; in_Job: Integer; in_Version: Integer; in_Description: Text; in_URL: Text; in_ErrorMessage1: Text; in_ErrorMessage2: Text; in_ErrorMessage3: Text; in_ErrorMessage4: Text)
    var
        PVSGenericLog: Record "PVS Generic Log";
    begin
        PVSGenericLog.Init();
        PVSGenericLog.Type := PVSGenericLog.Type::Other;
        PVSGenericLog."Entry No." := PVSGenericLog.NextEntryNo();
        PVSGenericLog."Table ID" := in_TableID;
        PVSGenericLog."Primary Key Field 1 Value" := Format(in_ID);
        PVSGenericLog."Primary Key Field 2 Value" := Format(in_Job);
        PVSGenericLog."Primary Key Field 3 Value" := Format(in_Version);
        PVSGenericLog."Other Log Description" := CopyStr(in_Description, 1, MaxStrLen(PVSGenericLog."Other Log Description"));
        PVSGenericLog.URL := CopyStr(in_URL, 1, MaxStrLen(PVSGenericLog.URL));
        PVSGenericLog."Error Message 1" := CopyStr(in_ErrorMessage1, 1, MaxStrLen(PVSGenericLog."Error Message 1"));
        PVSGenericLog."Error Message 2" := CopyStr(in_ErrorMessage2, 1, MaxStrLen(PVSGenericLog."Error Message 2"));
        PVSGenericLog."Error Message 3" := CopyStr(in_ErrorMessage3, 1, MaxStrLen(PVSGenericLog."Error Message 3"));
        PVSGenericLog."Error Message 4" := CopyStr(in_ErrorMessage4, 1, MaxStrLen(PVSGenericLog."Error Message 4"));

        if PVSGenericLog.Insert() then;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Handler", 'OnAfter_Event_OnQueueEntrySubmitted', '', false, true)]
    local procedure GetEco3AckQueueEntryData(var submitQueueEntryAck: Codeunit "PVS CIM JMF Message"; var out_Response: BigText; CommandRec: Record "PVS Workflow Partner Commands")
    var
        Eco3JobID: Text;
        Eco3ProductionCenterURL: Text;
    begin
        Eco3ProductionCenterURL := submitQueueEntryAck.AckGetQueueEntryAgfaProductionCenterURL();
        Eco3JobID := submitQueueEntryAck.AckGetQueueEntryAgfaJobID();

        if Eco3ProductionCenterURL <> '' then
            WriteGenericLog(6010913, CommandRec.ID, CommandRec.Job, CommandRec.Version, 'Eco3 ProductionCenter URL', Eco3ProductionCenterURL, '', '', '', '');

        if Eco3JobID <> '' then
            WriteGenericLog(6010913, CommandRec.ID, CommandRec.Job, CommandRec.Version, 'Eco3 JobID', '', Eco3JobID, '', '', '');
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS CIM Controller", 'PrivateNamespaceOnValidate', '', false, false)]
    local procedure PrivateNamespaceOnValidate(var ControllerRec: Record "PVS CIM Controller")
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then begin
            ControllerRec."PTE Eco3 Use Ticket Template" := false;
            ControllerRec."PTE Eco3 Use Job Descr. Name" := false;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddEco3JobDescriptiveNameFromCase', '', false, false)]
    local procedure OnAddEco3JobDescriptiveNameFromCase(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; JobName: Text)
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;
        if not ControllerRec."PTE Eco3 Use Job Descr. Name" then
            exit;

        JDFmgt.Attribute(in_JDF, 'agfa:JobDescriptiveName', JobName);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddEco3JobDescriptiveNameFromJob', '', false, false)]
    local procedure OnAddEco3JobDescriptiveNameFromJob(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; JobName: Text)
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;
        if not ControllerRec."PTE Eco3 Use Job Descr. Name" then
            exit;

        JDFmgt.Attribute(in_JDF, 'agfa:JobDescriptiveName', JobName);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddProductionTypeTicketTemplateFromConfiguration', '', false, false)]
    local procedure OnAddProductionTypeTicketTemplateFromConfiguration(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; ConfigurationCode: Text)
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;
        if not ControllerRec."PTE Eco3 Use Ticket Template" then
            exit;

        JDFmgt.Attribute(in_JDF, 'agfa:TicketTemplateName', ConfigurationCode);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddProductionTypeTicketTemplateFromProductGroup', '', false, false)]
    local procedure OnAddProductionTypeTicketTemplateFromProductGroup(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; ProductGroup: Text)
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;
        if not ControllerRec."PTE Eco3 Use Ticket Template" then
            exit;

        JDFmgt.Attribute(in_JDF, 'agfa:TicketTemplateName', ProductGroup);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddPrivateNameSpace', '', false, false)]
    local procedure OnAddPrivateNameSpace(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;

        JDFmgt.NameSpace(in_JDF, 'xmlns:agfa', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('agfa'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Builder", 'OnAddPrivateNameSpaceToJMF', '', false, false)]
    local procedure OnAddPrivateNameSpaceToJMF(var JMFCommand: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;

        JMFCommand.WritePrefix('agfa', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('agfa'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnBeforePlateMakingDigitalDelivery', '', false, false)]
    local procedure OnBeforePlateMakingDigitalDelivery(ControllerRec: Record "PVS CIM Controller"; var IncludeDigitalDelivery: Boolean; var IsHandled: Boolean)
    begin
        if IsHandled then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Eco3" then
            exit;

        IncludeDigitalDelivery := false;
        IsHandled := true;
    end;
}