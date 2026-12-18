table 80676 "PVS Upg Partner Queue Entry"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; SenderID; Text[100])
        {
        }
        field(3; "PVS Device Code"; Code[20])
        {
        }
        field(4; "PVS Controller Code"; Code[20])
        {
        }
        field(5; DeviceID; Code[50])
        {
        }
        field(6; "Event TimeStamp"; DateTime)
        {
        }
        field(7; JobID; Text[50])
        {
        }
        field(8; JobPartID; Text[50])
        {
        }
        field(9; "Event System"; Option)
        {
            OptionMembers = "JDF/JMF","JDF Intent",CP2000,DCM;
        }
        field(20; "Queue Status"; Text[100])
        {
        }
        field(21; "Queue Entry Status"; Text[100])
        {
        }
        field(22; "Queue Entry Submission Time"; DateTime)
        {
        }
        field(23; "Queue EntryID"; Code[100])
        {
        }
        field(24; "Queue Entry Priority"; Integer)
        {
        }
        field(30; "Acknowledge Type"; Text[30])
        {
        }
        field(60; RefID; Text[100])
        {
        }
        field(99; "File BLOB"; Blob)
        {
        }
        field(100; "DateTime Received"; DateTime)
        {
        }
        field(102; "Response Type"; Option)
        {
            OptionMembers = " ",Acknowledge,Response;
        }
        field(103; "Response Sub Type"; Option)
        {
            OptionMembers = " ",SubmitQueueEntry;
        }
        field(200; Status; Option)
        {
            OptionMembers = New,Processed,Error;
        }
        field(203; "Error Text"; Text[250])
        {
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
