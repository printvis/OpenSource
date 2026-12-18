table 80675 "PVS Upg Partner MIME Buffer"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; Type; Option)
        {
            OptionMembers = Header,Body;
        }
        field(2; "Part Acid"; Text[50])
        {
        }
        field(3; "Part No."; Integer)
        {
        }
        field(4; "Closing Part"; Boolean)
        {
        }
        field(5; "Response Entry No."; Integer)
        {
        }
        field(6; "Part Body"; Blob)
        {
        }
        field(7; "Base64 Encoded"; Boolean)
        {
        }
        field(8; "Body Size"; Integer)
        {
        }
        field(9; "Content Type"; Text[50])
        {
        }
        field(10; "File Name"; Text[100])
        {
        }
    }

    keys
    {
        key(PK; Type, "Part Acid", "Part No.", "Response Entry No.")
        {
            Clustered = true;
        }
    }
}
