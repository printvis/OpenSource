pageextension 80583 "PTE Esko Case Card" extends "PVS Case Card"
{
    actions
    {
        addlast(Processing)
        {
            group("PTE Esko Label")
            {
                Caption = 'Esko Label';
                Image = AssemblyBOM;
                ToolTip = 'Open to review Esko Label workflows for the job.';
                action("PTE Esko ProductPDFUpload")
                {
                    ApplicationArea = All;
                    Caption = 'AE Task - Product PDF Upload';
                    Image = Task;
                    ToolTip = 'AE Task - Product PDF Upload';
                    Visible = PUSH_Esko_JDF_Visible;

                    trigger OnAction()
                    var
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductPDFUpload(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_1UpWorkflow(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductStatus(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductCADUpload(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductPDFFrontUpload(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductPDFBackUpload(Rec);
                    end;
                }
                action("PTE Esko 1UpWorkflowFrontFC")
                {
                    ApplicationArea = All;
                    Caption = 'AE Task - 1 Up Workflow Front - Folding Carton';
                    Image = Task;
                    ToolTip = 'One-Up Workflow - Front - Folding Carton';
                    Visible = PUSH_Esko_JDF_Visible;

                    trigger OnAction()
                    var
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_1UpWorkflow_Front_FC(Rec);
                    end;
                }
                action("PTE Esko 1UpWorkflowBackFC")
                {
                    ApplicationArea = All;
                    Caption = 'AE Task - 1 Up Workflow Back - Folding Carton';
                    Image = Task;
                    ToolTip = 'One-Up Workflow - Back - Folding Carton';
                    Visible = PUSH_Esko_JDF_Visible;

                    trigger OnAction()
                    var
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_1UpWorkflow_Back_FC(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductStatusFront(Rec);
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
                        PVSJDFVendorManagement: Codeunit "PTE Esko JDF Vendor Mgt";
                    begin
                        PVSJDFVendorManagement.Esko_CaseCreate_EskoTask_ProductStatusBack(Rec);
                    end;
                }
            }
        }
    }

    var
        PUSH_Esko_JDF_Visible: Boolean;

    trigger OnOpenPage()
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