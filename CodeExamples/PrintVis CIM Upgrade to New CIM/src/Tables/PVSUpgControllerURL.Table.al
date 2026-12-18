table 80667 "PVS Upg Controller URL"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Controller Code"; Code[20])
        {
        }
        field(2; "Code"; Code[50])
        {
        }
        field(3; Name; Text[50])
        {
        }
        field(113; ControllerURL; Text[200])
        {
        }
        field(114; ControllerShortURL; Text[200])
        {
        }
    }

    keys
    {
        key(PK; "Controller Code", "Code")
        {
            Clustered = true;
        }
    }
}
