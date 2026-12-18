table 80660 "PVS Upgrade DCM Input Mask"
{
    DataClassification = CustomerContent;

    fields
    {
        field(10; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(20; "Device Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(30; "Cost Centre Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(40; "Input Mask"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(50; "Work Code"; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(60; "Input Mask (User)"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(70; "Include Counter"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(80; "Device Status"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = Idle,Running;
        }
        field(90; Priority; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(1000; "Created By"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(1001; "Created Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(1002; "Created Time"; Time)
        {
            DataClassification = CustomerContent;
        }
        field(1005; "Modified By"; Code[50])
        {
            DataClassification = CustomerContent;
        }
        field(1006; "Modified Date"; Date)
        {
            DataClassification = CustomerContent;
        }
        field(1007; "Modified Time"; Time)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Device Code")
        {
        }
        key(Key3; "Cost Centre Code")
        {
        }
    }
}
