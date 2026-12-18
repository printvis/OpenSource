Page 80581 "PTE Esko Manufacturing List"
{
    AdditionalSearchTerms = 'Esko Manufacturing List';
    ApplicationArea = All;
    Caption = 'PrintVis Esko Manufacturing List';
    CardPageID = "PTE Esko Manufacturing Card";
    PageType = List;
    SourceTable = "PTE Esko Manufacturing";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("PTE Esko MfgSheetNo"; Rec."PTE Esko Mfg. Sheet No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Manufacturing No. which is a common number in PrintVis and Esko ArtiosCAD';
                }
                field("PTE Esko Description"; Rec."PTE Esko Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'The description for this manufacturing file.';
                }
                field("PTE Esko MfgFilePath"; Rec."PTE Esko Mfg. File Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pathwhere the manufacturing file will be placed.';
                    Visible = false;
                }
                field("PTE Esko MfgFileName"; Rec."PTE Esko Mfg. File Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the manufacturing file.';
                }
                field("PTE Esko SheetWidth"; Rec."PTE Esko Sheet Width")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sheet width in millimeters.';
                }
                field("PTE Esko SheetLength"; Rec."PTE Esko Sheet Length")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the sheet length in millimeters.';
                }
                field("PTE Esko ArtiosBoardCode"; Rec."PTE Esko Artios Board Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the board code which is in used in ArtiosCAD.';
                }
#if not CLEAN30
                field("PTE Esko PrintVisBoardNo"; Rec."PTE Esko PrintVis Board No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'This shows the PrintVis board code from the PrintVis item card, which is a match to the ArtiosCAD board number.';
                    ObsoleteReason = 'Not used anymore';
                    ObsoleteState = Pending;
                    ObsoleteTag = '27.0';
                }
#endif
                // field(NoOfCADSpecs; "No. Of CAD Specs")
                // {
                //     ApplicationArea = All;
                //     ToolTip = 'Specifies how many CAD specifications are linked to this manufacturing file.';
                // }
                field("PTE Esko PaperItemNo"; Rec."PTE Esko Paper Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number which the board has in PrintVis.';
                }
                field("PTE Esko PlateItemNo"; Rec."PTE Esko Plate Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies, from a filtered list of items, which plate item number is used in the manufacturing file and in the PrintVis estimation.';
                }
                field("PTE Esko PlateWidth"; Rec."PTE Esko Plate Width")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the width of the chosen plate.';
                }
                field("PTE Esko PlateLength"; Rec."PTE Esko Plate Length")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the length of the chosen plate.';
                }
                field("PTE Esko ArtiosDiePress"; Rec."PTE Esko Artios Die Press")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the die cutter (or die press) as it appears and is understood in ArtiosCAD.';
                }
                field("PTE Esko ArtiosPrintingPress"; Rec."PTE Esko Artios Printing Press")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies printing press code as it appears and is understod in ArtiosCAD.';
                }
            }
        }
        area(factboxes)
        {
            part(Control6010064; "PTE Esko Manufacturing Preview")
            {
                ApplicationArea = All;
                SubPageLink = "PTE Esko Mfg. Sheet No." = field("PTE Esko Mfg. Sheet No.");
            }
        }
    }
}
