Codeunit 80582 "PTE Esko JDF Vendor Mgt"
{

    trigger OnRun()
    begin
    end;

    //#region Esko Item Category and Attributes
    procedure Esko_Item_CreateItemCategoryAndItemAttributes()
    begin
        Esko_Item_CreateGenericMappings();

        Esko_Item_CreateLabelItemCategoryAndItemAttributes();
        Esko_Item_CreateFCItemCategoryAndItemAttributes();
    end;

    procedure Esko_Item_CreateGenericMappings()
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
        DigitalMappingLbl: Label 'digital', locked = true;
        ApprovalMethodMappingLbl: Label 'Esko ApprovalMethod', locked = true;
        ApprovalRef1MappingLbl: Label 'Esko ApprovalRef1', locked = true;
        ApprovalRef2MappingLbl: Label 'Esko ApprovalRef2', locked = true;
        IntendendetPrintProcessBackMappingLbl: Label 'Esko Back IntendendetPrintProcess', locked = true;
        IntendendetPrintProcess_DetailsBackMappingLbl: Label 'Esko Back IntendendetPrintProcess_Details', locked = true;
        ProductPDFBackLbl: Label 'Esko Back ProductPDF', locked = true;
        ProductStatusBackLbl: Label 'Esko Back ProductStatus', locked = true;
        CADFileMappingLbl: Label 'Esko CAD File', locked = true;
        // CADFileRotateMappingLbl: Label 'Esko CAD File Rotate', locked = true;
        EditingInstructionsMappingLbl: Label 'Esko EditingInstructions', locked = true;
        IntendendetPrintProcessFrontMappingLbl: Label 'Esko Front IntendendetPrintProcess', locked = true;
        IntendendetPrintProcess_DetailsFrontMappingLbl: Label 'Esko Front IntendendetPrintProcess_Details', locked = true;
        ProductPDFFrontLbl: Label 'Esko Front ProductPDF', locked = true;
        ProductStatusFrontLbl: Label 'Esko Front ProductStatus', locked = true;
        IntendendetPrintProcessMappingLbl: Label 'Esko IntendendetPrintProcess', locked = true;
        IntendendetPrintProcess_DetailsMappingLbl: Label 'Esko IntendendetPrintProcess_Details', locked = true;
        PrePressWorkflowLbl: Label 'Esko PrePress Workflow', locked = true;
        ProductBarcodeTypeMappingLbl: Label 'Esko Product Barcode Type', locked = true;
        ProductBarcodeValueMappingLbl: Label 'Esko Product Barcode Value', locked = true;
        ProductPDFMappingLbl: Label 'Esko Product PDF', locked = true;
        ProductStatusMappingLbl: Label 'Esko ProductStatus', locked = true;
        ManualMappingLbl: Label 'Manual', locked = true;
        MISMappingLbl: Label 'MIS', locked = true;
        NoMappingLbl: Label 'No', locked = true;
        OffsetMappingLbl: Label 'offset', locked = true;
        ShareApproveLbl: Label 'ShareApprove', locked = true;
        WebCenterMappingLbl: Label 'WebCenter', locked = true;
        YesMappingLbl: Label 'Yes', locked = true;
    begin
        // EskoAEProductStatus
        Esko_Item_CreateGenericMappings_EskoAEProductStatus_Entries(PVSGenericMapping);

        // EskoAEItemAttributes
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'Manual', ManualMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'MIS', MISMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'WebCenter', WebCenterMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'ShareApprove', ShareApproveLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ApprovalMethod_Code(), ApprovalMethodMappingLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'offset', OffsetMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'digital', DigitalMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Code(), IntendendetPrintProcessMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Code(), IntendendetPrintProcess_DetailsMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ApprovalRef1_Code(), ApprovalRef1MappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ApprovalRef2_Code(), ApprovalRef2MappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductStatus_Code(), ProductStatusMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductBarcodeType_Code(), ProductBarcodeTypeMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductBarcodeValue_Code(), ProductBarcodeValueMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductPDF_Code(), ProductPDFMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_EditingInstructions_Code(), EditingInstructionsMappingLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_CADFile_Code(), CADFileMappingLbl, true);

        // PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'Yes', YesMappingLbl, true);
        // PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'No', NoMappingLbl, true);
        // PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_CADFileRotate_Code(), CADFileRotateMappingLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_Code(), IntendendetPrintProcessFrontMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_Code(), IntendendetPrintProcess_DetailsFrontMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_Code(), IntendendetPrintProcessBackMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_Code(), IntendendetPrintProcess_DetailsBackMappingLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductStatus_Front_Code(), ProductStatusFrontLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductStatus_Back_Code(), ProductStatusBackLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductPDF_Front_Code(), ProductPDFFrontLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductPDF_Back_Code(), ProductPDFBackLbl, true);

        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_PrePressWorkflow_Code(), PrePressWorkflowLbl, true);
        // PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, Esko_Get_ItemAttribute_ProductionWorkflow_Code(), ProductionWorkflowLbl, true);
    end;

    local procedure Esko_Item_CreateGenericMappings_EskoAEProductStatus_Entries(var PVSGenericMapping: Record "PVS Generic Mapping")
    var
        CADFileErrorMappingLbl: Label 'CAD File Error', locked = true;
        CADSizeNOKMappingLbl: Label 'CAD Size Error', locked = true;
        CADSizeOKMappingLbl: Label 'CAD Size OK', locked = true;
        DigitalArtArrivedMappingLbl: Label 'File arrived', locked = true;
        DigitalArtFileErrorMappingLbl: Label 'File error', locked = true;
        DigitalArtUploadedMappingLbl: Label 'Files uploaded', locked = true;
        DigitalArtUpdatedMappingLbl: Label 'File updated', locked = true;
        NoDieMappingLbl: Label 'No Die', locked = true;
        ObsoleteMappingLbl: Label 'Obsolete', locked = true;
        PageProofResultsAvailableMappingLbl: Label 'PageProofResultsAvailable', locked = true;
        PreflightErrorMappingLbl: Label 'Preflight not OK', locked = true;
        PreflightOKMappingLbl: Label 'Preflight OK', locked = true;
        PrepressPreflightErrorMappingLbl: Label 'Prepress Preflight not OK', locked = true;
        PrepressPreflightOKMappingLbl: Label 'Prepress Preflight OK', locked = true;
        PrepressSizeNOKMappingLbl: Label 'Prepress Size not OK', locked = true;
        PrepressSizeOKMappingLbl: Label 'Prepress Size OK', locked = true;
        PrepressWorkflowAbortedMappingLbl: Label 'Prepress Workflow Aborted', locked = true;
        PageApprovedMappingLbl: Label 'Proof approved', locked = true;
        PageProofedMappingLbl: Label 'Proof ready', locked = true;
        PageRejectedMappingLbl: Label 'Proof rejected', locked = true;
        ProofSentMappingLbl: Label 'Proofs sent', locked = true;
        SizeNOKMappingLbl: Label 'Size not OK', locked = true;
        SizeOKMappingLbl: Label 'Size OK', locked = true;
        WaitingForFilesMappingLbl: Label 'Waiting for file', locked = true;
    begin
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'WaitingForFiles', WaitingForFilesMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUploaded', DigitalArtUploadedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtFileError', DigitalArtFileErrorMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."Mapping Usage"::EskoAEProductStatus, 'CADFileError', CADFileErrorMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtArrived', DigitalArtArrivedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeNOK', SizeNOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."Mapping Usage"::EskoAEProductStatus, 'CADSizeNOK', CADSizeNOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeOK', SizeOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."Mapping Usage"::EskoAEProductStatus, 'CADSizeOK', CADSizeOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'NoDie', NoDieMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightError', PreflightErrorMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightOK', PreflightOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeNOK', PrepressSizeNOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUpdated', DigitalArtUpdatedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeOK', PrepressSizeOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightError', PrepressPreflightErrorMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightOK', PrepressPreflightOKMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofed', PageProofedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'ProofSent', ProofSentMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofResultsAvailable', PageProofResultsAvailableMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageRejected', PageRejectedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageApproved', PageApprovedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Prepress Workflow Aborted', PrepressWorkflowAbortedMappingLbl, true);
        PVSGenericMapping.CreateGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Obsolete', ObsoleteMappingLbl, true);
    end;

    //#endregion


    //#region Esko Label
    procedure Esko_LabelIntegrationIsActive() Is_EskoJDFLabelIntegrationActive: Boolean
    var
        PVSCIMSetup: Record "PVS CIM Setup";
    begin
        if PVSCIMSetup.FindFirst() then
            Is_EskoJDFLabelIntegrationActive := PVSCIMSetup."PTEEskoIsJDFIntegrationActive"();
    end;

    procedure Esko_Item_GetUnwindValue(in_ItemNo: Code[20]; var out_EskoWindingValue: Integer): Boolean
    var
        ItemRec: Record Item;
    begin
        // 0 ,
        // 1 InsideTopFirst,
        // 2 OutsideTopFirst,
        // 3 InsideBottomFirst,
        // 4 OutsideBottomFirst,
        // 5 InsideRightSideFirst,
        // 6 OutsideRightSideFirs,
        // 7 InsideLeftSideFirst,
        // 8 OutsideLeftSideFirst,
        // 9 Sheeting,
        // 10 Folding

        out_EskoWindingValue := 0;

        if not ItemRec.Get(in_ItemNo) then
            exit(false);

        case ItemRec."PVS Unwind" of
            ItemRec."pvs unwind"::InsideBottomFirst:
                out_EskoWindingValue := 6; // 6 OutsideRightSideFirs

            ItemRec."pvs unwind"::InsideLeftSideFirst:
                out_EskoWindingValue := 8;   // 8 OutsideLeftSideFirst,

            ItemRec."pvs unwind"::InsideRightSideFirst:
                out_EskoWindingValue := 7; // 7 InsideLeftSideFirst,

            ItemRec."pvs unwind"::InsideTopFirst:
                out_EskoWindingValue := 5; // 5 InsideRightSideFirst,

            ItemRec."pvs unwind"::OutsideBottomFirst:
                out_EskoWindingValue := 2;  // 2 OutsideTopFirst,

            ItemRec."pvs unwind"::OutsideLeftSideFirst:
                out_EskoWindingValue := 4; // 4 OutsideBottomFirst,

            ItemRec."pvs unwind"::OutsideRightSideFirs:
                out_EskoWindingValue := 3; // 3 InsideBottomFirst,

            ItemRec."pvs unwind"::OutsideTopFirst:
                out_EskoWindingValue := 1; // 1 InsideTopFirst,
            else
                exit(false);
        end;

        exit(true);
    end;

    procedure Esko_Item_CreateLabelItemCategoryAndItemAttributes()
    var
        ItemCategory: Record "Item Category";
        NewEskoAttributeID: Integer;
        NewEskoAttributeValueID: Integer;
        Esko_AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        // New Item Category
        ItemCategory.Init();
        ItemCategory.Code := Esko_Get_Label_ItemCategory_Code();
        ItemCategory.Description := CopyStr(Esko_Get_Label_ItemCategory_Description(), 1, MaxStrLen(ItemCategory.Description));
        if ItemCategory.Insert() then;

        // ApprovalMethod
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalMethod_Description(), Esko_attributetype::Option);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValues_ApprovalMethod(NewEskoAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ProductionWorkflow
        // NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductionWorkflow_Description(), Esko_attributetype::Option);
        // NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '/swft/MISINTEGRATION_production_workflow_v2');
        // Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // PrePressWorkflow
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_PrePressWorkflow_Description(), Esko_attributetype::Option);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '/swft/MISINTEGRATION_product_pdf_upload_v2');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // IntendendetPrintProcess
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Description(), Esko_attributetype::Option);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess(NewEskoAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // IntendendetPrintProcess_Details
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Description(), Esko_attributetype::Option);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ApprovalRef1
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalRef1_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ApprovalRef2
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalRef2_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ProductStatus
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductStatus_Description(), Esko_attributetype::Option);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValues_ProductStatus(NewEskoAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ProductPDF
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductPDF_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ProductBarcodeType
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductBarcodeType_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // ProductBarcodeValue
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductBarcodeValue_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);

        // EditingInstructions
        NewEskoAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_EditingInstructions_Description(), Esko_attributetype::Text);
        NewEskoAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemCategory.Code, NewEskoAttributeID, NewEskoAttributeValueID);
    end;

    procedure Esko_Item_CreateItemAttribute(in_AttributeName: Text; in_AttributeType: Option Option,Text,"Integer",Decimal) AttributeID: Integer
    var
        CurrentItemAttributes: Record "Item Attribute";
        ItemAttribute: Record "Item Attribute";
    begin
        // New Item Attribute
        CurrentItemAttributes.SetRange(Name, in_AttributeName);
        CurrentItemAttributes.SetRange(Type, in_AttributeType);
        if Esko_Item_GetAttributeID(in_AttributeName, in_AttributeType) <> 0 then
            exit(Esko_Item_GetAttributeID(in_AttributeName, in_AttributeType));

        ItemAttribute.Init();
        ItemAttribute.Name := CopyStr(in_AttributeName, 1, MaxStrLen(ItemAttribute.Name));
        ItemAttribute.Type := in_AttributeType;
        if ItemAttribute.Insert() then
            exit(ItemAttribute.ID);

        exit(0);
    end;

    local procedure Esko_Item_CreateItemAttributeValues_ApprovalMethod(in_AttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if in_AttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'Manual'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'MIS'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'ShareApprove'));
        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'WebCenter'));
    end;

    local procedure Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess(in_AttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if in_AttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'offset'));
        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'digital'));
    end;

    local procedure Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess_Front(in_AttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if in_AttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'offset'));
        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'digital'));
    end;

    local procedure Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess_Back(in_AttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if in_AttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'offset'));
        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'digital'));
    end;

    // local procedure Esko_Item_CreateItemAttributeValues_CADFileRotate(in_AttributeID: Integer) ItemAttributeValueID: Integer
    // var
    //     PVSGenericMapping: Record "PVS Generic Mapping";
    // begin
    //     if in_AttributeID = 0 then
    //         exit(0);
    //
    //     Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'Yes'));
    //     ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, 'No'));
    // end;

    procedure Esko_Item_CreateItemAttributeValues_ProductStatus(in_AttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if in_AttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUploaded'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtFileError'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtArrived'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeNOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'NoDie'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightError'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeNOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUpdated'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightError'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightOK'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofed'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'ProofSent'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofResultsAvailable'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageRejected'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageApproved'));
        Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Obsolete'));

        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(in_AttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'WaitingForFiles'));
    end;

    procedure Esko_Item_CreateItemAttributeValue(in_AttributeID: Integer; in_AttributeValue: Text) ItemAttributeValueID: Integer
    var
        NewItemAttributeValue: Record "Item Attribute Value";
        ExistingItemAttributeValue: Record "Item Attribute Value";
    begin
        ExistingItemAttributeValue.SetRange("Attribute ID", in_AttributeID);
        ExistingItemAttributeValue.SetRange(Value, CopyStr(in_AttributeValue, 1, MaxStrLen(NewItemAttributeValue.Value)));
        if ExistingItemAttributeValue.findfirst() then
            exit(ExistingItemAttributeValue.ID);

        NewItemAttributeValue.Init();
        NewItemAttributeValue."Attribute ID" := in_AttributeID;
        NewItemAttributeValue.Value := CopyStr(in_AttributeValue, 1, MaxStrLen(NewItemAttributeValue.Value));
        if NewItemAttributeValue.Insert() then
            exit(NewItemAttributeValue.ID);

        exit(0);
    end;

    procedure Esko_Item_CreateItemAttributeValueMapping(in_CategoryCode: Code[20]; in_AttributeID: Integer; in_AttributeValueID: Integer)
    var
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
    begin
        ItemAttributeValueMapping.Init();
        ItemAttributeValueMapping."Table ID" := 5722;
        ItemAttributeValueMapping."No." := in_CategoryCode;
        ItemAttributeValueMapping."Item Attribute ID" := in_AttributeID;
        ItemAttributeValueMapping."Item Attribute Value ID" := in_AttributeValueID;
        if ItemAttributeValueMapping.Insert() then;
    end;

    procedure Esko_Item_GetAttributeID(in_AttributeName: Text; in_AttributeType: Option Option,Text,"Integer",Decimal) AttributeID: Integer
    var
        ItemAttribute: Record "Item Attribute";
    begin
        // New Item Attribute
        ItemAttribute.SetRange(Name, in_AttributeName);
        ItemAttribute.SetRange(Type, in_AttributeType);
        if ItemAttribute.FindFirst() then
            exit(ItemAttribute.ID);

        exit(0);
    end;

    procedure Esko_Item_Get_ItemAttribute_Value(in_ItemNo: Code[20]; in_ItemAttributeID: Integer): Text
    var
        ItemAttributeValue: Record "Item Attribute Value";
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
    begin
        ItemAttributeValueMapping.SetRange("Table ID", 27);
        ItemAttributeValueMapping.SetRange("No.", in_ItemNo);
        ItemAttributeValueMapping.SetRange("Item Attribute ID", in_ItemAttributeID);
        if ItemAttributeValueMapping.FindFirst() then begin
            ItemAttributeValue.SetRange("Attribute ID", ItemAttributeValueMapping."Item Attribute ID");
            ItemAttributeValue.SetRange(ID, ItemAttributeValueMapping."Item Attribute Value ID");
            if ItemAttributeValue.FindFirst() then
                exit(ItemAttributeValue.Value);
        end;

        exit('');
    end;

    procedure Esko_Item_Get_ItemAttributeID(in_AttributeID: Integer; in_AttributeValue: Text) ItemAttributeValueID: Integer
    var
        ItemAttributeValue: Record "Item Attribute Value";
    begin
        ItemAttributeValue.Reset();
        ItemAttributeValue.SetRange("Attribute ID", in_AttributeID);
        ItemAttributeValue.SetRange(Value, in_AttributeValue);
        if ItemAttributeValue.FindFirst() then
            exit(ItemAttributeValue.ID);

        exit(0);
    end;

    procedure Esko_Item_Add_ItemAttributeID(in_AttributeID: Integer; in_AttributeValue: Text) ItemAttributeValueID: Integer
    var
        ItemAttributeValue: Record "Item Attribute Value";
        CheckID: Integer;
    begin
        CheckID := Esko_Item_Get_ItemAttributeID(in_AttributeID, in_AttributeValue);

        if CheckID <> 0 then
            exit(CheckID);

        ItemAttributeValue.Init();
        ItemAttributeValue."Attribute ID" := in_AttributeID;
        ItemAttributeValue.Value := CopyStr(in_AttributeValue, 1, MaxStrLen(ItemAttributeValue.Value));
        if ItemAttributeValue.Insert(true) then
            exit(ItemAttributeValue.ID);

        exit(0);
    end;

    procedure Esko_Item_Set_ItemAttribute_Value(in_ItemNo: Code[20]; in_ItemAttributeID: Integer; in_ItemAttributeValue: Text): Text
    var
        ItemAttributeValueMapping: Record "Item Attribute Value Mapping";
        NewItemAttributeValueID: Integer;
    begin
        ItemAttributeValueMapping.SetRange("Table ID", 27);
        ItemAttributeValueMapping.SetRange("No.", in_ItemNo);
        ItemAttributeValueMapping.SetRange("Item Attribute ID", in_ItemAttributeID);
        if ItemAttributeValueMapping.FindSet() then begin
            NewItemAttributeValueID := Esko_Item_Add_ItemAttributeID(in_ItemAttributeID, in_ItemAttributeValue);

            if NewItemAttributeValueID <> 0 then begin
                if ItemAttributeValueMapping."Item Attribute Value ID" <> NewItemAttributeValueID then begin
                    ItemAttributeValueMapping."Item Attribute Value ID" := NewItemAttributeValueID;
                    ItemAttributeValueMapping.Modify(true);
                end;
            end else begin
                ItemAttributeValueMapping.Init();
                ItemAttributeValueMapping."Table ID" := 27;
                ItemAttributeValueMapping."No." := in_ItemNo;
                ItemAttributeValueMapping."Item Attribute ID" := in_ItemAttributeID;
                ItemAttributeValueMapping."Item Attribute Value ID" := NewItemAttributeValueID;
                ItemAttributeValueMapping.Insert(true);
            end;
        end;

        exit('');
    end;

    procedure Esko_Get_Label_ItemCategory_Code(): Code[20]
    begin
        exit('ESKO LABEL');
    end;

    procedure Esko_Get_Label_ItemCategory_Description(): Text
    begin
        exit('Esko Label');
    end;

    procedure Esko_Get_ItemAttribute_Description(in_AttributeValue: Text): Text
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        exit(PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEItemAttributes, in_AttributeValue));
    end;

    procedure Esko_Get_ItemAttribute_ApprovalMethod_Code(): Text
    begin
        exit('ApprovalMethod');
    end;

    procedure Esko_Get_ItemAttribute_ApprovalMethod_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ApprovalMethod'));
    end;

    procedure Esko_Get_ItemAttribute_ApprovalMethod_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ApprovalMethod_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_ApprovalMethod_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ApprovalMethod_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Code(): Text
    begin
        exit('IntendendetPrintProcess');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Code(): Text
    begin
        exit('IntendendetPrintProcess_Details');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess_Details'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Details_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_ApprovalRef1_Code(): Text
    begin
        exit('ApprovalRef1');
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Front_Code(): Text
    begin
        exit('ProductStatus_Front');
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Front_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductStatus_Front'));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Front_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductStatus_Front_Description(), Attributetype::Option));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Front_Value(in_ItemNo: Code[20]): Text
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
        AttributeValue: Text;
    begin
        AttributeValue := Esko_Item_Get_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_Front_ID());

        exit(PVSGenericMapping.EncodeGenericMappingValue(PVSGenericMapping."mapping usage"::EskoAEProductStatus, AttributeValue));
    end;

    procedure Esko_Set_ItemAttribute_ProductStatus_Front_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_Front_ID(), Esko_Get_ItemAttribute_ProductStatus_MappingValue(in_ItemAttributeValue));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Back_Code(): Text
    begin
        exit('ProductStatus_Back');
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Back_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductStatus_Back'));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Back_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductStatus_Back_Description(), Attributetype::Option));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Back_Value(in_ItemNo: Code[20]): Text
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
        AttributeValue: Text;
    begin
        AttributeValue := Esko_Item_Get_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_Back_ID());

        exit(PVSGenericMapping.EncodeGenericMappingValue(PVSGenericMapping."mapping usage"::EskoAEProductStatus, AttributeValue));
    end;

    procedure Esko_Set_ItemAttribute_ProductStatus_Back_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_Back_ID(), Esko_Get_ItemAttribute_ProductStatus_MappingValue(in_ItemAttributeValue));
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Front_Code(): Text
    begin
        exit('ProductPDF_Front');
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Front_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductPDF_Front'));
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Front_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductPDF_Front_Description(), Attributetype::Text));
    end;

    procedure Esko_Set_ItemAttribute_ProductPDF_Front_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductPDF_Front_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Back_Code(): Text
    begin
        exit('ProductPDF_Back');
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Back_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductPDF_Back'));
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Back_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductPDF_Back_Description(), Attributetype::Text));
    end;

    procedure Esko_Set_ItemAttribute_ProductPDF_Back_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductPDF_Back_ID(), in_ItemAttributeValue);
    end;


    // procedure Esko_Get_ItemAttribute_ProductPDF_Front_Code(): Text
    // begin
    //     exit('ProductPDF_Front');
    // end;
    //
    // procedure Esko_Get_ItemAttribute_ProductPDF_Front_Description(): Text
    // begin
    //     exit(Esko_Get_ItemAttribute_Description('ProductPDF_Front'));
    // end;
    //
    // procedure Esko_Get_ItemAttribute_ProductPDF_Front_ID(): Integer
    // var
    //     AttributeType: Option Option,Text,"Integer",Decimal;
    // begin
    //     exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductPDF_Front_Description(), Attributetype::Integer));
    // end;
    //
    // procedure Esko_Set_ItemAttribute_ProductPDF_Front_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    // begin
    //     Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductPDF_Front_ID(), in_ItemAttributeValue);
    // end;
    //
    // procedure Esko_Get_ItemAttribute_ProductPDF_Back_Code(): Text
    // begin
    //     exit('ProductPDF_Back');
    // end;
    //
    // procedure Esko_Get_ItemAttribute_ProductPDF_Back_Description(): Text
    // begin
    //     exit(Esko_Get_ItemAttribute_Description('ProductPDF_Back'));
    // end;
    //
    // procedure Esko_Get_ItemAttribute_ProductPDF_Back_ID(): Integer
    // var
    //     AttributeType: Option Option,Text,"Integer",Decimal;
    // begin
    //     exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductPDF_Back_Description(), Attributetype::Integer));
    // end;
    //
    // procedure Esko_Set_ItemAttribute_ProductPDF_Back_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    // begin
    //     Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductPDF_Back_ID(), in_ItemAttributeValue);
    // end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_Code(): Text
    begin
        exit('IntendendetPrintProcess_Front');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess_Front'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Front_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_ID(), in_ItemAttributeValue);
    end;


    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_Code(): Text
    begin
        exit('IntendendetPrintProcess_Details_Front');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess_Details_Front'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Details_Front_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_Code(): Text
    begin
        exit('IntendendetPrintProcess_Back');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess_Back'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Back_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_Code(): Text
    begin
        exit('IntendendetPrintProcess_Details_Back');
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('IntendendetPrintProcess_Details_Back'));
    end;

    procedure Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_Description(), Attributetype::Option));
    end;

    procedure Esko_Set_ItemAttribute_IntendendetPrintProcess_Details_Back_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_ID(), in_ItemAttributeValue);
    end;


    procedure Esko_Get_ItemAttribute_ApprovalRef1_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ApprovalRef1'));
    end;

    procedure Esko_Get_ItemAttribute_ApprovalRef1_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ApprovalRef1_Description(), Attributetype::Text));
    end;

    procedure Esko_Set_ItemAttribute_ApprovalRef1_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ApprovalRef1_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_ApprovalRef2_Code(): Text
    begin
        exit('ApprovalRef2');
    end;

    procedure Esko_Get_ItemAttribute_ApprovalRef2_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ApprovalRef2'));
    end;

    procedure Esko_Get_ItemAttribute_ApprovalRef2_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ApprovalRef2_Description(), Attributetype::Text));
    end;

    procedure Esko_Set_ItemAttribute_ApprovalRef2_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ApprovalRef2_ID(), in_ItemAttributeValue);
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Code(): Text
    begin
        exit('ProductStatus');
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductStatus'));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductStatus_Description(), Attributetype::Option));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_Value(in_ItemNo: Code[20]): Text
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
        AttributeValue: Text;
    begin
        AttributeValue := Esko_Item_Get_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_ID());

        exit(PVSGenericMapping.EncodeGenericMappingValue(PVSGenericMapping."mapping usage"::EskoAEProductStatus, AttributeValue));
    end;

    procedure Esko_Set_ItemAttribute_ProductStatus_Value(in_ItemNo: Code[20]; in_ItemAttributeValue: Text)
    begin
        Esko_Item_Set_ItemAttribute_Value(in_ItemNo, Esko_Get_ItemAttribute_ProductStatus_ID(), Esko_Get_ItemAttribute_ProductStatus_MappingValue(in_ItemAttributeValue));
    end;

    procedure Esko_Get_ItemAttribute_ProductStatus_MappingValue(in_ItemAttributeValue: Text): Text
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        exit(PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, in_ItemAttributeValue));
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeType_Code(): Text
    begin
        exit('ProductBarcodeType');
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeType_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductBarcodeType'));
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeType_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductBarcodeType_Description(), Attributetype::Text));
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeValue_Code(): Text
    begin
        exit('ProductBarcodeValue');
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeValue_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductBarcodeValue'));
    end;

    procedure Esko_Get_ItemAttribute_ProductBarcodeValue_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductBarcodeValue_Description(), Attributetype::Text));
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Code(): Text
    begin
        exit('ProductPDF');
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('ProductPDF'));
    end;

    procedure Esko_Get_ItemAttribute_ProductPDF_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductPDF_Description(), Attributetype::Text));
    end;

    procedure Esko_Get_ItemAttribute_CADFile_Code(): Text
    begin
        exit('CADFile');
    end;

    procedure Esko_Get_ItemAttribute_CADFile_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('CADFile'));
    end;

    procedure Esko_Get_ItemAttribute_CADFile_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_CADFile_Description(), Attributetype::Text));
    end;

    // procedure Esko_Get_ItemAttribute_CADFileRotate_Code(): Text
    // begin
    //     exit('CADFileRotate');
    // end;
    //
    // procedure Esko_Get_ItemAttribute_CADFileRotate_Description(): Text
    // begin
    //     exit(Esko_Get_ItemAttribute_Description('CADFileRotate'));
    // end;
    //
    // procedure Esko_Get_ItemAttribute_CADFileRotate_ID(): Integer
    // var
    //     AttributeType: Option Option,Text,"Integer",Decimal;
    // begin
    //     exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_CADFileRotate_Description(), Attributetype::Option));
    // end;

    procedure Esko_Get_ItemAttribute_EditingInstructions_Code(): Text
    begin
        exit('EditingInstructions');
    end;

    procedure Esko_Get_ItemAttribute_EditingInstructions_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('EditingInstructions'));
    end;

    procedure Esko_Get_ItemAttribute_EditingInstructions_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_EditingInstructions_Description(), Attributetype::Text));
    end;

    procedure Esko_Get_ItemAttribute_PrePressWorkflow_Code(): Text
    begin
        exit('PrePressWorkflow');
    end;

    procedure Esko_Get_ItemAttribute_PrePressWorkflow_Description(): Text
    begin
        exit(Esko_Get_ItemAttribute_Description('PrePressWorkflow'));
    end;

    procedure Esko_Get_ItemAttribute_PrePressWorkflow_ID(): Integer
    var
        AttributeType: Option Option,Text,"Integer",Decimal;
    begin
        exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_PrePressWorkflow_Description(), Attributetype::Option));
    end;

    // procedure Esko_Get_ItemAttribute_ProductionWorkflow_Code(): Text
    // begin
    //     exit('ProductionWorkflow');
    // end;

    // procedure Esko_Get_ItemAttribute_ProductionWorkflow_Description(): Text
    // begin
    //     exit(Esko_Get_ItemAttribute_Description('ProductionWorkflow'));
    // end;

    // procedure Esko_Get_ItemAttribute_ProductionWorkflow_ID(): Integer
    // var
    //     AttributeType: Option Option,Text,"Integer",Decimal;
    // begin
    //     exit(Esko_Item_GetAttributeID(Esko_Get_ItemAttribute_ProductionWorkflow_Description(), Attributetype::Option));
    // end;

    procedure Esko_ItemCreate_EskoTask_ProductPDFUpload(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductPDFUpload(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_1UpWorkflow(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_1UpWorkflow(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_RemoveJob(var in_Item: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Item, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_RemoveJob(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductStatus(var in_Item: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Item, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductStatus(PVSCase);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductPDFUpload(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_pdf_upload_v2', true, false, EskoTaskType::LabelProductPDFUpload);
    end;

    procedure Esko_CaseCreate_EskoTask_1UpWorkflow(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_1up_workflow', true, false, EskoTaskType::Label1UpWorkflow);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductStatus(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_status', true, false, EskoTaskType::LabelProductStatus);
    end;

    procedure Esko_CaseCreate_EskoTask_RemoveJob(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/RemoveJob/Default', true, true, EskoTaskType::LabelRemoveJob);
    end;

    procedure Esko_Case_Create_New_Command(var in_PVSCase: Record "PVS Case"; in_EskoTicketName: Text; in_isPrePress: Boolean; in_ForcePrePress: Boolean; in_EskoTaskType: enum "PTE Esko Task Type")
    var
        CommandRec: Record "PVS Workflow Partner Commands";
        PVSCIMManagement: Codeunit "PVS CIM Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        // --- Insert New Esko Task Command
        CommandRec.Reset();
        CommandRec.Init();

        CommandRec.ID := in_PVSCase.ID;
        CommandRec.Command := CommandRec.Command::"PTE Esko Send Task";
        CommandRec."PTE Esko BackStage Ticket Name" := CopyStr(in_EskoTicketName, 1, MaxStrLen(CommandRec."PTE Esko BackStage Ticket Name"));
        CommandRec.Status := CommandRec.Status::New;

        PVSCIMManagement.Get_EntryType(in_PVSCase, CommandRec."Entry Type");

        if in_ForcePrePress then
            CommandRec."Entry Type" := CommandRec."entry type"::Prepress;

        if in_isPrePress then
            CommandRec.TestField("Entry Type", CommandRec."entry type"::Prepress);

        CommandRec."PTE Esko BackStage Task Type" := in_EskoTaskType;

        CommandRec.Insert(true);
    end;

    procedure Esko_WorkflowPartnerCommand_Get_WorkflowTicketName(var in_Rec: Record "PVS Workflow Partner Commands") EskoTicketName: Text
    var
        PVSCase: Record "PVS Case";
        PVSJob: Record "PVS Job";
        PVSProductGroupCase: Record "PVS Product Group";
        PVSProductGroupJob: Record "PVS Product Group";
        PVSItemCase: Record Item;
        PVSItemJob: Record Item;
        PVSCIMController: Record "PVS CIM Controller";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit('');

        if PVSCase.Get(in_Rec.ID) then begin
            if (PVSCase."Product Group" <> '') then
                if not (PVSProductGroupCase.Get(PVSCase."Product Group")) then
                    Clear(PVSProductGroupCase);
            if PVSCase."Finished Goods Item No." <> '' then
                if not PVSItemCase.get(PVSCase."Finished Goods Item No.") then
                    clear(PVSItemCase);
            // if Esko_Item_Get_ItemAttribute_Value(PVSCase."Finished Goods Item No.", Esko_Get_ItemAttribute_PrePressWorkflow_ID()) <> '' then
        end else begin
            Clear(PVSProductGroupCase);
            clear(PVSItemCase);
        end;

        if PVSJob.Get(in_Rec.ID, in_Rec.Job, in_Rec.Version) then begin
            if (PVSJob."Product Group" <> '') then begin
                if not (PVSProductGroupJob.Get(PVSJob."Product Group")) then
                    Clear(PVSProductGroupJob);
            end else
                Clear(PVSProductGroupJob);

            if PVSJob."Item No." <> '' then begin
                if not PVSItemJob.get(PVSJob."Item No.") then
                    clear(PVSItemJob);
            end else
                clear(PVSItemJob);
        end Else begin
            Clear(PVSProductGroupJob);
            clear(PVSItemJob);
        end;

        case in_Rec."Entry Type" of
            in_Rec."entry type"::Prepress:
                begin
                    if PVSCIMController.Get(in_Rec."Controller Code") then
                        if PVSCIMController."PTE Esko Label PrePress Wkfl." <> '' then
                            EskoTicketName := PVSCIMController."PTE Esko Label PrePress Wkfl.";
                    if PVSProductGroupCase."Esko Label PrePress Workflow" <> '' then
                        EskoTicketName := PVSProductGroupCase."Esko Label PrePress Workflow";
                    if PVSProductGroupJob."Esko Label PrePress Workflow" <> '' then
                        EskoTicketName := PVSProductGroupJob."Esko Label PrePress Workflow";

                    if Esko_Item_Get_ItemAttribute_Value(PVSItemCase."No.", Esko_Get_ItemAttribute_PrePressWorkflow_ID()) <> '' then
                        EskoTicketName := Esko_Item_Get_ItemAttribute_Value(PVSItemCase."No.", Esko_Get_ItemAttribute_PrePressWorkflow_ID());
                    if Esko_Item_Get_ItemAttribute_Value(PVSItemJob."No.", Esko_Get_ItemAttribute_PrePressWorkflow_ID()) <> '' then
                        EskoTicketName := Esko_Item_Get_ItemAttribute_Value(PVSItemJob."No.", Esko_Get_ItemAttribute_PrePressWorkflow_ID());
                end;
            in_Rec."entry type"::Production:
                begin
                    if PVSCIMController.Get(in_Rec."Controller Code") then
                        if PVSCIMController."PTE Esko Label Prod. Workflow" <> '' then
                            EskoTicketName := PVSCIMController."PTE Esko Label Prod. Workflow";
                    if PVSProductGroupCase."Esko Label Production Workflow" <> '' then
                        EskoTicketName := PVSProductGroupCase."Esko Label Production Workflow";
                    if PVSProductGroupJob."Esko Label Production Workflow" <> '' then
                        EskoTicketName := PVSProductGroupJob."Esko Label Production Workflow";

                    // if Esko_Item_Get_ItemAttribute_Value(PVSItemCase."No.", Esko_Get_ItemAttribute_ProductionWorkflow_ID()) <> '' then
                    //     EskoTicketName := Esko_Item_Get_ItemAttribute_Value(PVSItemCase."No.", Esko_Get_ItemAttribute_ProductionWorkflow_ID());
                    // if Esko_Item_Get_ItemAttribute_Value(PVSItemJob."No.", Esko_Get_ItemAttribute_ProductionWorkflow_ID()) <> '' then
                    //     EskoTicketName := Esko_Item_Get_ItemAttribute_Value(PVSItemJob."No.", Esko_Get_ItemAttribute_ProductionWorkflow_ID());
                end;
        end;
    end;

    procedure Esko_Case_Estimation_GetUnwindImpactRotationValue(in_PVSJobItem: Record "PVS Job Item"; in_EskoWindingValue: Integer; var out_EskoRotationValue: Integer): Boolean
    var
        PVSJobCalculationDetail: Record "PVS Job Calculation Detail";
        is_Even: Boolean;
    begin
        if in_PVSJobItem.IsEmpty() then
            exit(false);

        PVSJobCalculationDetail.SetRange(ID, in_PVSJobItem.ID);
        PVSJobCalculationDetail.SetRange(Job, in_PVSJobItem.Job);
        PVSJobCalculationDetail.SetRange(Version, in_PVSJobItem.Version);
        PVSJobCalculationDetail.SetRange("Line Type", PVSJobCalculationDetail."line type"::Normal);
        PVSJobCalculationDetail.SetRange("Formula Class", '#ROTATE');
        PVSJobCalculationDetail.SetFilter(Quantity, '<>0');
        if not PVSJobCalculationDetail.FindFirst() then begin
            out_EskoRotationValue := 0;
            exit(true);
        end;

        is_Even := (PVSJobCalculationDetail.Quantity MOD 2) = 0;

        if is_Even then
            case in_EskoWindingValue of
                4, 8:
                    out_EskoRotationValue := 270;
                3, 7:
                    out_EskoRotationValue := 90;
                1, 5:
                    out_EskoRotationValue := 180;
                2, 6:
                    out_EskoRotationValue := 0;
            end
        else
            case in_EskoWindingValue of
                4, 8:
                    out_EskoRotationValue := 90;
                3, 7:
                    out_EskoRotationValue := 270;
                1, 5:
                    out_EskoRotationValue := 0;
                2, 6:
                    out_EskoRotationValue := 180;
            end;

        exit(true);
    end;

    //#endregion Esko Label

    //#region Esko Folding Carton
    procedure Esko_FCIntegrationIsActive() Is_EskoJDFFCIntegrationActive: Boolean
    var
        PVSCIMSetup: Record "PVS CIM Setup";
    begin
        if PVSCIMSetup.FindFirst() then
            Is_EskoJDFFCIntegrationActive := PVSCIMSetup."PTEEskoIsJDFIntegrationActive"();
    end;

    procedure Esko_Item_CreateFCItemCategoryAndItemAttributes()
    var
        ItemFCCategory: Record "Item Category";
        NewEskoFCAttributeID: Integer;
        NewEskoFCAttributeValueID: Integer;
        Esko_FCAttributeType: Option Option,Text,"Integer",Decimal;
    begin
        // New Item Category
        ItemFCCategory.Init();
        ItemFCCategory.Code := Esko_Get_FC_ItemCategory_Code();
        ItemFCCategory.Description := CopyStr(Esko_Get_FC_ItemCategory_Description(), 1, MaxStrLen(ItemFCCategory.Description));
        if ItemFCCategory.Insert() then;

        // ApprovalRef1
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalRef1_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ApprovalRef2
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalRef2_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ApprovalMethod
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ApprovalMethod_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValues_ApprovalMethod(NewEskoFCAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductionWorkflow
        // NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductionWorkflow_Description(), Esko_FCAttributeType::Option);
        // NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '/swft/MISINTEGRATION_production_workflow_FC');
        // Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // PrePressWorkflow
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_PrePressWorkflow_Description(), Esko_FCAttributeType::Option);
        // TODO Default Workflow
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '/swft/MISINTEGRATION_product_shape_upload_FC');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // CADFile
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_CADFile_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // CADFileRotate
        // NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_CADFileRotate_Description(), Esko_FCAttributetype::Option);
        // NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValues_CADFileRotate(NewEskoFCAttributeID);
        // Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // IntendendetPrintProcess - Front
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Front_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess_Front(NewEskoFCAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // IntendendetPrintProcess_Details - Front
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Front_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductStatus - Front
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductStatus_Front_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValues_ProductStatus_Front(NewEskoFCAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // IntendendetPrintProcess - Back
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Back_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue_IntendendetPrintProcess_Back(NewEskoFCAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // IntendendetPrintProcess_Details - Back
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_IntendendetPrintProcess_Details_Back_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductStatus - Back
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductStatus_Back_Description(), Esko_FCAttributeType::Option);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValues_ProductStatus_Back(NewEskoFCAttributeID);
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductPDF - Front
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductPDF_Front_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductPDF - Back
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductPDF_Back_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductPDF - Front
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductPDF_Front_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductPDF - Back
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductPDF_Back_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductStatus
        // NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductStatus_Description(), Esko_FCAttributeType::Option);
        // NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValues_ProductStatus(NewEskoFCAttributeID);
        // Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductBarcodeType
        // NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductBarcodeType_Description(), Esko_FCAttributeType::Text);
        // NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        // Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // ProductBarcodeValue
        // NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_ProductBarcodeValue_Description(), Esko_FCAttributeType::Text);
        // NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        // Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);

        // EditingInstructions
        NewEskoFCAttributeID := Esko_Item_CreateItemAttribute(Esko_Get_ItemAttribute_EditingInstructions_Description(), Esko_FCAttributeType::Text);
        NewEskoFCAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, '');
        Esko_Item_CreateItemAttributeValueMapping(ItemFCCategory.Code, NewEskoFCAttributeID, NewEskoFCAttributeValueID);
    end;

    procedure Esko_Get_FC_ItemCategory_Code(): Code[20]
    begin
        exit('ESKO FOLDING CARTON');
    end;

    procedure Esko_Get_FC_ItemCategory_Description(): Text
    begin
        exit('Esko Folding Carton');
    end;

    procedure Esko_CaseCreate_EskoTask_ProductCADUpload(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_shape_upload_FC', true, false, EskoTaskType::FCProductCADUpload);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductPDFFrontUpload(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_pdf_upload_FC', true, false, EskoTaskType::FCProductPDFFrontUpload);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductPDFBackUpload(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_pdf_upload_FC', true, false, EskoTaskType::FCProductPDFBackUpload);
    end;

    procedure Esko_CaseCreate_EskoTask_1UpWorkflow_Front_FC(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_1up_workflow_FC', true, false, EskoTaskType::FC1UpWorkflow_Front_FC);
    end;

    procedure Esko_CaseCreate_EskoTask_1UpWorkflow_Back_FC(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_1up_workflow_FC', true, false, EskoTaskType::FC1UpWorkflow_Back_FC);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductStatusFront(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_status_FC', true, false, EskoTaskType::FCProductStatusFront);
    end;

    procedure Esko_CaseCreate_EskoTask_ProductStatusBack(var in_PVSCase: Record "PVS Case")
    var
        EskoTaskType: enum "PTE Esko Task Type";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        Esko_Case_Create_New_Command(in_PVSCase, '/swft/MISINTEGRATION_product_status_FC', true, false, EskoTaskType::FCProductStatusBack);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductCADUpload(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductCADUpload(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductPDFFrontUpload(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductPDFFrontUpload(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductPDFBackUpload(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductPDFBackUpload(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_1UpWorkflow_Front_FC(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_1UpWorkflow_Front_FC(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_1UpWorkflow_Back_FC(var in_Rec: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Rec, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_1UpWorkflow_Back_FC(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductStatusFront(var in_Item: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Item, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductStatusFront(PVSCase);
    end;

    procedure Esko_ItemCreate_EskoTask_ProductStatusBack(var in_Item: Record Item)
    var
        PVSCase: Record "PVS Case";
        PVSItemManagement: Codeunit "PVS Item Management";
    begin
        if not Esko_LabelIntegrationIsActive() then
            exit;

        PVSItemManagement.Item_Get_LatestPrePressCase(in_Item, PVSCase);

        if not PVSCase.IsEmpty() then
            Esko_CaseCreate_EskoTask_ProductStatusBack(PVSCase);
    end;

    //#endregion Esko Folding Carton

    local procedure Esko_Item_CreateItemAttributeValues_ProductStatus_Front(NewEskoFCAttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if NewEskoFCAttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUploaded'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtFileError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADFileError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtArrived'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADSizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADSizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'NoDie'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUpdated'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofed'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'ProofSent'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofResultsAvailable'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageRejected'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageApproved'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Prepress Workflow Aborted'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Obsolete'));

        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'WaitingForFiles'));
    end;

    local procedure Esko_Item_CreateItemAttributeValues_ProductStatus_Back(NewEskoFCAttributeID: Integer) ItemAttributeValueID: Integer
    var
        PVSGenericMapping: Record "PVS Generic Mapping";
    begin
        if NewEskoFCAttributeID = 0 then
            exit(0);

        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUploaded'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtFileError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADFileError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtArrived'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADSizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'SizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'CADSizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'NoDie'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PreflightOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeNOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'DigitalArtUpdated'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressSizeOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightError'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PrepressPreflightOK'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofed'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'ProofSent'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageProofResultsAvailable'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageRejected'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'PageApproved'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Prepress Workflow Aborted'));
        Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'Obsolete'));

        ItemAttributeValueID := Esko_Item_CreateItemAttributeValue(NewEskoFCAttributeID, PVSGenericMapping.DecodeGenericMapping(PVSGenericMapping."mapping usage"::EskoAEProductStatus, 'WaitingForFiles'));
    end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS Item Management", 'PVS_OnBeforeInsert_PrePressCase', '', false, false)]
    // local procedure PVS_OnBeforeInsert_PrePressCase(var CaseRec: Record "PVS Case");
    // begin
    //     // TODO

    //     // TODO
    // end;


}

