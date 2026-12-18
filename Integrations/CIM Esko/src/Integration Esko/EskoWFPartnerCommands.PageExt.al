pageextension 80588 "PTE Esko WF Partner Commands" extends "PVS CIM WF Partner Commands"
{
    layout
    {
        addafter(Command)
        {
            field(EskoBackStageTicketName; Rec."PTE Esko BackStage Ticket Name")
            {
                ApplicationArea = All;
                ToolTip = 'If the Workflow Partner Command was in touch with an Esko Automation system, this field will store the returned Ticket name from Automation Engine.';
                Visible = false;
            }
        }
    }
}
