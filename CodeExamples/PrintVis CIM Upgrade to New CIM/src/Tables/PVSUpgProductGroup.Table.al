table 80688 "PVS Upg Product Group"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(6010910; "PVS Esko ProductType"; Option)
        {
            OptionMembers = " ",Label,FoldingCarton;
        }
    }

    keys
    {
        key(PK; "Code")
        {
            Clustered = true;
        }
    }
}
