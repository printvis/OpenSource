Codeunit 80581 "PTE Esko JDF Subscribers"

{
    SingleInstance = true;

    var

        JDFmgt: Codeunit "PVS CIM JDF Management2";
        TempNameSpaces: Record "PVS NameSpaces" temporary;
        TempIntermediateNameSpaces: Record "PVS NameSpaces" temporary;

    [EventSubscriber(ObjectType::Table, Database::"PVS CIM Controller", 'OnDetermineReuseSubscriptionId', '', false, false)]
    local procedure OnDetermineReuseSubscriptionId(CIMSetup: Record "PVS CIM Setup"; var ReuseSubscriptionId: Boolean)
    begin
        if CIMSetup."PTEEskoIsJDFIntegrationActive"() then
            ReuseSubscriptionId := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnIsIntegrationTask', '', false, false)]
    local procedure OnIsIntegrationTask(Command: Enum "PVS CIM Partner Command"; var IsTask: Boolean)
    begin
        if Command = Command::"PTE Esko Task" then
            IsTask := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnIsIntegrationTaskEntry', '', false, false)]
    local procedure OnIsIntegrationTaskEntry(EntryType: Enum "PVS CIM Partner Command Entry Type"; var IsTask: Boolean)
    begin
        if EntryType = EntryType::"PTE Esko Task" then
            IsTask := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnSetIntegrationJobCommand', '', false, false)]
    local procedure OnSetIntegrationJobCommand(SourceCommand: Record "PVS Workflow Partner Commands"; var JobCommand: Record "PVS Workflow Partner Commands")
    begin
        if SourceCommand.Command = SourceCommand.Command::"PTE Esko Send Task" then
            JobCommand.Command := JobCommand.Command::"PTE Esko Task";
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnAddIntegrationSubmitCommands', '', false, false)]
    local procedure OnAddIntegrationSubmitCommands(var CommandFilter: Text)
    var
        Command: Enum "PVS CIM Partner Command";
    begin
        CommandFilter += StrSubstNo('|%1', Command::"PTE Esko Task");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnAfterStandardCommandProcessed', '', false, false)]
    local procedure OnAfterStandardCommandProcessed(var Command: Record "PVS Workflow Partner Commands")
    begin
        Clear(Command."PTE Esko BackStage Ticket Name");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnProcessIntegrationCommand', '', false, false)]
    local procedure OnProcessIntegrationCommand(var Command: Record "PVS Workflow Partner Commands"; var BuildJob: Boolean)
    var
        CIMManagement: Codeunit "PVS CIM Management";
    begin
        case Command.Command of
            Command.Command::"PTE Esko Send Task":
                CIMManagement.Create_Item_EskoTask_Command(Command);
            Command.Command::"PTE Esko Task":
                BuildJob := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Management2", 'OnBuildIntegrationStructure', '', false, false)]
    local procedure OnBuildIntegrationStructure(var JDF: Codeunit "PVS CIM JDF Document"; JobRec: Record "PVS Job"; CurrentJobID: Text; var CommandRec: Record "PVS Workflow Partner Commands"; ControllerRec: Record "PVS CIM Controller"; DeviceRec: Record "PVS CIM Device"; var ErrorText: Text; var IsHandled: Boolean)
    var
        EskoMgt: Codeunit "PTE Esko JDF Management";
    begin
        if IsHandled then
            exit;
        EskoMgt.Esko_Structure(JDF, JobRec, CurrentJobID, CommandRec, ControllerRec, DeviceRec, ErrorText);
        IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnAssignWorkflowPartnerTicketName', '', false, false)]
    local procedure OnAssignWorkflowPartnerTicketName(var in_PVSWorkflowPartnerCommand: Record "PVS Workflow Partner Commands")
    var
        PVSCIMSetup: Record "PVS CIM Setup";
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
    begin
        if not PVSCIMSetup.FindFirst() then
            exit;
        if not PVSCIMSetup."PTEEskoIsJDFIntegrationActive"() then
            exit;

        in_PVSWorkflowPartnerCommand."PTE Esko BackStage Ticket Name" := CopyStr(PVSJDFVendorManagement.Esko_WorkflowPartnerCommand_Get_WorkflowTicketName(in_PVSWorkflowPartnerCommand), 1, MaxStrLen(in_PVSWorkflowPartnerCommand."PTE Esko BackStage Ticket Name"));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Subscribers", 'OnSendWorkflowPartnerRemoveJob', '', false, false)]
    local procedure OnSendWorkflowPartnerRemoveJob(var in_CaseRec: Record "PVS Case")
    var
        PVSCIMSetup: Record "PVS CIM Setup";
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
    begin
        if not PVSCIMSetup.FindFirst() then
            exit;
        if not PVSCIMSetup."PTEEskoIsJDFIntegrationActive"() then
            exit;

        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_RemoveJob(in_CaseRec);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Response Management", 'OnBeforeSetProductStatus', '', false, false)]
    local procedure OnBeforeSetProductStatus(var in_ResponseRec: Record "PVS Workflow Partner Responses"; var isHandled: Boolean)
    var
        ControllerRec: Record "PVS CIM Controller";
        ItemRec: Record Item;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        ProductID: Text;
        PageStatus: Text;
        SearchEskoBackLbl: Label '_Back', Locked = true;
        IsBackResource: Boolean;
    begin
        if not ControllerRec.Get(in_ResponseRec."Controller Code") then
            exit;
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        ProductID := in_ResponseRec."Resource ProductID";
        PageStatus := in_ResponseRec."Resource ResourceName";
        if StrPos(ProductID, SearchEskoBackLbl) <> 0 then begin
            ProductID := CopyStr(ProductID, 1, StrPos(ProductID, SearchEskoBackLbl) - 1);
            IsBackResource := true;
        end;

        if (PageStatus = '') or not ItemRec.Get(ProductID) then
            exit;

        if IsBackResource then
            PVSJDFVendorManagement.Esko_Set_ItemAttribute_ProductStatus_Back_Value(ItemRec."No.", PageStatus)
        else begin
            PVSJDFVendorManagement.Esko_Set_ItemAttribute_ProductStatus_Value(ItemRec."No.", PageStatus);
            PVSJDFVendorManagement.Esko_Set_ItemAttribute_ProductStatus_Front_Value(ItemRec."No.", PageStatus);
        end;

        in_ResponseRec."PVS Status" := in_ResponseRec."PVS Status"::Processed;
        isHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::Item, 'OnAfterValidateEvent', 'PVS Customer No.', true, false)]
    local procedure PVS_T27_OnBeforeValidateEvent_PVSCustomerNo(var Rec: Record Item; var xRec: Record Item; CurrFieldNo: Integer)
    var
        CustomerRec: Record Customer;
        ContactRec: Record Contact;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
    begin
        if CurrFieldNo <> Rec.FieldNo("PVS Customer No.") then
            exit;

        if Rec."PVS Customer No." = xRec."PVS Customer No." then
            exit;

        PVSJDFVendorManagement.Esko_Set_ItemAttribute_ApprovalRef1_Value(Rec."No.", '');
        PVSJDFVendorManagement.Esko_Set_ItemAttribute_ApprovalRef2_Value(Rec."No.", '');

        if CustomerRec.Get(Rec."PVS Customer No.") then begin
            if CustomerRec."Primary Contact No." <> '' then
                if ContactRec.Get(CustomerRec."Primary Contact No.") then
                    if ContactRec."E-Mail" <> '' then
                        PVSJDFVendorManagement.Esko_Set_ItemAttribute_ApprovalRef1_Value(Rec."No.", ContactRec."E-Mail");
            if CustomerRec."E-Mail" <> '' then
                PVSJDFVendorManagement.Esko_Set_ItemAttribute_ApprovalRef2_Value(Rec."No.", CustomerRec."E-Mail");
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Builder", 'On_Build_QueryResource_ResourceQuParams', '', false, true)]
    local procedure PVS_Esko_CU6010924_On_Build_QueryResource_ResourceQuParams(var JMFCommand: Codeunit "PVS CIM JDF Document")
    var
        PVSColorBooks: Record "PVS Color Books";
        PVSSingleInstance: Codeunit "PVS SingleInstance";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        Namespace: Text;
        ColorBookCode: Code[20];
    begin
        ColorBookCode := PVSSingleInstance.Get_Global_ColorBooks();
        if not PVSColorBooks.Get(ColorBookCode) then
            exit;

        Namespace := 'eg';

        JMFCommand.AppendChildNS('Filter', '', Namespace, PVSCIMGenericFunctions.Get_Private_NameSpace_URL(Namespace));
        JMFCommand.WriteAttrib('Path', 'ColorBook');
        JMFCommand.WriteAttrib('Value', PVSColorBooks."Color Book Name");
        JMFCommand.FindParent();
    end;

    [EventSubscriber(ObjectType::Table, Database::"PVS CIM Controller", 'PrivateNamespaceOnValidate', '', false, false)]
    local procedure PrivateNamespaceOnValidate(var ControllerRec: Record "PVS CIM Controller")
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then begin
            ControllerRec."PTE Esko Label PrePress Wkfl." := '';
            ControllerRec."PTE Esko Label Prod. Workflow" := '';
        end;

        if ControllerRec."Private Namespace" = ControllerRec."Private Namespace"::"PTE Esko" then begin
            ControllerRec."JMF AcknowledgeURL Attribute" := false;
            ControllerRec."JMF WatchURL Attribute" := false;
            ControllerRec."PTE Esko Label PrePress Wkfl." := '/swft/MISINTEGRATION_product_pdf_upload_v2';
            ControllerRec."PTE Esko Label Prod. Workflow" := '/swft/MISINTEGRATION_production_workflow_v2';
        end else begin
            ControllerRec."JMF AcknowledgeURL Attribute" := true;
            ControllerRec."JMF WatchURL Attribute" := true;
        end;
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddJobInfoComments', '', false, false)]
    local procedure OnAddJobInfoComments(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; CommandRec: Record "PVS Workflow Partner Commands")
    var
        Text014: Label 'Esko BackStage Ticket Name: %1';
        Text015: Label 'Esko BackStage Task Type: %1';
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        in_JDF.Create_Comment('');
        in_JDF.Create_Comment('EskoIntegration');
        in_JDF.Create_Comment(StrSubstNo(Text014, CommandRec."PTE Esko BackStage Ticket Name"));
        in_JDF.Create_Comment(StrSubstNo(Text015, CommandRec."PTE Esko BackStage Task Type"));
        in_JDF.Create_Comment('EskoIntegration');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAfterJobInfoDescription', '', false, false)]
    local procedure OnAfterJobInfoDescription(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; CommandRec: Record "PVS Workflow Partner Commands"; SetupRec: Record "PVS CIM Setup"; EncodedTimeStamp: Text)
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        FullComment: Text;
        Char10: Char;
        Char13: Char;
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        Char10 := 10;
        Char13 := 13;
        FullComment := Format(CommandRec."Entry Type");
        FullComment := DelChr(FullComment, '<>', Format(Char10));
        FullComment := DelChr(FullComment, '<>', Format(Char13));
        FullComment := DelChr(FullComment, '<>', Format(Char10));
        FullComment := DelChr(FullComment, '<>', Format(Char13));
        FullComment := DelChr(FullComment, '<>', Format(Char10));
        FullComment := DelChr(FullComment, '<>', Format(Char13));

        in_JDF.Create_Comment('EskoIntegration');
        JDFmgt.ElementWithValue(in_JDF, 'Comment', FullComment);
        JDFmgt.Attribute(in_JDF, 'AgentName', PVSCIMGenericFunctions.Get_PVS_AgentName());
        JDFmgt.Attribute(in_JDF, 'AgentVersion', PVSCIMGenericFunctions.Get_PVS_AgentVersion(false));
        if SetupRec."JDF Version" = SetupRec."JDF Version"::"1.3" then
            JDFmgt.Attribute(in_JDF, 'Author', PVSCIMGenericFunctions.Get_PVS_Author());
        JDFmgt.Attribute(in_JDF, 'Name', 'Description');
        JDFmgt.Attribute(in_JDF, 'TimeStamp', EncodedTimeStamp);
        JDFmgt.Element_Close(in_JDF);
        in_JDF.Create_Comment('EskoIntegration');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddJobResourceLinks', '', false, false)]
    local procedure OnAddJobResourceLinks(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; JobRec: Record "PVS Job")
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        in_JDF.Create_Comment('EskoIntegration');
        JDFmgt.Element(in_JDF, 'eg:SmartNamesLink');
        JDFmgt.Attribute(in_JDF, 'rRef', 'ESN' + JDFmgt.Encode_Job_ID(JobRec));
        JDFmgt.Attribute(in_JDF, 'Usage', 'Input');
        JDFmgt.Element_Close(in_JDF);
        in_JDF.Create_Comment('EskoIntegration');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddPrivateNameSpace', '', false, false)]
    local procedure OnAddPrivateNameSpace(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        JDFmgt.NameSpace(in_JDF, 'xmlns:eg', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('eg'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Builder", 'OnAddPrivateNameSpaceToJMF', '', false, false)]
    local procedure OnAddPrivateNameSpaceToJMF(var JMFCommand: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Esko" then
            exit;

        JMFCommand.WritePrefix('eg', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('eg'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddConfiguredPrivateNameSpace', '', false, false)]
    local procedure OnAddConfiguredPrivateNameSpace(var in_JDF: Codeunit "PVS CIM JDF Document"; NameSpace: Text)
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if NameSpace = 'eg:' then
            JDFmgt.NameSpace(in_JDF, 'xmlns:eg', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('eg'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddPrivateNameSpaceAttribute', '', false, false)]
    local procedure OnAddPrivateNameSpaceAttribute(var in_JDF: Codeunit "PVS CIM JDF Document"; Tag: Text; Value: Text)
    begin
        if Tag = 'eg:JobFolderURL' then
            JDFmgt.Attribute(in_JDF, Tag, Value);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Standard_Structure', '', false, false)]
    local procedure Esko_Inline_Structure(var in_JDF: Codeunit "PVS CIM JDF Document"; var Out_ErrorTxt: Text)
    var
        JobRec: Record "PVS Job";
        Current_CommandRec: Record "PVS Workflow Partner Commands";
        EskoMgt: Codeunit "PTE Esko JDF Management";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        OK: Boolean;
    begin
        Current_CommandRec := CIMsingleinstance.Get_Command();
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if (Current_CommandRec.Command <> Current_CommandRec.Command::SubmitQueueEntry) and (Current_CommandRec.Command <> Current_CommandRec.Command::ReSubmitQueueEntry) then
            exit;

        if (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '') then begin
            OK := true;

            JobRec := CIMsingleinstance.Get_Job();
            // TODO
            if (Current_CommandRec."PTE Esko BackStage Ticket Name" = '/swft/MISINTEGRATION_product_shape_upload_FC') then begin
                if ((PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Front_ID()) <> '') or
                    (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()) <> '')) then
                    Current_CommandRec."PTE Esko BackStage Ticket Name" := '/swft/MISINTEGRATION_product_shape+pdf_upload+1upwf_FC';
            end;
            // TODO

            Case Current_CommandRec."PTE Esko BackStage Ticket Name" of
                '/swft/MISINTEGRATION_product_pdf_upload_v2':
                    begin
                        OK := (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_ID) <> '');
                    end;
                '/swft/MISINTEGRATION_product_shape_upload_FC':
                    begin
                        OK := (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_CADFile_ID()) <> '');
                    end;
                '/swft/MISINTEGRATION_product_shape+pdf_upload_FC',
                '/swft/MISINTEGRATION_product_shape+pdf_upload+1upwf_FC':
                    begin
                        OK := (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_CADFile_ID()) <> '') and
                              ((PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Front_ID()) <> '') or
                              (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()) <> ''));
                    end;
            end;

            if OK then
                EskoMgt.Esko_Build_BackStageTask(in_JDF, Out_ErrorTxt, true);
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Job_Runlist_External', '', false, false)]
    local procedure Job_Esko_Runlists(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        JobRec: Record "PVS Job";
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;
        JobRec := CIMsingleinstance.Get_Job();
        CIMsingleinstance.Get_TempProduct(TempProduct);
        CIMsingleinstance.Get_TempExtraProduct(TempExtraProduct);
        in_JDF.Create_Comment('EskoIntegration');

        JDFmgt.Attribute(in_JDF, 'PartIDKeys', 'PartVersion');

        TempProduct.Reset();
        if TempProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'RunList');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempProduct."Entry No."));
                JDFmgt.Element(in_JDF, 'PageListRef');
                JDFmgt.Attribute(in_JDF, 'rRef', 'PGL' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
                JDFmgt.Element(in_JDF, 'Part');
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempProduct."Entry No."));
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
            until TempProduct.Next() = 0;

        // Extra Product
        TempExtraProduct.Reset();
        if TempExtraProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'RunList');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempExtraProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempExtraProduct."Entry No."));
                JDFmgt.Element(in_JDF, 'PageListRef');
                JDFmgt.Attribute(in_JDF, 'rRef', 'PGL' + JDFmgt.Encode_Job_ID(JobRec));
                JDFmgt.Element(in_JDF, 'Part');
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempProduct."Entry No."));
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
            until TempExtraProduct.Next() = 0;

        in_JDF.Create_Comment('EskoIntegration');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_JobInfo_RelatedJobID', '', false, false)]
    local procedure On_JobInfo_RelatedJobID(var in_JDF: Codeunit "PVS CIM JDF Document");
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
        SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton";
        OldOrderNo: Text;
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;

        OldOrderNo := CIMsingleinstance.Get_Case()."Copy From Order No.";

        in_JDF.Create_Comment('EskoIntegration');
        in_JDF.Create_Comment('SmartNames_ReprintOfJob - ' + Format(OldOrderNo));
        Job_Esko_Set_SmartNames_ReprintOfJob(Format(OldOrderNo), Smartname_type::Production, SmartName_EskoProductType::"Folding Carton");
        in_JDF.Create_Comment('EskoIntegration');

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Job_ExternalPagelist', '', false, false)]
    local procedure On_Job_ExternalPagelist(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Job()."Item No." <> '' then begin
            Job_Esko_ProdParams(in_JDF, CIMsingleinstance.Get_Job()."Item No.");
            // TODO - Must respect Versioning
            Job_Esko_PageData(in_JDF, CIMsingleinstance.Get_Job()."Item No.");
        end;

        if not CIMsingleinstance.Get_IsVersioningJob() then
            Job_Esko_PageLists(in_JDF);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Job_ResourcePool', '', false, false)]
    local procedure On_Job_ResourcePool(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;



        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Prepress then
            exit;

        Job_Esko_LayoutElementProductionParams(in_JDF);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Job_Component_FinalProduct', '', false, false)]
    local procedure On_Job_Component_FinalProduct(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;

        if not CIMsingleinstance.Get_IsVersioningJob() then
            JobPart_Esko_Components(in_JDF);
    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_Job_GB_Stripping', '', false, false)]
    local procedure On_Job_GB_Stripping(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;

        Job_Esko_LanePrintJob(in_JDF, false);
        Job_Esko_CADPrintJob(in_JDF, false);

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_JobPart_Plate', '', false, false)]
    local procedure On_JobPart_Plate(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; in_Plate: Record Item);
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
        SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;

        in_JDF.Create_Comment('EskoIntegration');
        in_JDF.Create_Comment('SmartNames_PlateType - ' + in_Plate."PVS Item Quality Code");

        Job_Esko_Set_SmartNames_PlateType(in_Plate."PVS Item Quality Code", Smartname_type::Production, SmartName_EskoProductType::Label);

        in_JDF.Create_Comment('EskoIntegration');
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_JobPart_Process', '', false, false)]
    local procedure On_JobPart_Process(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProcessRec: Record "PVS CIM JDF Process"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; var in_TypeTxt: Text)
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."Private Namespace"::"PTE Esko" then
            exit;


        JobPart_Esko_Process_SmartNames(in_JDF, in_ProcessRec, in_ProductPartRec, in_TypeTxt);

    end;


    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'On_AddResourcePoolJDFNode', '', false, false)]
    local procedure On_AddResourcePoolJDFNode(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        Job_Esko_ResourcePool(in_JDF);

    end;


    //********************


    local procedure JobPart_Esko_Process_SmartNames(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProcessBuffer: Record "PVS CIM JDF Process"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; var in_TypeText: Text)
    var
        JobItemRec: Record "PVS Job Item";
        ProcessRec: Record "PVS Job Process";
        PVSJobSheet: Record "PVS Job Sheet";
        PVSJobSheetRec: Record "PVS Job Sheet";
        CostCenterRec: Record "PVS Cost Center";
        CapacityUnitRec: record "PVS Capacity Unit";
        PriceUnitRec: Record "PVS Job Calculation Unit";
        PlanUnitRec: Record "PVS Job Planning Unit";
        PVSCostCenterConfiguration: Record "PVS Cost Center Configuration";
        PVSTool: Record "PVS Tool";
        EskoRotateValue: Integer;
        EskoWindingValue: Integer;
        CellH, CellV, GapH, GapV : Decimal;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
        SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton";
        SmartNameValue: Text;
        DuplexLbl: Label 'Duplex', locked = true;
        FrontLbl: Label 'Front', locked = true;
        BackLbl: Label 'Back', locked = true;
        FalseLbl: Label 'false', locked = true;
        UnknownLbl: Label 'Unknown', locked = true;
        TempPaper: Record Item temporary;
        PVSEskoManufacturing: Record "PTE Esko Manufacturing";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProcessRec.get(in_ProcessBuffer."Process ID") then
            exit;

        if not JobItemRec.get(in_ProductPartRec.ID, in_ProductPartRec.Job, in_ProductPartRec.Version, in_ProductPartRec."Job Item No.", in_ProductPartRec."Entry No.") then
            exit;

        CIMsingleinstance.Get_TempPaper(TempPaper);

        in_JDF.Create_Comment('EskoIntegration');

        case ProcessRec."Process Type" of
            // ,Sheet,Web,Flexo,Digital
            0, 1, 2, 3, 4:
                begin
                    if CostCenterRec.Get(ProcessRec."Cost Center Code") then begin

                        // Find Cost Center from planning
                        // find planning
                        PriceUnitRec.SetRange(ID, in_ProductPartRec.ID);
                        PriceUnitRec.SetRange(Job, in_ProductPartRec.Job);
                        PriceUnitRec.SetRange(Version, in_ProductPartRec.Version);
                        PriceUnitRec.SetRange("Process ID", ProcessRec."Process ID");
                        PriceUnitRec.SetRange("Process Start", true);
                        if PriceUnitRec.findset then
                            if PriceUnitRec."Plan ID" <> 0 then
                                if PlanUnitRec.GET(0, PriceUnitRec.ID, PriceUnitRec."Plan ID", 0) then
                                    if (PlanUnitRec."Capacity Unit" <> '') and (PlanUnitRec."Capacity Unit" <> CostCenterRec."Capacity Unit") then begin
                                        // Cost center has been changed in planning
                                        CostCenterRec.SetRange("Capacity Unit", PlanUnitRec."Capacity Unit");
                                        CostCenterRec.SetRange(Blocked, false);
                                        if not CostCenterRec.findfirst then
                                            CostCenterRec.Get(ProcessRec."Cost Center Code");
                                    end;

                        if not CostCenterRec.Blocked then begin

                            // Only write smartnames for one of the job items
                            TempNameSpaces.reset;
                            TempNameSpaces.deleteall;

                            // only allowed values are "digital" and "flexo"
                            IF CostCenterRec."Printing Machine" <> CostCenterRec."Printing Machine"::Flexo THEN
                                CostCenterRec."Printing Machine" := CostCenterRec."Printing Machine"::Digital;

                            if TempIntermediateNameSpaces.FindSet() then begin
                                repeat
                                    TempNameSpaces := TempIntermediateNameSpaces;
                                    TempIntermediateNameSpaces.CalcFields(Value);
                                    TempNameSpaces.Value := TempIntermediateNameSpaces.Value;
                                    TempNameSpaces.Insert();
                                until TempIntermediateNameSpaces.Next() = 0;
                                TempIntermediateNameSpaces.DeleteAll();
                            end;

                            if CostCenterRec."PTE Esko Machine ID" <> '' then
                                Job_Esko_Set_SmartNames_Press(CostCenterRec."PTE Esko Machine ID", Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton")
                            else
                                Job_Esko_Set_SmartNames_Press(CostCenterRec.Code, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");

                            if CostCenterRec."PTE Esko Press Brand" <> CostCenterRec."PTE Esko Press Brand"::Blank then
                                Job_Esko_Set_SmartNames_PressBrand(Format(CostCenterRec."PTE Esko Press Brand"), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton")
                            else
                                Job_Esko_Set_SmartNames_PressBrand(UnknownLbl, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");

                            if ProductType_Is_Label() then
                                Job_Esko_Set_SmartNames_ReversePrinting(FalseLbl, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");

                            Job_Esko_Set_SmartNames_PrintProcess(Format(CostCenterRec."PTE Esko Print Process"), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");

                            Job_Esko_Set_SmartNames_WorkStyle(Format(ProcessRec."Printing Method"), Smartname_type::Production, SmartName_EskoProductType::"Folding Carton");

                            if ProductType_Is_FoldingCarton() then begin
                                if (ProcessRec."Colors Front" * ProcessRec."Colors Back" <> 0) then
                                    SmartNameValue := DuplexLbl
                                else
                                    if (ProcessRec."Colors Front" <> 0) then
                                        SmartNameValue := FrontLbl
                                    else
                                        if (ProcessRec."Colors Back" <> 0) then
                                            SmartNameValue := BackLbl;

                                Job_Esko_Set_SmartNames_Side(SmartNameValue, Smartname_type::Production, SmartName_EskoProductType::"Folding Carton");
                            end;

                            if not PVSCostCenterConfiguration.Get(ProcessRec."Cost Center Code", ProcessRec."Base Configuration") then
                                if StrLen(ProcessRec.Configuration) < 20 then
                                    if PVSCostCenterConfiguration.Get(ProcessRec."Cost Center Code", ProcessRec.Configuration) then;

                            if PVSCostCenterConfiguration.Configuration <> '' then begin
                                // TODO - Definition of Digital Web Printing still missing
                                //if ProcessRec."Process Type" = ProcessRec."Process Type"::Digital then begin
                                Job_Esko_Set_SmartNames_PressPreset(PVSCostCenterConfiguration.Configuration, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                Job_Esko_Set_SmartNames_InkSet(Format(PVSCostCenterConfiguration."PTE Esko Ink Set"), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                //end;
                                // TODO
                                // Job_Esko_Set_SmartNames_ColorStrategy();
                            end;
                        end;
                    end;

                    JobItemRec.CalcFields("Paper Item No.");
                    if TempPaper.Get(JobItemRec."Paper Item No.") then begin
                        Job_Esko_Set_SmartNames_Substrate_ID(TempPaper."No.", Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                        Job_Esko_Set_SmartNames_Substrate(TempPaper.Description, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                    end;

                    if PVSJobSheet.Get(in_ProductPartRec."Sheet ID") then begin
                        // TODO
                        in_JDF.Create_Comment('SmartNames_MediaWidth - ' + Format(PVSJobSheet.Width * Esko_FormatFactor(false)));
                        Job_Esko_Set_SmartNames_MediaWidth(Format(PVSJobSheet.Width * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");

                        in_JDF.Create_Comment('SmartNames_MediaHeight - ' + Format(PVSJobSheet.Length * Esko_FormatFactor(false)));
                        Job_Esko_Set_SmartNames_MediaHeight(Format(PVSJobSheet.Length * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                        // TODO

                        if PVSJobSheet."PTE Esko Mfg. Sheet No." <> '' then
                            if PVSEskoManufacturing.get(PVSJobSheet."PTE Esko Mfg. Sheet No.") then begin
                                in_JDF.Create_Comment('SmartNames_DieLayout - ' + Format(PVSJobSheet."PTE Esko Mfg. Sheet No."));
                                in_JDF.Create_Comment('SmartNames_DieLayout - ' + Format(PVSEskoManufacturing."PTE Esko Mfg. File Name"));
                                Job_Esko_Set_SmartNames_DieLayout(Format(PVSEskoManufacturing."PTE Esko Mfg. File Name"), Smartname_type::Production, SmartName_EskoProductType::"Folding Carton");
                            end;

                        if PVSJobSheet."Pull Mark" <> 0 then begin
                            case PVSJobSheet."Pull Side" of
                                PVSJobSheet."pull side"::Left:
                                    begin
                                        in_JDF.Create_Comment('SmartNames_MediaMarginLeft - ' + Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)));
                                        Job_Esko_Set_SmartNames_MediaMarginLeft(Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                        // TODO
                                        // OptimumFactor := PVSJobSheet."Pull mark";
                                        // TODO
                                    end;
                                PVSJobSheet."pull side"::Right:
                                    begin
                                        in_JDF.Create_Comment('SmartNames_MediaMarginRight - ' + Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)));
                                        Job_Esko_Set_SmartNames_MediaMarginRight(Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                        // TODO
                                        // OptimumFactor := PVSJobSheet."Pull mark";
                                        // TODO
                                    end;
                                PVSJobSheet."pull side"::Both:
                                    begin
                                        in_JDF.Create_Comment('SmartNames_MediaMarginLeft - ' + Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)));
                                        Job_Esko_Set_SmartNames_MediaMarginLeft(Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                        in_JDF.Create_Comment('SmartNames_MediaMarginRight - ' + Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)));
                                        Job_Esko_Set_SmartNames_MediaMarginRight(Format(PVSJobSheet."Pull Mark" * Esko_FormatFactor(false)), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                                        // TODO
                                        // OptimumFactor := PVSJobSheet."Pull mark" * 2;
                                        // TODO
                                    end;
                            end;
                        end;

                        // TODO
                        // in_JDF.Create_Comment('SmartNames_MediaWidth Original - ' + FORMAT(PVSJobSheet.Width * Esko_FormatFactor));
                        // in_JDF.Create_Comment('SmartNames_MediaWidth Custom Optimum - ' + FORMAT((PVSJobSheet.Width + OptimumFactor) * Esko_FormatFactor));
                        // // Job_Esko_Set_SmartNames_MediaWidth(FORMAT(PVSJobSheet.Width * Esko_FormatFactor));
                        // Job_Esko_Set_SmartNames_MediaWidth(FORMAT((PVSJobSheet.Width + OptimumFactor) * Esko_FormatFactor));
                        // TODO
                    end;

                    if JobItemRec.Tool <> '' then begin
                        Job_Esko_Set_SmartNames_DieID(JobItemRec.Tool, Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                        if PVSTool.Get(JobItemRec.Tool) then
                            Job_Esko_Set_SmartNames_NrVDie(Format(PVSTool."Sheets Width"), Smartname_type::Production, SmartName_EskoProductType::"Label&Folding Carton");
                    end;



                    if ProductType_Is_Label() then begin

                        // ePac (for master) -->
                        IF in_ProductPartRec."Reverse Placement" THEN BEGIN
                            CellV := JobItemRec.Width * Esko_FormatFactor(false);
                            CellH := JobItemRec.Length * Esko_FormatFactor(false);
                            GapV := (JobItemRec."Trim Face" + JobItemRec."Milling Depth") * Esko_FormatFactor(true);
                            GapH := (JobItemRec."Trim Foot" + JobItemRec."Trim Head") * Esko_FormatFactor(true);
                        END ELSE BEGIN
                            CellH := JobItemRec.Width * Esko_FormatFactor(false);
                            CellV := JobItemRec.Length * Esko_FormatFactor(false);
                            GapH := (JobItemRec."Trim Face" + JobItemRec."Milling Depth") * Esko_FormatFactor(true);
                            GapV := (JobItemRec."Trim Foot" + JobItemRec."Trim Head") * Esko_FormatFactor(true);
                        END;
                        in_JDF.Create_Comment('SmartNames_CellH - ' + FORMAT(CellH));
                        Job_Esko_Set_SmartNames_CellH(FORMAT(CellH), SmartName_Type::Production, SmartName_EskoProductType::Label);

                        in_JDF.Create_Comment('SmartNames_CellV - ' + FORMAT(CellV));
                        Job_Esko_Set_SmartNames_CellV(FORMAT(CellV), SmartName_Type::Production, SmartName_EskoProductType::Label);

                        in_JDF.Create_Comment('SmartNames_GapH - ' + FORMAT(GapH));
                        Job_Esko_Set_SmartNames_GapH(FORMAT(GapH), SmartName_Type::Production, SmartName_EskoProductType::Label);
                        in_JDF.Create_Comment('SmartNames_GapV - ' + FORMAT((GapV)));
                        Job_Esko_Set_SmartNames_GapV(FORMAT(GapV), SmartName_Type::Production, SmartName_EskoProductType::Label);

                        //      in_JDF.Create_Comment('SmartNames_CellH - ' + FORMAT(in_ProductPartRec.Width * Esko_FormatFactor));
                        //      Job_Esko_Set_SmartNames_CellH(FORMAT(in_ProductPartRec.Width * Esko_FormatFactor),SmartName_Type::Production);
                        //      in_JDF.Create_Comment('SmartNames_CellV - ' + FORMAT(in_ProductPartRec.Depth * Esko_FormatFactor));
                        //      Job_Esko_Set_SmartNames_CellV(FORMAT(in_ProductPartRec.Depth * Esko_FormatFactor),SmartName_Type::Production);
                        //
                        //      in_JDF.Create_Comment('SmartNames_GapH - ' + FORMAT((in_ProductPartRec."Trim face" + in_ProductPartRec."Milling depth") * Esko_FormatFactor));
                        //      Job_Esko_Set_SmartNames_GapH(FORMAT((in_ProductPartRec."Trim face" + in_ProductPartRec."Milling depth") * Esko_FormatFactor),SmartName_Type::Production);
                        //      in_JDF.Create_Comment('SmartNames_GapV - ' + FORMAT((in_ProductPartRec."Trim foot" + in_ProductPartRec."Trim head") * Esko_FormatFactor));
                        //      Job_Esko_Set_SmartNames_GapV(FORMAT((in_ProductPartRec."Trim foot" + in_ProductPartRec."Trim head") * Esko_FormatFactor),SmartName_Type::Production);

                        // ePac <--



                        Job_Esko_Set_SmartNames_NrH(Format(JobItemRec.ImposeX), Smartname_type::Production, SmartName_EskoProductType::Label);
                        Job_Esko_Set_SmartNames_NrV(Format(JobItemRec.ImposeY), Smartname_type::Production, SmartName_EskoProductType::Label);

                        // TODO
                        if JobItemRec."Item No." <> '' then begin
                            PVSJDFVendorManagement.Esko_Item_GetUnwindValue(JobItemRec."Item No.", EskoWindingValue);
                            case EskoWindingValue of
                                3, 4, 7, 8:
                                    EskoRotateValue := 90;
                                else
                                    EskoRotateValue := 0;
                            end;
                            PVSJDFVendorManagement.Esko_Case_Estimation_GetUnwindImpactRotationValue(JobItemRec, EskoWindingValue, EskoRotateValue);
                            OnBeforeEskoSmartNamesRotate(in_ProductPartRec, EskoWindingValue, EskoRotateValue);
                            Job_Esko_Set_SmartNames_Rotate(Format(EskoRotateValue), Smartname_type::Production, SmartName_EskoProductType::Label);
                        end else
                            Job_Esko_Set_SmartNames_Rotate(Format(0), Smartname_type::Production, SmartName_EskoProductType::Label);

                        // TODO
                        // Job_Esko_Set_SmartNames_PlateType('DPR');
                        // TODO
                    end;

                end;
        end;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure JobPart_Esko_Components(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        CIMsingleinstance.Get_TempProduct(TempProduct);
        CIMsingleinstance.Get_TempExtraProduct(TempExtraProduct);
        in_JDF.Create_Comment('EskoIntegration');

        JDFmgt.Attribute(in_JDF, 'PartIDKeys', 'PartVersion');
        // TBD
        JDFmgt.Attribute(in_JDF, 'ProductType', 'Label');
        // TBD

        TempProduct.Reset();
        if TempProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'Component');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempProduct."Entry No."));
                JDFmgt.Attribute(in_JDF, 'ProductID', TempProduct."Item No.");
                JDFmgt.Element_Close(in_JDF);
            until TempProduct.Next() = 0;

        // Extra Product
        TempExtraProduct.Reset();
        if TempExtraProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'Component');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempExtraProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempExtraProduct."Entry No."));
                JDFmgt.Attribute(in_JDF, 'ProductID', TempExtraProduct."Item No.");
                JDFmgt.Element_Close(in_JDF);
            until TempExtraProduct.Next() = 0;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Esko_FormatFactor(is_MarginValue: Boolean): Decimal
    var
        UnitConversion: Codeunit "PVS Unit Conversion";
    begin
        case UpperCase(CopyStr(UnitConversion.StdFormatUnit, 1, 2)) of
            // MM -> MM
            'MM':
                exit(1);
            // IN -> MM
            'IN':
                exit(25.4);
            else begin
                // CM -> MM
                if is_MarginValue then
                    exit(1)
                else
                    exit(10);
            end;
        end;
    end;

    local procedure Job_Esko_Set_SmartNames_Press(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'Press', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_PressBrand(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'PressBrand', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_PressPreset(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'PressPreset', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_InkSet(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'InkSet', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_ReversePrinting(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'ReversePrinting', in_Value, False, in_SmartName_EskoProductType);
    end;

    procedure Job_Esko_Set_SmartName(in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_Name: Text; in_SmartName_Value: Text; in_SmartName_Value_SkipEmptyValueCheck: Boolean; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        PrimaryKey: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if in_SmartName_Name = '' then
            exit;

        if in_SmartName_Value = '' then
            exit;

        OnBeforeJobEskoSetSmartName(in_SmartName_Type, in_SmartName_Name, in_SmartName_Value, in_SmartName_Value_SkipEmptyValueCheck, in_SmartName_EskoProductType);

        TempNameSpaces.Reset();
        if TempNameSpaces.FindLast() then
            PrimaryKey := TempNameSpaces.Id + 1
        else
            PrimaryKey := 1;

        TempNameSpaces.Init();
        TempNameSpaces.Id := PrimaryKey;
        TempNameSpaces.Type := in_SmartName_Type;
        TempNameSpaces.Name := in_SmartName_Name;
        TempNameSpaces."Skip Empty Value" := in_SmartName_Value_SkipEmptyValueCheck;
        TempNameSpaces.Insert();
        TempNameSpaces.SetBlobAsText(in_SmartName_Value);
        TempNameSpaces.Modify();
    end;

    local procedure Job_Esko_Get_SmartName(var in_JDF: Codeunit "PVS CIM JDF Document"; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions, NameSpaceValueText : Text;
        PrimaryKey: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        case in_SmartName_Type of
            In_smartname_type::PrePress:
                begin
                    TempNameSpaces.SetFilter(TempNameSpaces.Type, '%1|%2', In_smartname_type::PrePress, In_smartname_type::"PrePress&Production");
                end;
            In_smartname_type::Production:
                begin
                    TempNameSpaces.SetFilter(TempNameSpaces.Type, '%1|%2', In_smartname_type::Production, In_smartname_type::"PrePress&Production");
                end;
            In_smartname_type::"PrePress&Production":
                begin
                    TempNameSpaces.SetFilter(TempNameSpaces.Type, '%1|%2|%3', In_smartname_type::PrePress, In_smartname_type::Production, In_smartname_type::"PrePress&Production");
                end;
            else
                exit;
        end;

        if TempNameSpaces.FindSet() then
            repeat
                NameSpaceValueText := TempNameSpaces.GetBlobAsText();
                Job_Esko_SmartName(in_JDF, TempNameSpaces.Name, NameSpaceValueText, TempNameSpaces."Skip Empty Value");
            until TempNameSpaces.Next() = 0;
    end;

    procedure Job_Esko_SmartName(var in_JDF: Codeunit "PVS CIM JDF Document"; in_SmartName_Name: Text; in_SmartName_Value: Text; SkipEmptyNodeValueCheck: Boolean)
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        isHandled: Boolean;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if in_SmartName_Name = '' then
            exit;
        OnBeforeJobEskoSmartName(in_SmartName_Name, in_SmartName_Value, SkipEmptyNodeValueCheck, isHandled);
        if isHandled then
            exit;
        JDFmgt.Element(in_JDF, 'eg:SmartName');
        JDFmgt.Attribute(in_JDF, 'Name', in_SmartName_Name);
        JDFmgt.Attribute(in_JDF, 'Value', in_SmartName_Value, SkipEmptyNodeValueCheck);
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_LayoutElementProductionParams(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        JobRec: Record "PVS Job";
        ItemIdentifier: Record "Item Identifier";
        BarcodeType: Text;
        BarcodeValue: Text;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
    begin
        JobRec := CIMsingleinstance.Get_Job();
        JDFmgt.Element(in_JDF, 'LayoutElementProductionParams');
        JDFmgt.Attribute(in_JDF, 'ID', 'LEPP' + JDFmgt.Encode_Job_ID(JobRec));
        JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
        JDFmgt.Attribute(in_JDF, 'Status', 'Unavailable');
        JDFmgt.Element(in_JDF, 'LayoutElementPart');

        // TODO - Test
        if CIMsingleinstance.Get_Controller()."Private Namespace" = CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then begin
            // TODO - Test
            in_JDF.Create_Comment('EskoIntegration');

            BarcodeType := PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductBarcodeType_ID());
            BarcodeValue := PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductBarcodeValue_ID());

            if (BarcodeType <> '') and (BarcodeValue <> '') then begin
                JDFmgt.Element(in_JDF, 'BarcodeProductionParams');
                JDFmgt.Element(in_JDF, 'IdentificationField ');
                JDFmgt.Attribute(in_JDF, 'Encoding', 'Barcode');
                JDFmgt.Attribute(in_JDF, 'Purpose', 'Label');
                JDFmgt.Attribute(in_JDF, 'PurposeDetails', 'ProductIdentification');
                JDFmgt.Attribute(in_JDF, 'EncodingDetails', BarcodeType);
                JDFmgt.Attribute(in_JDF, 'Value', BarcodeValue);
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
            end;

            in_JDF.Create_Comment('EskoIntegration');

        end;

        JDFmgt.Element_Close(in_JDF);
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_ResourcePool(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        in_JDF.Create_Comment('EskoIntegration');

        Job_Esko_SmartNames(in_JDF);
        Job_Esko_LanePrintJob(in_JDF, true);
        Job_Esko_CADPrintJob(in_jdf, true);

        in_JDF.Create_Comment('EskoIntegration');
    end;

    local procedure Job_Esko_ProdParams(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ItemNo: Code[20])
    var
        ItemRec: Record Item;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        ProdParam: Text;
        EskoSubstrate_ID: Text;
        EskoSubstrateDescription: Text;
        EskoRotateValue: Integer;
        EskoWindingValue: Integer;
        SkipEskoSubstrate: Boolean;
        isHandled: Boolean;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin

        OnBefore_Job_Esko_ProdParams(in_JDF, in_ItemNo, CIMsingleinstance.Get_Job(), CIMsingleinstance.Get_Command(), CIMsingleinstance.Get_Controller(), isHandled);
        if isHandled then
            exit;

        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Prepress then
            exit;

        if not ItemRec.Get(in_ItemNo) then
            exit;

        in_JDF.Create_Comment('EskoIntegration');
        JDFmgt.Element(in_JDF, 'eg:prodparams');

        EskoSubstrate_ID := ItemRec."PVS Paper No.";
        OnBeforeInsertEskoSubstrate(ItemRec, EskoSubstrate_ID, EskoSubstrateDescription, SkipEskoSubstrate);
        if not SkipEskoSubstrate then
            if (ItemRec."PVS Paper No." <> '') then begin
                Job_Esko_ProdParam(in_JDF, 'Substrate_ID', EskoSubstrate_ID);
                if EskoSubstrateDescription <> '' then
                    Job_Esko_ProdParam(in_JDF, 'Substrate', EskoSubstrateDescription)
                else begin
                    ItemRec.CalcFields("PVS Paper Description");
                    Job_Esko_ProdParam(in_JDF, 'Substrate', ItemRec."PVS Paper Description");
                end;
            end;

        if ProductType_Is_Label() then begin
            if ItemRec."PVS Format 1" <> 0 then begin
                ProdParam := Format(ItemRec."PVS Format 1" * Esko_FormatFactor(false));
                PVSCIMGenericFunctions.Clean_ID(ProdParam, ',', '.');
                Job_Esko_ProdParam(in_JDF, 'ProdWidth_reel', ProdParam);
            end;

            if ItemRec."PVS Format 2" <> 0 then begin
                ProdParam := Format(ItemRec."PVS Format 2" * Esko_FormatFactor(false));
                PVSCIMGenericFunctions.Clean_ID(ProdParam, ',', '.');
                Job_Esko_ProdParam(in_JDF, 'ProdHeight_reel', ProdParam);
            end;

            PVSJDFVendorManagement.Esko_Item_GetUnwindValue(in_ItemNo, EskoWindingValue);
            Job_Esko_ProdParam(in_JDF, 'Winding', Format(EskoWindingValue));

            Job_Esko_ProdParam(in_JDF, 'IntendedPrintProcess', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_ID));

            Job_Esko_ProdParam(in_JDF, 'IntendedPrintProcess_Details', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_ID));

            if ItemRec."PVS Colors Front" <> 0 then
                Job_Esko_ProdParam(in_JDF, 'MaxNrSeps', Format(ItemRec."PVS Colors Front"));

            Job_Esko_ProdParam(in_JDF, 'ReversePrinting', Format(ItemRec."PVS Reverse Printing"));
        end;

        if ProductType_Is_FoldingCarton() then begin
            if ItemRec."PVS Format 1" <> 0 then begin
                ProdParam := Format(ItemRec."PVS Format 1" * Esko_FormatFactor(false));
                PVSCIMGenericFunctions.Clean_ID(ProdParam, ',', '.');
                Job_Esko_ProdParam(in_JDF, 'ProdWidth', ProdParam);
            end;

            if ItemRec."PVS Format 2" <> 0 then begin
                ProdParam := Format(ItemRec."PVS Format 2" * Esko_FormatFactor(false));
                PVSCIMGenericFunctions.Clean_ID(ProdParam, ',', '.');
                Job_Esko_ProdParam(in_JDF, 'ProdHeight', ProdParam);
            end;
        end;

        JDFmgt.Element_Close(in_JDF);
        in_JDF.Create_Comment('EskoIntegration');
    end;

    local procedure Job_Esko_ProdParam(var in_JDF: Codeunit "PVS CIM JDF Document"; in_Name: Text; in_Value: Text)
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        JDFmgt.Element(in_JDF, 'eg:prodparam');
        JDFmgt.Attribute(in_JDF, 'Name', in_Name);
        JDFmgt.Attribute(in_JDF, 'Value', in_Value);
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_ProdPParams(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ItemNo: Code[20])
    var
        ItemRec: Record Item;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        ProdParam: Text;
        FrontLbl: Label 'Front', Locked = true;
        BackLbl: Label 'Back', Locked = true;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Prepress then
            exit;

        if not ProductType_Is_FoldingCarton() then
            exit;

        if not ItemRec.Get(in_ItemNo) then
            exit;

        in_JDF.Create_Comment('EskoIntegration');

        // Front Side
        if (ItemRec."PVS Colors Front" <> 0) then begin
            JDFmgt.Element(in_JDF, 'PageData');
            JDFmgt.Attribute(in_JDF, 'ProductID', in_ItemNo);
            JDFmgt.Attribute(in_JDF, 'PageStatus', PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_Front_Value(in_ItemNo));
            JDFmgt.Element(in_JDF, 'eg:prodpparams');
            Job_Esko_ProdPParam(in_JDF, 'Side', FrontLbl);
            Job_Esko_ProdPParam(in_JDF, 'MaxNrSeps', Format(ItemRec."PVS Colors Front"));

            Job_Esko_ProdPParam(in_JDF, 'IntendedPrintProcess', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_ID));

            Job_Esko_ProdPParam(in_JDF, 'IntendedPrintProcess_Details', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_ID));
            JDFmgt.Element_Close(in_JDF);
            JDFmgt.Element_Close(in_JDF);
        end;
        // Front Side

        // Back Side
        if (ItemRec."PVS Colors Back" <> 0) then begin
            JDFmgt.Element(in_JDF, 'PageData');
            JDFmgt.Attribute(in_JDF, 'ProductID', StrSubstNo('%1_Back', in_ItemNo));
            JDFmgt.Attribute(in_JDF, 'PageStatus', PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_Back_Value(in_ItemNo));
            JDFmgt.Element(in_JDF, 'eg:prodpparams');
            Job_Esko_ProdPParam(in_JDF, 'Side', BackLbl);
            Job_Esko_ProdPParam(in_JDF, 'MaxNrSeps', Format(ItemRec."PVS Colors Back"));

            Job_Esko_ProdPParam(in_JDF, 'IntendedPrintProcess', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_ID));

            Job_Esko_ProdPParam(in_JDF, 'IntendedPrintProcess_Details', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_ID));
            JDFmgt.Element_Close(in_JDF);
            JDFmgt.Element_Close(in_JDF);
        end;
        // Back Side

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Job_Esko_ProdPParam(var in_JDF: Codeunit "PVS CIM JDF Document"; in_Name: Text; in_Value: Text)
    var
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        JDFmgt.Element(in_JDF, 'eg:prodpparam');
        JDFmgt.Attribute(in_JDF, 'Name', in_Name);
        JDFmgt.Attribute(in_JDF, 'Value', in_Value);
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_PageData(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ItemNo: Code[20])
    var
        ItemRec: Record Item;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        ProdParam: Text;
        isHandled: Boolean;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin

        OnBefore_Job_Esko_PageData(in_JDF, in_ItemNo, CIMsingleinstance.Get_Job(), CIMsingleinstance.Get_Command(), CIMsingleinstance.Get_Controller(), isHandled);
        if isHandled then
            exit;


        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Prepress then
            exit;

        if not ItemRec.Get(in_ItemNo) then
            exit;

        in_JDF.Create_Comment('EskoIntegration');

        if ProductType_Is_Label() then begin
            JDFmgt.Element(in_JDF, 'PageData');
            JDFmgt.Attribute(in_JDF, 'PageStatus', PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_Value(in_ItemNo));
            JDFmgt.Element_Close(in_JDF);
        end;

        if ProductType_Is_FoldingCarton() then begin
            Job_Esko_ProdPParams(in_JDF, in_ItemNo);
        end;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Job_Esko_PageLists(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        ItemRec: Record Item;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        ProdParam: Text;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        BufferMgt: Codeunit "PVS CIM JDF Buffer Management";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;
        CIMsingleinstance.Get_TempProduct(TempProduct);
        CIMsingleinstance.Get_TempExtraProduct(TempExtraProduct);

        in_JDF.Create_Comment('EskoIntegration');

        JDFmgt.Attribute(in_JDF, 'PartIDKeys', 'PartVersion');

        TempProduct.Reset();
        if TempProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'PageList');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempProduct."Entry No."));
                JDFmgt.Attribute(in_JDF, 'ProductID', TempProduct."Item No.");
                JDFmgt.Element_Close(in_JDF);
            until TempProduct.Next() = 0;

        // Extra Product
        TempExtraProduct.Reset();
        if TempExtraProduct.FindSet() then
            repeat
                JDFmgt.Element(in_JDF, 'PageList');
                JDFmgt.Attribute(in_JDF, 'DescriptiveName', TempExtraProduct.Description);
                JDFmgt.Attribute(in_JDF, 'PartVersion', Format(TempExtraProduct."Entry No."));
                JDFmgt.Attribute(in_JDF, 'ProductID', TempExtraProduct."Item No.");
                JDFmgt.Element_Close(in_JDF);
            until TempExtraProduct.Next() = 0;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Job_Esko_LanePrintJob(var in_JDF: Codeunit "PVS CIM JDF Document"; Pool: Boolean)
    var
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        EskoLaneRepeat: Integer;
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_Label() then
            exit;

        in_JDF.Create_Comment('EskoIntegration');

        if Pool then begin
            CIMsingleinstance.Get_TempProduct(TempProduct);
            CIMsingleinstance.Get_TempExtraProduct(TempExtraProduct);

            JDFmgt.Element(in_JDF, 'eg:LanePrintJob');
            JDFmgt.Attribute(in_JDF, 'ID', 'ELPJ' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
            JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
            JDFmgt.Attribute(in_JDF, 'Status', 'Available');
            // Simple Mode

            EskoLaneRepeat := 0;

            TempProduct.Reset();
            if TempProduct.FindSet() then
                repeat
                    EskoLaneRepeat += 1;
                    Job_Esko_LaneRepeat(in_JDF, TempProduct, EskoLaneRepeat);
                until TempProduct.Next() = 0;

            // Extra Product
            TempExtraProduct.Reset();
            if TempExtraProduct.FindSet() then
                repeat
                    EskoLaneRepeat += 1;
                    Job_Esko_LaneRepeat(in_JDF, TempExtraProduct, EskoLaneRepeat);
                until TempExtraProduct.Next() = 0;

            JDFmgt.Element_Close(in_JDF);
        end else begin
            JDFmgt.Element(in_JDF, 'eg:LanePrintJobLink');
            JDFmgt.Attribute(in_JDF, 'rRef', 'ELPJ' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
            JDFmgt.Attribute(in_JDF, 'Usage', 'Input');
            JDFmgt.Element_Close(in_JDF);
        end;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Job_Esko_LaneRepeat(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; in_LaneRepeat: Integer)
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        Copies, Lanes : Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
        TempJDFsheet: Record "PVS CIM JDF Sheet" temporary;
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_Label() then
            exit;

        CIMsingleinstance.Get_TempJDFComponent(TempJDFsheet);
        // include scrap in copies -->
        Copies := in_ProductPartRec.Quantity;
        if TempJDFsheet.Get(in_ProductPartRec."Sheet ID", 1) then begin
            Copies := in_ProductPartRec.ImposeX * in_ProductPartRec.ImposeY * TempJDFsheet."Total paper consumption";
            if in_ProductPartRec."Pages in Sheet" <> 0 then
                Copies := Copies div in_ProductPartRec."Pages in Sheet";
        end;

        JDFmgt.Element(in_JDF, 'eg:LaneRepeat');
        JDFmgt.Attribute(in_JDF, 'eg:RepeatNr', Format(in_LaneRepeat));
        JDFmgt.Attribute(in_JDF, 'eg:Copies', Format(Copies));
        JDFmgt.Attribute(in_JDF, 'eg:LeadIn', Format(0));
        JDFmgt.Attribute(in_JDF, 'eg:LeadOut', Format(0));

        for Lanes := 1 to in_ProductPartRec.ImposeX do begin
            Job_Esko_Lane(in_JDF, in_ProductPartRec, Lanes);
        end;

        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_Lane(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; in_Lane: Integer)
    var
        ContactRec: Record Contact;
        EskoLaneRepeat: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_Label() then
            exit;

        in_Lane -= 1;

        JDFmgt.Element(in_JDF, 'eg:Lane');
        JDFmgt.Attribute(in_JDF, 'Lane', Format(in_Lane));
        JDFmgt.Attribute(in_JDF, 'ProductID', in_ProductPartRec."Item No.");
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_CADPrintJob(var in_JDF: Codeunit "PVS CIM JDF Document"; Pool: Boolean)
    var
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        ContactRec: Record Contact;
        EskoCADRepeat: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_FoldingCarton() then
            exit;

        in_JDF.Create_Comment('EskoIntegration');

        if Pool then begin
            CIMsingleinstance.Get_TempProduct(TempProduct);
            CIMsingleinstance.Get_TempExtraProduct(TempExtraProduct);

            JDFmgt.Element(in_JDF, 'eg:CADPrintJob');
            JDFmgt.Attribute(in_JDF, 'ID', 'ECPJ' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
            JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
            JDFmgt.Attribute(in_JDF, 'Status', 'Available');
            // Simple Mode

            EskoCADRepeat := 0;

            TempProduct.Reset();
            if TempProduct.FindSet() then
                repeat
                    EskoCADRepeat += 1;
                    Job_Esko_CADRepeat(in_JDF, TempProduct, EskoCADRepeat);
                until TempProduct.Next() = 0;

            // Extra Product
            TempExtraProduct.Reset();
            if TempExtraProduct.FindSet() then
                repeat
                    EskoCADRepeat += 1;
                    Job_Esko_CADRepeat(in_JDF, TempExtraProduct, EskoCADRepeat);
                until TempExtraProduct.Next() = 0;

            JDFmgt.Element_Close(in_JDF);
        end else begin
            JDFmgt.Element(in_JDF, 'eg:CADPrintJobLink');
            JDFmgt.Attribute(in_JDF, 'rRef', 'ECPJ' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
            JDFmgt.Attribute(in_JDF, 'Usage', 'Input');
            JDFmgt.Element_Close(in_JDF);
        end;

        in_JDF.Create_Comment('EskoIntegration');

    end;

    local procedure Job_Esko_CADRepeat(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; in_CADRepeat: Integer)
    var
        Positions: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_FoldingCarton() then
            exit;

        JDFmgt.Element(in_JDF, 'eg:CADRepeat');
        JDFmgt.Attribute(in_JDF, 'eg:RepeatNr', Format(in_CADRepeat));
        JDFmgt.Attribute(in_JDF, 'eg:Copies', Format(in_ProductPartRec.Quantity));
        JDFmgt.Attribute(in_JDF, 'eg:LeadIn', Format(0));
        JDFmgt.Attribute(in_JDF, 'eg:LeadOut', Format(0));

        for Positions := 1 to in_ProductPartRec.ImposeX do begin
            Job_Esko_Station(in_JDF, in_ProductPartRec, Positions);
        end;

        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_Station(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ProductPartRec: Record "PVS CIM JDF Product Part"; in_Position: Integer)
    var
        ContactRec: Record Contact;
        EskoLaneRepeat: Integer;
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        if CIMsingleinstance.Get_Command()."Entry Type" <> CIMsingleinstance.Get_Command()."entry type"::Production then
            exit;

        if not ProductType_Is_FoldingCarton() then
            exit;

        in_Position -= 1;

        JDFmgt.Element(in_JDF, 'eg:Station');
        JDFmgt.Attribute(in_JDF, 'Position', Format(in_Position));
        JDFmgt.Attribute(in_JDF, 'ProductID', in_ProductPartRec."Item No.");
        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_SmartNames(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        ContactRec: Record Contact;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Controller()."Private Namespace" <> CIMsingleinstance.Get_Controller()."private namespace"::"PTE Esko" then
            exit;

        JDFmgt.Element(in_JDF, 'eg:SmartNames');
        JDFmgt.Attribute(in_JDF, 'ID', 'ESN' + JDFmgt.Encode_Job_ID(CIMsingleinstance.Get_Job()));
        JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
        JDFmgt.Attribute(in_JDF, 'Status', 'Available');

        case CIMsingleinstance.Get_Command()."Entry Type" of
            CIMsingleinstance.Get_Command()."entry type"::Prepress:
                begin
                    Job_Esko_SmartNames_ApprovalMethod(in_JDF);
                    Job_Esko_SmartNames_EditingInstructions(in_JDF);
                    GetCustomPrePressJobEskoSmartNames(in_JDF, CIMsingleinstance.Get_Job());
                    Job_Esko_Get_SmartName(in_JDF, Smartname_type::PrePress);
                end;
            CIMsingleinstance.Get_Command()."entry type"::Production:
                begin
                    GetCustomProductionJobEskoSmartNames(in_JDF, CIMsingleinstance.Get_Job());
                    Job_Esko_Get_SmartName(in_JDF, Smartname_type::Production);
                end;
        end;

        JDFmgt.Element_Close(in_JDF);
    end;

    local procedure Job_Esko_SmartNames_ApprovalMethod(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        ItemRec: Record Item;
        ContactRec: Record Contact;
        PVSGenericMapping: Record "PVS Generic Mapping";
        EskoApprovalMethod: Text;
        EskoApprovalMethodWebCenter: Text;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Job()."Item No." = '' then
            exit;

        if not ItemRec.Get(CIMsingleinstance.Get_Job()."Item No.") then
            exit;

        EskoApprovalMethod := PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalMethod_ID);

        if EskoApprovalMethod = '' then
            exit;

        EskoApprovalMethodWebCenter := PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'WebCenter');

        Job_Esko_SmartName(in_JDF, PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalMethod_Code, EskoApprovalMethod, False);

        // WebCenter
        if EskoApprovalMethod = EskoApprovalMethodWebCenter then begin
            if PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef1_ID) <> '' then
                Job_Esko_SmartName(in_JDF, PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef1_Code, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef1_ID), False);
            if PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef2_ID) <> '' then
                Job_Esko_SmartName(in_JDF, PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef2_Code, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ApprovalRef2_ID), False);
        end;
        // WebCenter
    end;

    local procedure Job_Esko_SmartNames_EditingInstructions(var in_JDF: Codeunit "PVS CIM JDF Document")
    var
        ItemRec: Record Item;
        EskoEditingInstructions: Text;
        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        CIMsingleinstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleinstance.Get_Job()."Item No." = '' then
            exit;

        if not ItemRec.Get(CIMsingleinstance.Get_Job()."Item No.") then
            exit;

        EskoEditingInstructions := PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(CIMsingleinstance.Get_Job()."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_EditingInstructions_ID);

        Job_Esko_SmartName(in_JDF, PVSJDFVendorManagement.Esko_Get_ItemAttribute_EditingInstructions_Code, EskoEditingInstructions, True);
    end;

    local procedure Job_Esko_Set_SmartNames_ReprintOfJob(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'ReprintOfJob', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_PrintProcess(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'PrintProcess', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_WorkStyle(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'WorkStyle', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_Side(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'Side', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_Substrate_ID(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'Substrate_ID', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_Substrate(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'Substrate', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_DieLayout(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');

        Job_Esko_Set_SmartName(In_smartname_type::Production, 'DieLayout', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_MediaWidth(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'MediaWidth', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_MediaHeight(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'MediaHeight', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_MediaMarginLeft(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'MediaMarginLeft', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_MediaMarginRight(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'MediaMarginRight', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_DieID(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'DieID', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_NrVDie(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'NrVDie', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_CellH(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'CellH', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_CellV(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'CellV', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_GapH(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'GapH', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_GapV(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
    begin
        PVSCIMGenericFunctions.Clean_ID(in_Value, ',', '.');
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'GapV', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_NrH(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'NrH', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_NrV(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'NrV', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_Rotate(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PVSJobTextDescription: Record "PVS Job Text Description";
        PVSDepartment: Record "PVS Department";
        EditingInstructions: Text;
    begin
        Job_Esko_Set_SmartName(In_smartname_type::Production, 'Rotate', in_Value, False, in_SmartName_EskoProductType);
    end;

    local procedure Job_Esko_Set_SmartNames_PlateType(in_Value: Text; in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; in_SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    var
        PrimaryKey: Integer;
    begin
        TempIntermediateNameSpaces.Reset();
        if TempIntermediateNameSpaces.FindLast() then
            PrimaryKey := TempIntermediateNameSpaces.Id + 1
        else
            PrimaryKey := 1;

        TempIntermediateNameSpaces.Init();
        TempIntermediateNameSpaces.Id := PrimaryKey;
        TempIntermediateNameSpaces.Type := in_SmartName_Type;
        TempIntermediateNameSpaces.Name := 'PlateType';
        TempIntermediateNameSpaces.Insert();
        TempIntermediateNameSpaces.SetBlobAsText(in_Value);
    end;

    local procedure Get_ProductType() Out_EskoProductType: Option " ","Label","Folding Carton";
    var
        ProductGroupRec: Record "PVS Product Group";
        CIMsingleInstance: Codeunit "PVS CIM SingleInstance";
    begin
        Out_EskoProductType := Out_EskoProductType::" ";
        if CIMsingleInstance.Get_Case()."Product Group" <> '' then
            if ProductGroupRec.Get(CIMsingleInstance.Get_Case()."Product Group") then
                out_EskoProductType := ProductGroupRec."PTE Esko ProductType";
    end;


    local procedure ProductType_Is_Label(): Boolean;
    var
        ProductGroupRec: Record "PVS Product Group";
        CIMsingleInstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleInstance.Get_Case()."Product Group" <> '' then
            if ProductGroupRec.Get(CIMsingleInstance.Get_Case()."Product Group") then
                exit(ProductGroupRec."PTE Esko ProductType" = ProductGroupRec."PTE Esko ProductType"::Label);
    end;

    local procedure ProductType_Is_FoldingCarton(): Boolean;
    var
        ProductGroupRec: Record "PVS Product Group";
        CIMsingleInstance: Codeunit "PVS CIM SingleInstance";
    begin
        if CIMsingleInstance.Get_Case()."Product Group" <> '' then
            if ProductGroupRec.Get(CIMsingleInstance.Get_Case()."Product Group") then
                exit(ProductGroupRec."PTE Esko ProductType" = ProductGroupRec."PTE Esko ProductType"::FoldingCarton);
    end;


    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertEskoSubstrate(var ItemRec: Record Item; var EskoSubstrate_ID: Text; var EskoSubstrateDescription: Text; var SkipEskoSubstrate: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBefore_Job_Esko_ProdParams(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ItemNo: Code[20];
JobRec: Record "PVS Job"; CommandRec: Record "PVS Workflow Partner Commands"; ControllerRec: Record "PVS CIM Controller"; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBefore_Job_Esko_PageData(var in_JDF: Codeunit "PVS CIM JDF Document"; in_ItemNo: Code[20];
JobRec: Record "PVS Job"; CommandRec: Record "PVS Workflow Partner Commands"; ControllerRec: Record "PVS CIM Controller"; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeJobEskoSmartName(var in_SmartName_Name: Text; in_SmartName_Value: Text; SkipEmptyNodeValueCheck: Boolean; var isHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeJobEskoSetSmartName(var in_SmartName_Type: Option "None",PrePress,Production,"PrePress&Production"; var in_SmartName_Name: Text; var in_SmartName_Value: Text; var in_SmartName_Value_SkipEmptyValueCheck: Boolean; SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeEskoSmartNamesRotate(var in_ProductPartRec: Record "PVS CIM JDF Product Part"; var EskoWindingValue: Integer; var EskoRotateValue: Integer)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure GetCustomPrePressJobEskoSmartNames(var in_JDF: Codeunit "PVS CIM JDF Document"; JobRec: Record "PVS Job")
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure GetCustomProductionJobEskoSmartNames(var in_JDF: Codeunit "PVS CIM JDF Document"; JobRec: Record "PVS Job")
    begin
    end;

}
