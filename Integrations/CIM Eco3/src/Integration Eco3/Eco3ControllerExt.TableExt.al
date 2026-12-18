tableextension 80570 "PTE Eco3 Controller Ext" extends "PVS CIM Controller"
{
    fields
    {
        field(80570; "PTE Eco3 Use Ticket Template"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Eco3 Ticket Template';
        }
        field(80571; "PTE Eco3 Use Job Descr. Name"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Eco3 JobDescriptiveName';
        }
    }
}
