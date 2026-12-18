table 80668 "PVS Upg Controller URL Map"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Device Code"; Code[20])
        {
        }
        field(2; "Order Type"; Code[20])
        {
        }
        field(3; "Product Group"; Code[20])
        {
        }
        field(4; "Customer Group"; Code[20])
        {
        }
        field(5; "Customer No."; Code[20])
        {
        }
        field(6; "Finished Goods Item Group Code"; Code[20])
        {
        }
        field(7; "Finished Goods Item No."; Code[20])
        {
        }
        field(30; "CIM Controller URL Code"; Code[50])
        {
        }
    }

    keys
    {
        key(PK; "Device Code", "Order Type", "Product Group", "Customer Group", "Customer No.", "Finished Goods Item Group Code", "Finished Goods Item No.")
        {
            Clustered = true;
        }
    }
}
