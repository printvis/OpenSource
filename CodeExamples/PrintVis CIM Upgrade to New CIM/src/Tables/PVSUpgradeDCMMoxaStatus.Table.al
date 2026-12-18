table 80662 "PVS Upgrade DCM Moxa Status"
{
    DataClassification = SystemMetadata;

    fields
    {
        field(1; "Cost Center Code"; Code[20])
        {
            DataClassification = SystemMetadata;
        }
        field(10; "Now Time"; Integer)
        {
            DataClassification = SystemMetadata;
        }
        field(11; Counter; Integer)
        {
            DataClassification = SystemMetadata;
        }
        field(12; Running; Boolean)
        {
            DataClassification = SystemMetadata;
        }
        field(13; "Running Speed"; Decimal)
        {
            DataClassification = SystemMetadata;
        }
    }

    keys
    {
        key(PK; "Cost Center Code")
        {
            Clustered = true;
        }
    }
}
