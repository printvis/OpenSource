Page 80580 "PTE Esko Manufacturing Card"
{
    Caption = 'Esko Manufacturing';
    SourceTable = "PTE Esko Manufacturing";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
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
                // field(NoOfCADSpecs; "No. Of CAD Specs")
                // {
                //     ApplicationArea = All;
                //     Editable = false;
                //     ToolTip = 'Specifies how many CAD specifications are linked to this manufacturing file.';
                // }
                field("PTE Esko MfgFilePath"; Rec."PTE Esko Mfg. File Path")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the pathwhere the manufacturing file will be placed.';
                }
                field("PTE Esko MfgFileName"; Rec."PTE Esko Mfg. File Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the name of the manufacturing file.';
                }
            }
            group(BoardInfo)
            {
                Caption = 'Board Information';
                field("PTE Esko ArtiosBoardCode"; Rec."PTE Esko Artios Board Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the board code which is in used in ArtiosCAD.';
                }
                field("PTE Esko GrainDirection"; Rec."PTE Esko Grain Direction")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the grain direction on the board which this manufacture is using. It can be either Vertical or Horizontal, seen from the input side of the machine.';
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
                field("PTE Esko PaperItemNo"; Rec."PTE Esko Paper Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the item number which the board has in PrintVis.';
                }
            }
            group(Dimensions)
            {
                Caption = 'Dimensions';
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
            }
            group(ArtiosInfo)
            {
                Caption = 'ArtiosCAD Info';
                field("PTE Esko ArtiosPrintingPress"; Rec."PTE Esko Artios Printing Press")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies printing press code as it appears and is understod in ArtiosCAD.';
                }
                field("PTE Esko ArtiosDiePress"; Rec."PTE Esko Artios Die Press")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the die cutter (or die press) as it appears and is understood in ArtiosCAD.';
                }
            }
        }
        area(factboxes)
        {
            part(Control75001; "PTE Esko Manufacturing Preview")
            {
                ApplicationArea = All;
                SubPageLink = "PTE Esko Mfg. Sheet No." = field("PTE Esko Mfg. Sheet No.");
            }
        }
    }
}
