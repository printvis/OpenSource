table 80663 "PVS Upgrade Esko Setup"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "KEY"; Code[10])
        {
            DataClassification = CustomerContent;
        }
        field(2; "AE Connect Server"; Text[100])
        {
            DataClassification = CustomerContent;
        }
        field(3; "AE Connect Port"; Integer)
        {
            DataClassification = CustomerContent;
        }
        field(4; "Integration Activated"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(5; "AE Container Share Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(10; "Sync Endpoint"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(11; "Processing Endpoint"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(20; "AE Server User Name"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(21; "AE Server Password"; Text[50])
        {
            DataClassification = CustomerContent;
            ExtendedDatatype = Masked;
        }
        field(22; "AE Server Domain"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(25; "Default Substrate Queue"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(30; "CAD Spec. Base Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(31; "CAD Spec. Output Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(32; "CAD Spec. ARD Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(33; "CAD Spec. JPG Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(34; "CAD Spec. PDF Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(35; "CAD Spec. Interm. Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(36; "CAD Spec. Notific. Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(37; "CAD Spec. Error Folder Name"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(38; "Run List Folder Path"; Text[250])
        {
            DataClassification = CustomerContent;
        }
        field(40; "Request 3D Previews"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(41; "Request 3D PDF"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(50; "Incoming Imposition File Mask"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(51; "Incoming Strct. Dsg. File Mask"; Text[50])
        {
            DataClassification = CustomerContent;
        }
        field(55; "Allow Mfg Sheets without Job"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(60; "Debug Mode Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
        }
        field(61; "Service Tier Debug Path"; Text[30])
        {
            DataClassification = CustomerContent;
        }
        field(70; "No. Series CAD Specs."; Code[20])
        {
            DataClassification = CustomerContent;
        }
        field(71; "No. Series Mfg. Sheet"; Code[20])
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(Key1; "KEY")
        {
            Clustered = true;
        }
    }
}
