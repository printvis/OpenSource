table 80661 "PVS Upgrade DCM Moxa Entry"
{
    DataClassification = SystemMetadata;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            AutoIncrement = true;
            DataClassification = SystemMetadata;
        }
        field(2; "Data String"; Text[250])
        {
            DataClassification = SystemMetadata;
        }
        field(3; "CIM Controller Code"; Code[20])
        {
            DataClassification = SystemMetadata;
        }
        field(4; "Time Milliseconds"; Integer)
        {
            DataClassification = SystemMetadata;
        }
        field(5; "DateTime (Added)"; DateTime)
        {
            DataClassification = SystemMetadata;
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
