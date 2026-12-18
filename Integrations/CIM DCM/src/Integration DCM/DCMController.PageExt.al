pageextension 80560 "PTE DCM Controller" extends "PVS CIM Controller"
{
    actions
    {
        addfirst(navigation)
        {
            group(DCM)
            {
                Caption = 'DCM';
                ToolTip = 'DCM';
                Visible = DCMEnabled;

                action(TestConnection)
                {
                    ApplicationArea = All;
                    Caption = 'Test Connection';
                    Enabled = DCMEnabled and (not DCMCloud);
                    Image = TestDatabase;
                    ToolTip = 'Test Connection';
                    Visible = DCMEnabled and (not DCMCloud);

                    trigger OnAction()
                    var
                        ResponseStr: Text;
                        TimeEnd: Integer;
                        TimeStart: Integer;
                    begin
                        Rec.TestField("CIM System", Rec."CIM System"::"Digital Input");
                        TimeStart := Time() - 000000T;
                        DCMMgt.GetTestReadingFromDCMControlle(Rec, ResponseStr);
                        TimeEnd := Time() - 000000T;
                        Message(MsgTextDCM, ResponseStr, Format(TimeEnd - TimeStart));
                    end;
                }
                action(Version)
                {
                    ApplicationArea = All;
                    Caption = 'Version';
                    Enabled = DCMEnabled and (not DCMCloud);
                    Image = Versions;
                    ToolTip = 'Version';
                    Visible = DCMEnabled;

                    trigger OnAction()
                    var
                        ResponseStr: Text;
                        TimeEnd: Integer;
                        TimeStart: Integer;
                    begin
                        Rec.TestField("CIM System", Rec."CIM System"::"Digital Input");
                        TimeStart := Time() - 000000T;
                        ResponseStr := DCMMgt.GetVersion();
                        TimeEnd := Time() - 000000T;
                        Message(MsgTextDCM, ResponseStr, Format(TimeEnd - TimeStart));
                    end;
                }
                action(MoxaEntries)
                {
                    ApplicationArea = All;
                    Caption = 'Moxa Entries';
                    Enabled = DCMCloud;
                    Image = Entries;
                    ToolTip = 'Moxa Entries';
                    Visible = DCMCloud;

                    trigger OnAction()
                    begin
                        Page.Run(Page::"PTE DCM Moxa Entries List");
                    end;
                }
            }
        }
        addlast(Category_Category5)
        {
            actionref(TestConnection_Promoted; TestConnection) { }
            actionref(Version_Promoted; Version) { }
            actionref(MoxaEntries_Promoted; MoxaEntries) { }
        }
    }

    trigger OnAfterGetRecord()
    begin
        UpdateDCMState();
    end;

    trigger OnOpenPage()
    begin
        UpdateDCMState();
    end;

    trigger OnModifyRecord(): Boolean
    begin
        UpdateDCMState();
    end;

    var
        DCMMgt: Codeunit "PTE DCM Management";
        DCMEnabled: Boolean;
        DCMCloud: Boolean;
        MsgTextDCM: Label 'Result from DCM:\%1\Time elapsed: %2 ms';

    local procedure UpdateDCMState()
    var
        CIMSetup: Record "PVS CIM Setup";
    begin
        DCMCloud := not CIMSetup."Disable Scheduler in External";
        DCMEnabled := Rec."CIM System" = Rec."CIM System"::"Digital Input";
    end;
}
