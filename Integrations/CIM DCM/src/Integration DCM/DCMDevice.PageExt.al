pageextension 80561 "PTE DCM Device" extends "PVS CIM Device"
{
    actions
    {
        addfirst(navigation)
        {
            group(DCM)
            {
                Caption = 'DCM';
                ToolTip = 'DCM';
                action(DeviceInputMask)
                {
                    ApplicationArea = All;
                    Caption = 'Device Input Mask';
                    Image = MapSetup;
                    RunObject = Page "PTE DCM Device Input Mask";
                    RunPageLink = "PTE DCM Device Code" = field(Code);
                    ToolTip = 'Device Input Mask';
                }
                action(TestDeviceSetup)
                {
                    ApplicationArea = All;
                    Caption = 'Test Device Setup';
                    Image = Setup;
                    Enabled = DCMEnabledBoolean and (not DCMCloud);
                    ToolTip = 'Test Device Setup';

                    trigger OnAction()
                    begin
                        DCMMgt.CheckSetup_OneDCMDevice(Rec);
                        Message(SetupOkLbl);
                    end;
                }
                action(TestConnection)
                {
                    ApplicationArea = All;
                    Caption = 'Test Connection';
                    Image = TestDatabase;
                    Enabled = DCMEnabledBoolean and (not DCMCloud);
                    ToolTip = 'Test Connection';

                    trigger OnAction()
                    var
                        ResponseStr: Text;
                    begin
                        DCMMgt.GetTestReadingFromDCMDevice(Rec, ResponseStr);
                        Message(ResultLbl, ResponseStr);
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
        addfirst(Category_Category4)
        {
            actionref(DeviceInputMask_Promoted; DeviceInputMask) { }
            actionref(TestDeviceSetup_Promoted; TestDeviceSetup) { }
            actionref(TestConnection_Promoted; TestConnection) { }
            actionref(MoxaEntries_Promoted; MoxaEntries) { }
        }
    }

    trigger OnAfterGetRecord()
    var
        CIMSetup: Record "PVS CIM Setup";
    begin
        DCMCloud := not CIMSetup."Disable Scheduler in External";
    end;

    var
        DCMMgt: Codeunit "PTE DCM Management";
        DCMCloud: Boolean;
        DCMEnabledBoolean: Boolean;
        ResultLbl: Label 'Result from DCM:\%1';
        SetupOkLbl: Label 'OK';
}
