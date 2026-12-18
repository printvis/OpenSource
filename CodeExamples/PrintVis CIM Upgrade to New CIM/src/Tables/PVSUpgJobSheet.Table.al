table 80689 "PVS Upg Job Sheet"
{
    DataClassification = CustomerContent;

    fields
    {
        field(7; "Sheet ID"; Integer)
        {
        }
        field(6010500; "PVS Mfg. Sheet No."; Code[20])
        {
        }
    }

    keys
    {
        key(PK; "Sheet ID")
        {
            Clustered = true;
        }
    }
}
