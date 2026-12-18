table 80679 "PVS Upg Table Status"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
        }
        field(2; Step; Enum "PVS Upg Run Step")
        {
        }
        field(3; "Table ID"; Integer)
        {
        }
        field(4; "Table Name"; Text[250])
        {
        }
        field(5; Status; Enum "PVS Upg Entry Status")
        {
        }
        field(6; "Row Count"; Integer)
        {
        }
        field(7; Details; Text[2048])
        {
        }
        field(8; "Run Date Time"; DateTime)
        {
        }
        field(9; "Copy From Status"; Enum "PVS Upg Entry Status")
        {
            InitValue = NotRun;
        }
        field(10; "Copy To Status"; Enum "PVS Upg Entry Status")
        {
            InitValue = NotRun;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Sorting; Step, "Table ID", "Entry No.")
        {
        }
        key(TableId; "Table ID", "Entry No.")
        {
        }
    }
}
