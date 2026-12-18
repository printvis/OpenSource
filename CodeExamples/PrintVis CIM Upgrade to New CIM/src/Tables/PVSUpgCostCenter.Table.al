table 80686 "PVS Upg Cost Center"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(6010060; "PVS Running Ratio Qty."; Integer)
        {
        }
        field(6010061; "PVS Running Ratio Seconds"; Integer)
        {
        }
        field(6010070; "PVS Esko Press Brand"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(6010071; "PVS Esko Print Process"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(6010072; "PVS Machine ID"; Text[50])
        {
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
