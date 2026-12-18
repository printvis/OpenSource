
codeunit 80580 "PTE Esko JDF Management"
{

    var
        EskoProductType: Option " ","Label","Folding Carton";
        JDFmgt: Codeunit "PVS CIM JDF Management2";
        JDFstandard: Codeunit "PVS CIM JDF Standard";


        JDFsheet: Record "PVS CIM JDF Sheet" temporary;
        JDFprocess: Record "PVS CIM JDF Process" temporary;
        JDFProductPart: Record "PVS CIM JDF Product Part" temporary;

        // Move to "locals" - or only global after the read
        TempExtraProduct: Record "PVS CIM JDF Product Part" temporary;
        TempPartProduct: Record "PVS CIM JDF Product Part" temporary;
        TempProduct: Record "PVS CIM JDF Product Part" temporary;
        JDFPostPressProcess: Record "PVS CIM JDF Process" temporary;
        JDFPrintProcess: Record "PVS CIM JDF Process" temporary;


        TempColor: Record Item temporary;

        TempBindery: Record "PVS Imposition Code" temporary;
        TempDeviceCode: Record "Sales Shipment Line" temporary;
        //  TempCombinedProcessDetails: Record "PVS Sorting Buffer" temporary;


        TempSortingBufferColors: Record "PVS Sorting Buffer" temporary;
        PVSGeneralSetup: Record "PVS General Setup";
        CaseRec: Record "PVS Case";
        JobRec: Record "PVS Job";
        TempJobProductParts: Record "PVS Job Text Description" temporary;
        TempColorant: Record "PVS CIM JDF Colorant" temporary;

        TempCalcDetail: Record "PVS Job Calculation Detail" temporary;
        TempJobItemPlateChanges: Record "PVS Job Item Plate Changes" temporary;
        TempPVSJobPrintSignatures: Record "PVS Job Signatures" temporary;
        TempRunTimeBuffer: Record "PVS JDF Run Buffer" temporary;
        PVSCIMSetup: Record "PVS CIM Setup";
        Current_CommandRec: Record "PVS Workflow Partner Commands";
        Current_ControllerRec: Record "PVS CIM Controller";
        Current_DeviceRec: Record "PVS CIM Device";

        SingleInstance: Codeunit "PVS SingleInstance";

        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
        BindingSideTxt: Text;
        BindingTxt: Text;
        CurrentJobID: Text;
        CurrentJobPartID: Text;
        JDFversion: Text;

        IsVersioningJob: Boolean;

        Text009: label 'Id: %1 - Job: %2 - Version: %3';



    internal procedure Esko_Structure(var in_JDF: Codeunit "PVS CIM JDF Document"; in_JobRec: Record "PVS Job"; in_CurrentJobID: Text; var in_CommandRec: Record "PVS Workflow Partner Commands"; in_ControllerRec: Record "PVS CIM Controller"; in_DeviceRec: Record "PVS CIM Device"; var Out_ErrorTxt: Text): Boolean
    var
        BufferMgt: Codeunit "PVS CIM JDF Buffer Management";
        TempSignatureVersions: Record "PVS JDF Signature Version Buf." temporary;
        TempVersionTimes: Record "PVS JDF Version Time Buffer" temporary;
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        in_FCurrentNode: XmlNode;
        New_FCurrentNode: XmlNode;
        PVSProductGroupCase: Record "PVS Product Group";
    begin

        Current_CommandRec := in_CommandRec;
        Current_ControllerRec := in_ControllerRec;
        CurrentJobID := in_CurrentJobID;

        JobRec := in_JobRec;
        if not CaseRec.get(JobRec.ID) then
            exit(false);

        SingleInstance.Get_SetupRec(PVSGeneralSetup);
        PVSCIMSetup.FindFirst();

        JDFversion := PVSCIMGenericFunctions.Get_JDF_Default_Version();

        BufferMgt.Read_JDFbuffer_Temp_Joblevel(Current_ControllerRec, CaseRec, JobRec,
                                                JDFProductPart, JDFsheet, JDFprocess,
                                                TempColorant, TempColor,
                                                TempPVSJobPrintSignatures, TempJobItemPlateChanges, TempDeviceCode,
                                                TempCalcDetail, TempBindery,
                                                TempSortingBufferColors, TempJobProductParts, TempSignatureVersions, TempVersionTimes, TempRunTimeBuffer, false,
                                                BindingTxt, BindingSideTxt, IsVersioningJob);


        // Moved from function
        // ESKO
        EskoProductType := EskoProductType::" ";
        if CaseRec."Product Group" <> '' then
            if PVSProductGroupCase.Get(CaseRec."Product Group") then
                EskoProductType := PVSProductGroupCase."PTE Esko ProductType";

        BufferMgt.Generate_Local_Jobparts(JDFProductPart, TempPartProduct, TempProduct, TempExtraProduct);
        BufferMgt.Generate_Local_Processes(JDFprocess, JDFPrintProcess, JDFPostPressProcess);

        Esko_Build_BackStageTask(in_JDF, Out_ErrorTxt, false);

        // TODO Base App Bug
        JDFmgt.ResolveXMLNSBaseBug(in_JDF, Out_ErrorTxt);
        // TODO Base App Bug

    end;

    procedure Esko_Build_BackStageTask(var in_JDF: Codeunit "PVS CIM JDF Document"; var Out_ErrorTxt: Text; in_isEmbedded: Boolean): Boolean
    var
        Text014: Label 'Esko BackStage Ticket Name: %1';
    begin
        // ToDo - This function must be sliced in pieces
        if Current_CommandRec."PTE Esko BackStage Ticket Name" = '' then begin
            Out_ErrorTxt := 'No Esko BackStage Ticket Name defined!';
            exit(false);
        end;

        if not in_isEmbedded then begin
            JDFmgt.JDF_Initiate(in_JDF, 'JDF');
            JDFstandard.Add_Private_NameSpace(in_JDF);
            JDFmgt.NameSpace(in_JDF, 'xmlns:xsi', 'http://www.w3.org/2001/XMLSchema-instance');
            Esko_JobInfo(in_JDF, 'eg:BackStageTask');
        end else begin
            JDFmgt.Element(in_JDF, 'JDF');
            JDFmgt.Attribute(in_JDF, 'DescriptiveName', 'PrintVis Backstage Task');
            JDFmgt.Attribute(in_JDF, 'ID', 'ET' + JDFmgt.Encode_Job_ID(JobRec) + '-' + Format(Current_CommandRec."Entry No."));
            JDFmgt.Attribute(in_JDF, 'JobID', CurrentJobID);
            JDFmgt.Attribute(in_JDF, 'JobPartID', 'ET' + JDFmgt.Encode_Job_ID(JobRec) + '-' + Format(Current_CommandRec."Entry No."));
            JDFmgt.Attribute(in_JDF, 'Type', 'eg:BackStageTask');
            JDFmgt.Attribute(in_JDF, 'Status', 'Waiting');
        end;

        in_JDF.Create_Comment(StrSubstNo(Text014, Current_CommandRec."PTE Esko BackStage Ticket Name"));

        JDFmgt.Element(in_JDF, 'ResourcePool');

        if (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/RemoveJob/Default') then
            Job_Esko_BackstageTask_InPutRunlist(in_JDF, false, true);

        if ((Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/swft/MISINTEGRATION_product_status') and
           (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/RemoveJob/Default')) then
            Job_Esko_BackstageTask_OutPutRunlist(in_JDF, false, true);

        JDFmgt.Element(in_JDF, 'eg:BackStageTaskParams');
        JDFmgt.Attribute(in_JDF, 'ID', 'BST' + JDFmgt.Encode_Job_ID(JobRec) + '-' + Format(Current_CommandRec."Entry No."));
        JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
        JDFmgt.Attribute(in_JDF, 'Status', 'Available');
        JDFmgt.Attribute(in_JDF, 'DescriptiveName', 'PVS Esko Backstage Task');

        if (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/RemoveJob/Default') then begin
            JDFmgt.Attribute(in_JDF, 'eg:PublicParameters', 'true');
            JDFmgt.Attribute(in_JDF, 'eg:UseJobFromJDF', 'true');
        end else begin
            JDFmgt.Attribute(in_JDF, 'eg:JobAsInput', 'true');
            JDFmgt.Element(in_JDF, 'eg:RemoveJobParam');
            JDFmgt.Attribute(in_JDF, 'eg:RemoveFiles', 'true');
            JDFmgt.Attribute(in_JDF, 'eg:Tasks2His', 'false');
            JDFmgt.Element_Close(in_JDF);
        end;

        JDFmgt.Attribute(in_JDF, 'eg:TicketName', Current_CommandRec."PTE Esko BackStage Ticket Name");

        if Current_CommandRec."Entry Type" = Current_CommandRec."entry type"::Prepress then
            if (JobRec."Item No." <> '') then begin
                JDFmgt.Element(in_JDF, 'eg:swftParam');
                JDFmgt.Element(in_JDF, 'eg:PublicParameter');
                JDFmgt.ElementWithValue(in_JDF, 'eg:name', 'ProductID');
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.ElementWithValue(in_JDF, 'eg:value', JobRec."Item No.");
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);

                Case Current_CommandRec."PTE Esko BackStage Task Type" of
                    Current_CommandRec."PTE Esko BackStage Task Type"::FCProductPDFFrontUpload:
                        Begin
                            // Only if a Back PDF Value is given, add this info to the JDF
                            if (Current_CommandRec."PTE Esko BackStage Task Type" = Current_CommandRec."PTE Esko BackStage Task Type"::FCProductPDFFrontUpload) And (PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()) <> '') then begin
                                JDFmgt.Element(in_JDF, 'eg:PublicParameter');
                                JDFmgt.ElementWithValue(in_JDF, 'eg:name', 'Side');
                                JDFmgt.Element_Close(in_JDF);
                                JDFmgt.ElementWithValue(in_JDF, 'eg:value', 'Front');
                                JDFmgt.Element_Close(in_JDF);
                                JDFmgt.Element_Close(in_JDF);
                            end;
                        End;
                    Current_CommandRec."PTE Esko BackStage Task Type"::FCProductPDFBackUpload,
                    Current_CommandRec."PTE Esko BackStage Task Type"::FC1UpWorkflow_Back_FC,
                    Current_CommandRec."PTE Esko BackStage Task Type"::FCProductStatusBack:
                        Begin
                            JDFmgt.Element(in_JDF, 'eg:PublicParameter');
                            JDFmgt.ElementWithValue(in_JDF, 'eg:name', 'Side');
                            JDFmgt.Element_Close(in_JDF);
                            JDFmgt.ElementWithValue(in_JDF, 'eg:value', 'Back');
                            JDFmgt.Element_Close(in_JDF);
                            JDFmgt.Element_Close(in_JDF);
                        End;
                end;

                if Current_CommandRec."PTE Esko BackStage Ticket Name" = '/swft/MISINTEGRATION_product_status_FC' then begin
                    JDFmgt.Element(in_JDF, 'eg:PublicParameter');
                    JDFmgt.ElementWithValue(in_JDF, 'eg:name', 'ProductStatus');
                    JDFmgt.Element_Close(in_JDF);
                    case Current_CommandRec."PTE Esko BackStage Task Type" of
                        Current_CommandRec."PTE Esko BackStage Task Type"::FCProductStatusFront:
                            begin
                                JDFmgt.ElementWithValue(in_JDF, 'eg:value', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_Front_ID));
                            end;
                        Current_CommandRec."PTE Esko BackStage Task Type"::FCProductStatusBack:
                            begin
                                JDFmgt.ElementWithValue(in_JDF, 'eg:value', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_Back_ID));
                            end;
                    end;
                    JDFmgt.Element_Close(in_JDF);
                    JDFmgt.Element_Close(in_JDF);
                end;

                JDFmgt.Element_Close(in_JDF);

                if Current_CommandRec."PTE Esko BackStage Ticket Name" = '/swft/MISINTEGRATION_product_status' then begin
                    JDFmgt.Element(in_JDF, 'eg:swftParam');
                    JDFmgt.Element(in_JDF, 'eg:PublicParameter');
                    JDFmgt.ElementWithValue(in_JDF, 'eg:name', 'ProductStatus');
                    JDFmgt.Element_Close(in_JDF);
                    JDFmgt.ElementWithValue(in_JDF, 'eg:value', PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductStatus_ID));
                    JDFmgt.Element_Close(in_JDF);
                    JDFmgt.Element_Close(in_JDF);
                    JDFmgt.Element_Close(in_JDF);
                end;
            end;

        JDFmgt.Element_Close(in_JDF);

        JDFmgt.Element_Close(in_JDF);

        JDFmgt.Element(in_JDF, 'ResourceLinkPool');

        if (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/RemoveJob/Default') then begin
            JDFmgt.Element(in_JDF, 'RunListLink');
            JDFmgt.Attribute(in_JDF, 'rRef', 'RNL' + JDFmgt.Encode_Job_ID(JobRec) + '_Task_Input');
            JDFmgt.Attribute(in_JDF, 'Usage', 'Input');
            JDFmgt.Element_Close(in_JDF);
        end;

        if ((Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/swft/MISINTEGRATION_product_status') and
           (Current_CommandRec."PTE Esko BackStage Ticket Name" <> '/RemoveJob/Default')) then begin
            JDFmgt.Element(in_JDF, 'RunListLink');
            JDFmgt.Attribute(in_JDF, 'rRef', 'RNL' + JDFmgt.Encode_Job_ID(JobRec) + '_Task_Output');
            JDFmgt.Attribute(in_JDF, 'Usage', 'Output');
            JDFmgt.Element_Close(in_JDF);
        end;

        JDFmgt.Element(in_JDF, 'eg:BackStageTaskParamsLink');
        JDFmgt.Attribute(in_JDF, 'rRef', 'BST' + JDFmgt.Encode_Job_ID(JobRec) + '-' + Format(Current_CommandRec."Entry No."));
        JDFmgt.Attribute(in_JDF, 'Usage', 'Input');
        JDFmgt.Element_Close(in_JDF);

        JDFmgt.Element_Close(in_JDF);

        if in_isEmbedded then
            JDFmgt.Element_Close(in_JDF);
    end;


    local procedure Esko_JobInfo(var in_JDF: Codeunit "PVS CIM JDF Document"; in_Type: Text)
    var
        IDtxt: Text;
        CommentName: Option JobDescription,Instruction,Description;
        Text010: label 'Order: %1 - %2';
        Text011: label 'Controller: %1 - Device: %2 ';
        Text012: label 'Command No.: %1';
        Text013: label 'Planning Info from Milestone: %1';
        Text014: Label 'Esko BackStage Ticket Name: %1';
        Text015: Label 'Esko BackStage Task Type: %1';
        SmartName_Type: Option "None",PrePress,Production,"PrePress&Production";
        SmartName_EskoProductType: Option "None","Label","Folding Carton","Label&Folding Carton";
    begin
        // Base ICS
        JDFmgt.Attribute(in_JDF, 'JobID', CurrentJobID);

        case PVSCIMSetup."JDF Descriptive Naming" of
            PVSCIMSetup."jdf descriptive naming"::"From Case":
                begin
                    JDFmgt.Attribute(in_JDF, 'DescriptiveName', CaseRec."Job Name");
                end;
            PVSCIMSetup."jdf descriptive naming"::"From Job":
                begin
                    JDFmgt.Attribute(in_JDF, 'DescriptiveName', JobRec."Job Name");
                end;
        end;

        IDtxt := StrSubstNo('PVS_%1-%2', JobRec.ID, JobRec.Job);
        JDFmgt.Attribute(in_JDF, 'ID', IDtxt);

        CurrentJobPartID := StrSubstNo('PVS_%1-%2', JobRec.ID, JobRec.Job);
        JDFmgt.Use_Test_JobID(CurrentJobPartID, Current_CommandRec, Current_ControllerRec);
        JDFmgt.Attribute(in_JDF, 'JobPartID', CurrentJobPartID);

        JDFmgt.Attribute(in_JDF, 'Status', 'Waiting');
        JDFmgt.Attribute(in_JDF, 'Type', in_Type);

        JDFstandard.JDF_Node_Data(in_JDF, in_Type);

        // Add Some Huma Readable Info
        in_JDF.Create_Comment(StrSubstNo(Text009, JobRec.ID, JobRec.Job, JobRec.Version));
        in_JDF.Create_Comment(StrSubstNo(Text010, CaseRec."Order No.", CaseRec."Job Name"));
        in_JDF.Create_Comment(StrSubstNo(Text011, Current_DeviceRec."Controller Code", Current_DeviceRec.Code));
        in_JDF.Create_Comment(StrSubstNo(Text012, Current_CommandRec."Entry No."));
        in_JDF.Create_Comment('');
        in_JDF.Create_Comment(Current_ControllerRec."Target URL");
        if Current_ControllerRec."Private Namespace" = Current_ControllerRec."Private Namespace"::"PTE Esko" then begin
            in_JDF.Create_Comment('');
            in_JDF.Create_Comment('EskoIntegration');
            in_JDF.Create_Comment(StrSubstNo(Text014, Current_CommandRec."PTE Esko BackStage Ticket Name"));
            in_JDF.Create_Comment(StrSubstNo(Text015, Current_CommandRec."PTE Esko BackStage Task Type"));
            in_JDF.Create_Comment('EskoIntegration');
        end;

    end;

    local procedure Job_Esko_BackstageTask_InPutRunlist(var in_JDF: Codeunit "PVS CIM JDF Document"; in_isCombinedNode: Boolean; in_Pool: Boolean)
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
        URLTxt: List of [Text];
        RunlistURLTxt: Text;
        Counter: Integer;
        i: Integer;
        RunListEntries: Integer;
    begin
        if in_Pool then begin
            JDFmgt.Element(in_JDF, 'RunList');
            JDFmgt.Attribute(in_JDF, 'ID', 'RNL' + JDFmgt.Encode_Job_ID(JobRec) + '_Task_Input');
            JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
            JDFmgt.Attribute(in_JDF, 'Status', 'Available');
            JDFmgt.Attribute(in_JDF, 'DescriptiveName', 'PVS External Runlist');
            JDFmgt.Attribute(in_JDF, 'PartUsage', 'Implicit');

            Job_Esko_BackstageTask_InPutRunlist_GetUrl(URLTxt);
            if (URLTxt.Count() <> 0) then begin
                Counter := URLTxt.Count();
                RunListEntries := 0;

                for i := 1 to Counter do begin
                    RunListEntries += 1;
                    if (URLTxt.Get(i) <> '') then begin
                        RunlistURLTxt := URLTxt.Get(i);
                        // if (StrPos(RunlistURLTxt, '\\')) = 1 then
                        //     // UNC Path
                        //     RunlistURLTxt := 'file:' + ConvertStr(RunlistURLTxt, '\', '/')
                        // else
                        //     // Local Path
                        //     RunlistURLTxt := 'file:///' + ConvertStr(RunlistURLTxt, '\', '/');
                        // PVSCIMGenericFunctions.Fix_URL(RunlistURLTxt);
                    end else
                        RunlistURLTxt := '<this/>';

                    if (Counter > 1) then begin
                        JDFmgt.Element(in_JDF, 'RunList');
                        JDFmgt.Attribute(in_JDF, 'Run', Format(i - 1));
                    end;

                    JDFmgt.Element(in_JDF, 'LayoutElement');
                    JDFmgt.Element(in_JDF, 'FileSpec');
                    JDFmgt.Attribute(in_JDF, 'URL', RunlistURLTxt);
                    JDFmgt.Element_Close(in_JDF);
                    JDFmgt.Element_Close(in_JDF);

                    if (Counter > 1) then begin
                        JDFmgt.Element_Close(in_JDF);
                    end;
                end;

                if (Counter > 1) then
                    JDFmgt.Attribute(in_JDF, 'PartIDKeys', 'Run');
            end else begin
                JDFmgt.Element(in_JDF, 'LayoutElement');
                JDFmgt.Element(in_JDF, 'FileSpec');
                RunlistURLTxt := '<this/>';
                JDFmgt.Attribute(in_JDF, 'URL', RunlistURLTxt);
                JDFmgt.Element_Close(in_JDF);
                JDFmgt.Element_Close(in_JDF);
            end;
            JDFmgt.Element_Close(in_JDF);
        end else begin

        end;
    end;

    local procedure Job_Esko_BackstageTask_InPutRunlist_GetUrl(Var URLTxt: List of [Text])
    var
        is_handled: Boolean;
    begin
        PVS_OnBefore_Job_Esko_BackstageTask_InPutRunlist_GetUrl(Current_CommandRec, JobRec, URLTxt, is_handled);

        if is_handled then
            exit;

        Case Current_CommandRec."PTE Esko BackStage Ticket Name" of
            '/swft/MISINTEGRATION_upload_and_1-Up_workflow_v2',
            'swft/MISINTEGRATION_upload_and_1-Up_workflow_v2',
            '/swft/MISINTEGRATION_product_pdf_upload_v2':
                begin
                    Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_ID));
                end;
            '/swft/MISINTEGRATION_product_shape_upload_FC':
                begin
                    Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_CADFile_ID()));
                end;
            '/swft/MISINTEGRATION_product_pdf_upload_FC':
                Begin
                    if Current_CommandRec."PTE Esko BackStage Task Type" = Current_CommandRec."PTE Esko BackStage Task Type"::FCProductPDFFrontUpload then begin
                        Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Front_ID()));
                        exit;
                    end else begin
                        if Current_CommandRec."PTE Esko BackStage Task Type" = Current_CommandRec."PTE Esko BackStage Task Type"::FCProductPDFBackUpload then begin
                            Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()));
                            exit;
                        end;
                    End;
                    Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Front_ID()));
                    Insert_Runlist_Url(URLTxt, 2, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()));
                end;
            '/swft/MISINTEGRATION_product_shape+pdf_upload_FC',
             '/swft/MISINTEGRATION_product_shape+pdf_upload+1upwf_FC':
                begin
                    Insert_Runlist_Url(URLTxt, 1, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_CADFile_ID()));
                    Insert_Runlist_Url(URLTxt, 2, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Front_ID()));
                    Insert_Runlist_Url(URLTxt, 3, PVSJDFVendorManagement.Esko_Item_Get_ItemAttribute_Value(JobRec."Item No.", PVSJDFVendorManagement.Esko_Get_ItemAttribute_ProductPDF_Back_ID()));
                end;
        end;

    end;

    local procedure Insert_Runlist_Url(Var URLTxt: List of [Text]; index: Integer; RunlistURLTxt: Text)
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if index = 0 then
            exit;
        if RunlistURLTxt = '' then
            exit;

        if (StrPos(RunlistURLTxt, '\\')) = 1 then
            // UNC Path
            RunlistURLTxt := 'file:' + ConvertStr(RunlistURLTxt, '\', '/')
        else
            // Local Path
            RunlistURLTxt := 'file:///' + ConvertStr(RunlistURLTxt, '\', '/');
        PVSCIMGenericFunctions.Fix_URL(RunlistURLTxt);


        URLTxt.insert(index, RunlistURLTxt);
    end;

    local procedure Job_Esko_BackstageTask_OutPutRunlist(var in_JDF: Codeunit "PVS CIM JDF Document"; in_isCombinedNode: Boolean; in_Pool: Boolean)
    begin
        if in_Pool then begin
            JDFmgt.Element(in_JDF, 'RunList');
            JDFmgt.Attribute(in_JDF, 'ID', 'RNL' + JDFmgt.Encode_Job_ID(JobRec) + '_Task_Output');
            JDFmgt.Attribute(in_JDF, 'Class', 'Parameter');
            JDFmgt.Attribute(in_JDF, 'Status', 'Unavailable');
            JDFmgt.Attribute(in_JDF, 'DescriptiveName', 'PVS Esko Task Output Runlist');
            JDFmgt.Element_Close(in_JDF);
        end else begin

        end;
    end;


    [IntegrationEvent(false, false)]
    local procedure PVS_OnBefore_Job_Esko_BackstageTask_InPutRunlist_GetUrl(CommandRec: Record "PVS Workflow Partner Commands"; JobRec: Record "PVS Job"; var URLText: List of [Text]; var is_handled: Boolean)
    begin
    end;

}
