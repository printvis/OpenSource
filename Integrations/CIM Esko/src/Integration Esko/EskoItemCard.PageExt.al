pageextension 80586 "PTE Esko Item Card" extends "Item Card"
{
    actions
    {
        addlast(Navigation)
        {
            group("PTE Esko")
            {
                Caption = 'Esko';
                Image = AssemblyBOM;
                ToolTip = 'Esko';
                Visible = PUSH_Esko_JDF_Visible;
                group("PTE Esko Label")
                {
                    Caption = 'Esko Label';
                    Image = AssemblyBOM;
                    ToolTip = 'Open to review Esko Label workflows for the job.';
                    action("PTE Esko TriggerJDF")
                    {
                        ApplicationArea = All;
                        Caption = 'Trigger JDF';
                        Image = SendElectronicDocument;
                        ToolTip = 'Trigger JDF';
                        Visible = false;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSItemManagement: Codeunit "PVS Item Management";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSItemManagement.Item_Case_Change_Status_To_JDFOrder(Rec);
                        end;
                    }
                    action("PTE Esko ProductPDFUpload")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - Product PDF Upload';
                        Image = Task;
                        ToolTip = 'AE Task - Product PDF Upload';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductPDFUpload(Rec);
                        end;
                    }
                    action("PTE Esko 1UpWorkflowLabel")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - 1 Up Workflow - Label';
                        Image = Task;
                        ToolTip = 'AE Task - 1 Up Workflow Label';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_1UpWorkflow(Rec);
                        end;
                    }
                    action("PTE Esko ProductStatus")
                    {
                        ApplicationArea = All;
                        Visible = PUSH_Esko_JDF_Visible;
                        Caption = 'AE Task - Product Status';
                        Image = Task;
                        ToolTip = 'AE Task - Product Status';

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductStatus(Rec);
                        end;
                    }
                }
                group("PTE Esko Folding Carton")
                {
                    Caption = 'Esko Folding Carton';
                    Image = AssemblyBOM;
                    ToolTip = 'Open to review Esko Folding Carton workflows for the job.';
                    action("PTE Esko ProductCADUpload")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - Product CAD Upload';
                        Image = Task;
                        ToolTip = 'Product CAD Upload';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductCADUpload(Rec);
                        end;
                    }
                    action("PTE Esko ProductPDFFrontUpload")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - Product Front PDF Upload';
                        Image = Task;
                        ToolTip = 'Product Front PDF Upload';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductPDFFrontUpload(Rec);
                        end;
                    }
                    action("PTE Esko ProductPDFBackUpload")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - Product Back PDF Upload';
                        Image = Task;
                        ToolTip = 'Product Back PDF Upload';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductPDFBackUpload(Rec);
                        end;
                    }
                    action("PTE Esko 1UpWorkflowFrontFC")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - 1 Up Workflow - Folding Carton';
                        Image = Task;
                        ToolTip = 'One-Up Workflow - Folding Carton';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_1UpWorkflow_Front_FC(Rec);
                        end;
                    }
                    action("PTE Esko 1UpWorkflowBackFC")
                    {
                        ApplicationArea = All;
                        Caption = 'AE Task - 1 Up Workflow - Folding Carton';
                        Image = Task;
                        ToolTip = 'One-Up Workflow - Folding Carton';
                        Visible = PUSH_Esko_JDF_Visible;

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_1UpWorkflow_Back_FC(Rec);
                        end;
                    }
                    action("PTE Esko ProductStatusFront")
                    {
                        ApplicationArea = All;
                        Visible = PUSH_Esko_JDF_Visible;
                        Caption = 'AE Task - Product Status Front';
                        Image = Task;
                        ToolTip = 'Product Status Front';

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductStatusFront(Rec);
                        end;
                    }
                    action("PTE Esko ProductStatusBack")
                    {
                        ApplicationArea = All;
                        Visible = PUSH_Esko_JDF_Visible;
                        Caption = 'AE Task - Product Status Back';
                        Image = Task;
                        ToolTip = 'Product Status Back';

                        trigger OnAction()
                        var
                            PVSSingleInstance: Codeunit "PVS SingleInstance";
                            PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                        begin
                            if not PVSSingleInstance.Is_PrintVis_Active() then
                                exit;

                            PVSJDFVendorManagement.Esko_ItemCreate_EskoTask_ProductStatusBack(Rec);
                        end;
                    }
                }
            }
        }
    }

    var
        PUSH_Esko_JDF_Visible: Boolean;

    trigger OnAfterGetRecord()
    begin
        PUSH_Esko_JDF_Visible := "PTEEskoIsJDFIntegrationActive"();
    end;

    local procedure "PTEEskoIsJDFIntegrationActive"(): Boolean
    var
        PVSCIMSetup: Record "PVS CIM Setup";
    begin
        if PVSCIMSetup.FindFirst() then
            exit(PVSCIMSetup."PTEEskoIsJDFIntegrationActive"());
    end;
}