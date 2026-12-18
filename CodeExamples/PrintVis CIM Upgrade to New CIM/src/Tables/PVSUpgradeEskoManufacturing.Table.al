table 80664 "PVS Upgrade Esko Manufacturing"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Mfg. Sheet No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(2; "Mfg. File Path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(3; "Mfg. File Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(10; Description; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(20; "Imposition Picture"; Blob)
        {
            DataClassification = CustomerContent;
        }
        field(21; "Sheet Width"; Decimal)
        {
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }
        field(22; "Sheet Length"; Decimal)
        {
            DataClassification = CustomerContent;
            DecimalPlaces = 6 : 6;
        }
        field(23; "Artios Board Code"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(24; "Artios Printing Press"; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(25; "Artios Die Press"; Text[80])
        {
            DataClassification = CustomerContent;
        }
        field(26; "Grain Direction"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = Vertical,Horizontal;
        }
        field(40; "Paper Item No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(41; "Plate Item No."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(50; "Plate Width"; Decimal)
        {
            DataClassification = CustomerContent;
        }
        field(51; "Plate Length"; Decimal)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "Mfg. Sheet No.")
        {
            Clustered = true;
        }
        key(Key2; "Mfg. File Name")
        {
        }
    }
}
