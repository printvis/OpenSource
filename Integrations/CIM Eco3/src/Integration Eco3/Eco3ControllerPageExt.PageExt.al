pageextension 80570 "PTE Eco3 Controller PageExt" extends "PVS CIM Controller"
{
    layout
    {
        addlast(General)
        {
            group("PTE Eco3 Integration")
            {
                Caption = 'Eco3 Integration';
                Visible = Rec."Private Namespace" = Rec."private namespace"::"PTE Eco3";
                field("PTE Eco3 UseEco3TicketTemplate"; Rec."PTE Eco3 Use Ticket Template")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field can point to a custom jobticket used for this controller if nothing is filled in, the standard jobticket will be used.This value is used within the comment url JDF node which is supported from some vendor systems.When clicking on a link the system will create a new jobticket on the fly and publish it through a temp web page.';
                }
                field("PTE Eco3 UseJobDescriptiveName"; Rec."PTE Eco3 Use Job Descr. Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'This field can point to a custom jobticket used for this controller if nothing is filled in, the standard jobticket will be used.This value is used within the comment url JDF node which is supported from some vendor systems.When clicking on a link the system will create a new jobticket on the fly and publish it through a temp web page.';
                }
            }
        }
    }
}
// Agfa XML/JMF identifiers remain for Eco3 wire compatibility.