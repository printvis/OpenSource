table 80674 "PVS Upg Partner Commands"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "Entry Type"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(3; "Device Code"; Code[20])
        {
        }
        field(6; "Item No."; Code[20])
        {
        }
        field(7; ID; Integer)
        {
        }
        field(8; Job; Integer)
        {
        }
        field(9; Version; Integer)
        {
        }
        field(10; "Sheet ID"; Integer)
        {
        }
        field(11; Command; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(12; Status; Option)
        {
            OptionMembers = New,Processed,Error;
        }
        field(13; "Error Message"; Text[250])
        {
        }
        field(14; Submitted; Boolean)
        {
        }
        field(15; "Submission Pending"; Boolean)
        {
        }
        field(16; "File Name"; Text[250])
        {
        }
        field(17; "File BLOB"; Blob)
        {
        }
        field(20; Information; Text[1024])
        {
        }
        field(21; Text1; Text[1024])
        {
        }
        field(50; "Creation Date"; Date)
        {
        }
        field(51; "Creation Time"; Time)
        {
        }
        field(52; "Created By User"; Code[50])
        {
        }
        field(61; "Processing Time"; DateTime)
        {
        }
        field(62; "Transmission Time"; DateTime)
        {
        }
        field(63; "Send To Target URL"; Text[250])
        {
        }
        field(64; "Submission Attempts"; Integer)
        {
        }
        field(65; "Submission Command ID"; Text[50])
        {
        }
        field(102; "Job ID"; Text[30])
        {
        }
        field(103; "Job Part ID"; Text[30])
        {
        }
        field(104; "Last Entry No."; Integer)
        {
        }
        field(111; "Controller Code"; Code[20])
        {
        }
        field(200; "CIM Controller URL Code"; Code[50])
        {
        }
        field(300; "Esko BackStage Ticket Name"; Text[250])
        {
        }
        field(301; "PVS Esko BackStage Task Type"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(500; "External Status"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(501; "File To External System"; Blob)
        {
        }
        field(502; "File From External System"; Blob)
        {
        }
        field(503; "Last Update From Connector"; DateTime)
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
