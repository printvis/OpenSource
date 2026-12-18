Page 80583 "PTE Esko Setup"
{
    ApplicationArea = All;
    Caption = 'PrintVis Esko Setup';
    SourceTable = "PTE Esko Setup";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group("Automation Engine Connect")
            {
                Caption = 'Automation Engine Connect';
                field("PTE Esko AEConnectServer"; Rec."PTE Esko AE Connect Server")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko AEConnectPort"; Rec."PTE Esko AE Connect Port")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko SyncEndpoint"; Rec."PTE Esko Sync Endpoint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko ProcessingEndpoint"; Rec."PTE Esko Processing Endpoint")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko AEServerUserName"; Rec."PTE Esko AE Server User Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko AEServerPassword"; Rec."PTE Esko AE Server Password")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko AEServerDomain"; Rec."PTE Esko AE Server Domain")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
            }
            group(Settings)
            {
                Caption = 'Settings';
                field("PTE Esko DefaultSubstrateQueue"; Rec."PTE Esko Def. Substrate Queue")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko Request3DPreviews"; Rec."PTE Esko Request 3D Previews")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko Request3DPDF"; Rec."PTE Esko Request 3D PDF")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
            }
            group(Folders)
            {
                Caption = 'Folders';
                field("PTE Esko AEContainerShareName"; Rec."PTE Esko AE Container Share")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADSpecBaseFolderName"; Rec."PTE Esko CAD Base Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADOutputFolder"; Rec."PTE Esko CAD Output Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADSpecARDFolderName"; Rec."PTE Esko CAD ARD Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADSpecJPGFolderName"; Rec."PTE Esko CAD JPG Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADSpecPDFFolderName"; Rec."PTE Esko CAD PDF Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADIntermFolder"; Rec."PTE Esko CAD Interm. Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADNotificFolder"; Rec."PTE Esko CAD Notific. Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CADErrorFolder"; Rec."PTE Esko CAD Error Folder")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko RunListFolderPath"; Rec."PTE Esko Run List Folder Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
            }
            group(NoSeries)
            {
                Caption = 'No. Series';
                field("PTE Esko NoSeriesCADSpecs"; Rec."PTE Esko No. Series CAD Specs.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. Series CAD Specification field';
                }
                field("PTE Esko NoSeriesMfgSheet"; Rec."PTE Esko No. Series Mfg. Sheet")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No. Series Manufacturing field';
                }
            }
            group(IncomingFiles)
            {
                Caption = 'Incoming File Name Conventions';
                field("PTE Esko IncomingImpMask"; Rec."PTE Esko Incoming Imp. Mask")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko IncomingDesignMask"; Rec."PTE Esko Incoming Design Mask")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko AllowMfgWithoutJob"; Rec."PTE Esko Allow Mfg Without Job")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
            }
            group(Integration)
            {
                Caption = 'Integration';
                field("PTE Esko IntegrationActivated"; Rec."PTE Esko Integration Activated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko CommComponentActive"; Rec."PTE Esko Comm Component Active")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Communication Component Active field';
                }
            }
            group("Debug Settings")
            {
                Caption = 'Debug Settings';
                field("PTE Esko DebugModeEnabled"; Rec."PTE Esko Debug Mode Enabled")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
                field("PTE Esko ServiceTierDebugPath"; Rec."PTE Esko Service Debug Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Text Code Bottom relates to the "Code" field in table "Text Code".The Text Code Bottom can be selected from the Text Code table.';
                }
            }
        }
    }
}
