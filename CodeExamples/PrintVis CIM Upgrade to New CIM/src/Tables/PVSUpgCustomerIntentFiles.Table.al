table 80671 "PVS Upg Customer Intent Files"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(10; Status; Option)
        {
            OptionMembers = New,Processed,Error;
        }
        field(11; "Error Message"; Text[250])
        {
        }
        field(12; "Processing Time"; DateTime)
        {
        }
        field(19; "File Size"; Integer)
        {
        }
        field(20; ID; Integer)
        {
        }
        field(21; "File BLOB"; Blob)
        {
        }
        field(22; "File Name"; Text[250])
        {
        }
        field(23; "File Date"; Date)
        {
        }
        field(24; "File Time"; Time)
        {
        }
        field(25; "Creation Date"; Date)
        {
        }
        field(26; "Creation Time"; Time)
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
