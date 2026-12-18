codeunit 80600 "PTE Kodak JDF Subscribers"
{
    procedure Kodak_RaiseExternalEvent(in_PVSCIMController: Record "PVS CIM Controller"; in_RuleSetPath: Text; in_Source: Text; in_SourceMachine: Text; in_SourceMachineIP: Text; in_Arg_1_NodeName: Text; in_Arg_1_NodeText: Text; in_Arg_2_NodeName: Text; in_Arg_2_NodeText: Text; in_Arg_3_NodeName: Text; in_Arg_3_NodeText: Text)
    var
        PVSCIMSetup: Record "PVS CIM Setup";
        PVSCIMController: Record "PVS CIM Controller";
        OUT_Message: BigText;
        RETURN_Message: BigText;
        TargetURL: Text;
    begin
        if not PVSCIMController.Get(in_PVSCIMController.Code) then
            exit;

        if PVSCIMSetup.IsEmpty() then
            exit;

        if PVSCIMController."Special Target URL" <> '' then
            TargetURL := PVSCIMController."Special Target URL"
        else
            if PVSCIMController."Target URL" <> '' then
                TargetURL := PVSCIMController."Target URL";

        if TargetURL = '' then
            exit;

        if in_Source = '' then
            in_Source := 'PrintVis';

        if in_SourceMachine = '' then
            in_SourceMachine := Format(ServiceInstanceId());

        if in_SourceMachineIP = '' then
            in_SourceMachineIP := PVSCIMSetup."JMF Channel IP";

        if in_Arg_1_NodeName = '' then
            in_Arg_1_NodeName := 'string';

        if in_Arg_2_NodeName = '' then
            in_Arg_2_NodeName := 'string';

        if in_Arg_3_NodeName = '' then
            in_Arg_3_NodeName := 'string';

        Build_RaiseExternalEvent(in_RuleSetPath, in_Source, in_SourceMachine, in_SourceMachineIP, in_Arg_1_NodeName, in_Arg_1_NodeText, in_Arg_2_NodeName, in_Arg_2_NodeText, in_Arg_3_NodeName, in_Arg_3_NodeText, OUT_Message);
        SubmitToPartner(PVSCIMController, OUT_Message, TargetURL, RETURN_Message);
    end;

    local procedure Build_RaiseExternalEvent(in_RuleSetPath: Text; in_Source: Text; in_SourceMachine: Text; in_SourceMachineIP: Text; in_Arg_1_NodeName: Text; in_Arg_1_NodeText: Text; in_Arg_2_NodeName: Text; in_Arg_2_NodeText: Text; in_Arg_3_NodeName: Text; in_Arg_3_NodeText: Text; var in_Message: BigText)
    var
        PVSXMLDOMMgt: Codeunit "PVS XML DOM Mgt.";
        ArgsNode: XmlNode;
        ArgsNode2: XmlNode;
        ArgsNode3: XmlNode;
        ArgsNode4: XmlNode;
        RootNode: XmlNode;
        XmlDocOut: XmlDocument;
        BackendXml: Text;
        KodakHeaderTxt: Text;
    begin
        KodakHeaderTxt := '<?xml version="1.0" encoding="UTF-8"?><RaiseExternalEvent xmlns="http://creo.com/pws/automation/" />';
        PVSXMLDOMMgt.LoadXMLDocumentFromText(KodakHeaderTxt, XmlDocOut);
        PVSXMLDOMMgt.GetRootNode(XmlDocOut, RootNode);
        PVSXMLDOMMgt.AddElement(RootNode, 'RuleSetPath', in_RuleSetPath, '', ArgsNode);
        PVSXMLDOMMgt.AddElement(RootNode, 'Source', in_Source, '', ArgsNode);
        PVSXMLDOMMgt.AddElement(RootNode, 'SourceMachine', in_SourceMachine, '', ArgsNode);
        PVSXMLDOMMgt.AddElement(RootNode, 'SourceMachineIp', in_SourceMachineIP, '', ArgsNode);
        PVSXMLDOMMgt.AddElement(RootNode, 'Args', '', '', ArgsNode);
        PVSXMLDOMMgt.AddElement(ArgsNode, in_Arg_1_NodeName, in_Arg_1_NodeText, '', ArgsNode2);

        if in_Arg_2_NodeText <> '' then
            PVSXMLDOMMgt.AddElement(ArgsNode, in_Arg_2_NodeName, in_Arg_2_NodeText, '', ArgsNode3);

        if in_Arg_3_NodeText <> '' then
            PVSXMLDOMMgt.AddElement(ArgsNode, in_Arg_3_NodeName, in_Arg_3_NodeText, '', ArgsNode4);

        BackendXml := Format(XmlDocOut);
        in_Message.AddText(BackendXml);
    end;

    local procedure SubmitToPartner(PVSCIMController: Record "PVS CIM Controller"; in_Message: BigText; in_TargetURL: Text; var out_Response: BigText): Boolean
    var
        WCFComm: Codeunit "PVS CIM JMF WCF Communication";
    begin
        if WCFComm.MAIN_Send_Message(PVSCIMController, in_Message, in_TargetURL, out_Response) then
            exit(true);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddExternalImpositionTemplateAttributes', '', false, false)]
    local procedure OnAddExternalImpositionTemplateAttributes(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; ImpositionCodeRec: Record "PVS Imposition Code")
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Kodak" then
            exit;

        if ImpositionCodeRec."External Imposition Name" <> '' then
            JDFmgt.Attribute(in_JDF, 'SSi:Signature', ImpositionCodeRec."External Imposition Name");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddExternalImpositionTemplateDelivery', '', false, false)]
    local procedure OnAddExternalImpositionTemplateDelivery(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller"; ProductPartRec: Record "PVS CIM JDF Product Part"; PrintSignatureRec: Record "PVS Job Signatures"; BindingText: Text; var StartPageNo: Integer; var IsCollecting: Boolean)
    var
        ComponentRec: Record "PVS Component Types";
        JDFmgt: Codeunit "PVS CIM JDF Management2";
        PageNoInSignature: Integer;
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Kodak" then
            exit;

        JDFmgt.Element(in_JDF, 'SSi:ExternalImpositionTemplateDelivery');
        JDFmgt.Attribute(in_JDF, 'SSi:BinderySigNo', Format(PrintSignatureRec."Assembly Order"));
        JDFmgt.Attribute(in_JDF, 'SSi:StartPage', Format(StartPageNo));
        JDFmgt.Attribute(in_JDF, 'SSi:SigStatus', '0');
        JDFmgt.Element_Close(in_JDF);

        if (ProductPartRec."Colors Front" * ProductPartRec."Colors Back" = 0) and
           (ProductPartRec."Colors Front" + ProductPartRec."Colors Back" <> 0) then
            PageNoInSignature := ProductPartRec."Pages in Sheet" * 2
        else
            PageNoInSignature := ProductPartRec."Pages in Sheet";
        if ProductPartRec."Component Type" <> '' then
            if ComponentRec.Get(ProductPartRec."Component Type") then
                if ComponentRec."Product Type" in [ComponentRec."Product Type"::BackCover, ComponentRec."Product Type"::Cover, ComponentRec."Product Type"::FrontCover] then
                    IsCollecting := true
                else
                    IsCollecting := ComponentRec."Component of Cover";
        if not IsCollecting then
            if BindingText = 'SaddleStitch' then
                IsCollecting := true;
        if IsCollecting then
            PageNoInSignature := PageNoInSignature div 2;
        StartPageNo += PageNoInSignature;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JDF Standard", 'OnAddPrivateNameSpace', '', false, false)]
    local procedure OnAddPrivateNameSpace(var in_JDF: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        JDFmgt: Codeunit "PVS CIM JDF Management2";
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Kodak" then
            exit;

        JDFmgt.NameSpace(in_JDF, 'xmlns:SSi', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('SSi'));
        JDFmgt.NameSpace(in_JDF, 'xmlns:sl', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('sl'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM JMF Message Builder", 'OnAddPrivateNameSpaceToJMF', '', false, false)]
    local procedure OnAddPrivateNameSpaceToJMF(var JMFCommand: Codeunit "PVS CIM JDF Document"; ControllerRec: Record "PVS CIM Controller")
    var
        PVSCIMGenericFunctions: Codeunit "PVS CIM Generic Functions";
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Kodak" then
            exit;

        JMFCommand.WritePrefix('SSi', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('SSi'));
        JMFCommand.WritePrefix('sl', PVSCIMGenericFunctions.Get_Private_NameSpace_URL('sl'));
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"PVS CIM Management", 'OnGetDeviceFromEstimate', '', false, false)]
    local procedure OnGetDeviceFromEstimate(var ResponseRec: Record "PVS Workflow Partner Responses"; ControllerRec: Record "PVS CIM Controller")
    begin
        if ControllerRec."Private Namespace" <> ControllerRec."Private Namespace"::"PTE Kodak" then
            exit;

        ResponseRec."Message Status" := ResponseRec."Message Status"::WithControllerDeviceFromEstimate;
    end;
}