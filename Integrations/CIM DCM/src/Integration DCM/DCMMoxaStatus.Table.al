table 80562 "PTE DCM Moxa Status"
{
    Caption = 'DCM Moxa Status', Locked = true;
    ;
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "PTE DCM Cost Center Code"; Code[20])
        {
            Caption = 'Cost Center Code';
            DataClassification = SystemMetadata;
            TableRelation = "PVS Cost Center".Code;
        }
        field(10; "PTE DCM Now Time"; Integer)
        {
            Caption = 'Now Time', Locked = true;
            DataClassification = SystemMetadata;
        }
        field(11; "PTE DCM Counter"; Integer)
        {
            Caption = 'Counter', Locked = true;
            DataClassification = SystemMetadata;
        }
        field(12; "PTE DCM Running"; Boolean)
        {
            Caption = 'Running', Locked = true;
            DataClassification = SystemMetadata;
        }
        field(13; "PTE DCM Running Speed"; Decimal)
        {
            Caption = 'Running Speed', Locked = true;
            DataClassification = SystemMetadata;
        }
    }
    keys
    {
        key(PK; "PTE DCM Cost Center Code")
        {
            Clustered = true;
        }
    }

}
