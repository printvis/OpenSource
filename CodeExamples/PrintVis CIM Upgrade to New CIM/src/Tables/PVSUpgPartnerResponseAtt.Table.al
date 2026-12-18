table 80677 "PVS Upg Partner Response Att"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; "JMF Response Entry No."; Integer)
        {
        }
        field(3; "DateTime Received"; DateTime)
        {
        }
        field(4; "File BLOB"; Blob)
        {
        }
        field(5; "File Name"; Text[250])
        {
        }
        field(6; ContentID; Text[100])
        {
        }
        field(7; ContentType; Text[50])
        {
        }
        field(8; "File Size"; Decimal)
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
