Table 80581 "PTE Esko Setup"
{
    Caption = 'Esko Setup';

    fields
    {
        field(1; "PTE Esko KEY"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'KEY';
        }
        field(2; "PTE Esko AE Connect Server"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Server Name';
        }
        field(3; "PTE Esko AE Connect Port"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Server Port';
        }
        field(4; "PTE Esko Integration Activated"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Integration Activated';
        }
        field(5; "PTE Esko AE Container Share"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Container Share Name';
        }
        field(10; "PTE Esko Sync Endpoint"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Synchronization Endpoint';
        }
        field(11; "PTE Esko Processing Endpoint"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Processing Endpoint';
        }
        field(20; "PTE Esko AE Server User Name"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Server Username';
        }
        field(21; "PTE Esko AE Server Password"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Server Password';
            ExtendedDatatype = Masked;
        }
        field(22; "PTE Esko AE Server Domain"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Server Domain';
        }
        field(25; "PTE Esko Def. Substrate Queue"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Substrate Queue';
        }
        field(30; "PTE Esko CAD Base Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification Base Folder Name';
        }
        field(31; "PTE Esko CAD Output Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification Output Folder Name';
        }
        field(32; "PTE Esko CAD ARD Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification ARD Folder Name';
        }
        field(33; "PTE Esko CAD JPG Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification JPG Folder Name';
        }
        field(34; "PTE Esko CAD PDF Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification PDF Folder Name';
        }
        field(35; "PTE Esko CAD Interm. Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification Intermediate Folder Name';
        }
        field(36; "PTE Esko CAD Notific. Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification Notification Folder Name';
        }
        field(37; "PTE Esko CAD Error Folder"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'CAD Specification Error Folder Name';
        }
        field(38; "PTE Esko Run List Folder Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'RunList Folder Path (UNC)';
        }
        field(40; "PTE Esko Request 3D Previews"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Request 3D Previews';
        }
        field(41; "PTE Esko Request 3D PDF"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Request 3D PDF';
        }
        field(50; "PTE Esko Incoming Imp. Mask"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Imposition File Mask';
        }
        field(51; "PTE Esko Incoming Design Mask"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Structural Design File Mask';
        }
        field(55; "PTE Esko Allow Mfg Without Job"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Allow Manufacturings without Job Info';
            InitValue = true;
        }
        field(60; "PTE Esko Debug Mode Enabled"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Debug Mode Enabled';
        }
        field(61; "PTE Esko Service Debug Path"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Service-tier Debug Path';
        }
        field(70; "PTE Esko No. Series CAD Specs."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series CAD Specification';
            TableRelation = "No. Series".Code;
        }
        field(71; "PTE Esko No. Series Mfg. Sheet"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series Manufacturing';
            TableRelation = "No. Series".Code;
        }
        field(100; "PTE Esko Comm Component Active"; Boolean)
        {
            CalcFormula = lookup("PVS CIM Setup"."WCF Service Running");
            Caption = 'Communication Component Active';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "PTE Esko KEY")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

