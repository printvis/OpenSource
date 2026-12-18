table 80561 "PTE DCM Moxa Entry"
{
    Caption = 'DCM Moxa Entry', Locked = true;
    DataClassification = SystemMetadata;

    //Publish through a webservive to retriece entries
    //Logic should be in the sending system
    //Reading inside PrintVis should be without writing


    fields
    {
        field(1; "PTE DCM Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
            DataClassification = SystemMetadata;
        }
        field(2; "PTE DCM Data String"; Text[250])
        {
            Caption = 'Data String', Locked = true;
            DataClassification = SystemMetadata;
        }
        field(3; "PTE DCM CIM Controller Code"; code[20])
        {
            Caption = 'CIM Controll Code';
            TableRelation = "PVS CIM Controller".Code;
            DataClassification = SystemMetadata;
        }
        field(4; "PTE DCM Time Milliseconds"; Integer)
        {
            Caption = 'Time Milliseconds', Locked = true;
            DataClassification = SystemMetadata;
        }
        field(5; "PTE DCM DateTime (Added)"; DateTime)
        {
            Caption = 'DateTime', Locked = true;
            DataClassification = SystemMetadata;
        }
    }
    keys
    {
        key(PK; "PTE DCM Entry No.")
        {
            Clustered = true;
        }
    }

}
