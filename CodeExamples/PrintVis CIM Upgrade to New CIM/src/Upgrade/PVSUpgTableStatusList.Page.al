page 80682 "PVS Upg Table Status List"
{
    PageType = ListPart;
    ApplicationArea = All;
    Caption = 'PrintVis CIM Upgrade Status';
    SourceTable = "PVS Upg Table Status";
    SourceTableView = sorting("Entry No.") order(descending);
    Editable = false;
    InsertAllowed = false;

    layout
    {
        area(Content)
        {
            repeater(Entries)
            {
                field("Run Date Time"; Rec."Run Date Time")
                {
                    Caption = 'Last Run Date Time';
                    ToolTip = 'Specifies when the table was processed.';
                }
                field("Table ID"; Rec."Table ID")
                {
                    ToolTip = 'Specifies the ID of the staging table in the upgrade app.';
                }
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Specifies the name of the staging table in the upgrade app.';
                }
                field("Copy From Status"; Rec."Copy From Status")
                {
                    StyleExpr = CopyFromStatusStyle;
                    ToolTip = 'Specifies the result of copying the table from PrintVis CIM.';
                }
                field("Copy To Status"; Rec."Copy To Status")
                {
                    StyleExpr = CopyToStatusStyle;
                    ToolTip = 'Specifies the result of moving the table to PrintVis CIM and the integration apps.';
                }
                field("Row Count"; Rec."Row Count")
                {
                    Caption = 'Row Count';
                    ToolTip = 'Specifies the number of rows copied or moved in the last run.';
                }
                field(Details; Rec.Details)
                {
                    Caption = 'Details';
                    ToolTip = 'Specifies the skipped fields, skipped tables, or the error from the last run.';
                }
            }
        }
    }

    var
        CopyFromStatusStyle: Text;
        CopyToStatusStyle: Text;

    trigger OnAfterGetRecord()
    begin
        CopyFromStatusStyle := GetStatusStyle(Rec."Copy From Status");
        CopyToStatusStyle := GetStatusStyle(Rec."Copy To Status");
    end;

    local procedure GetStatusStyle(EntryStatus: Enum "PVS Upg Entry Status"): Text
    begin
        if EntryStatus = Enum::"PVS Upg Entry Status"::Success then
            exit('Favorable');

        if EntryStatus <> Enum::"PVS Upg Entry Status"::NotRun then
            exit('Unfavorable');

        exit('None');
    end;
}
