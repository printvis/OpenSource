table 80687 "PVS Upg Cost Center Config"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Cost Center Code"; Code[20])
        {
        }
        field(2; Configuration; Code[20])
        {
        }
        field(6010071; "PVS Esko Ink Set"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
    }

    keys
    {
        key(PK; "Cost Center Code", Configuration)
        {
            Clustered = true;
        }
    }
}
