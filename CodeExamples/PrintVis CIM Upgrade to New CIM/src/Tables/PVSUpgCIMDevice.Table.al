table 80685 "PVS Upg CIM Device"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(12; "JMF Level"; Option)
        {
            OptionMembers = "Level 0","Level 1","Level 2","Level 3","Level 4";
        }
        field(16; "Report Total No. of Plates"; Boolean)
        {
        }
        field(41; "Device Sequence"; Integer)
        {
        }
        field(42; "Max Speed"; Integer)
        {
        }
        field(50; "External Reference Code"; Code[20])
        {
        }
        field(60; "PrePress Job Creation"; Boolean)
        {
        }
        field(95; "Bitmap Code Big"; Code[50])
        {
        }
        field(96; "Bitmap Code Small"; Code[50])
        {
        }
        field(98; Picture; Blob)
        {
        }
        field(100; UPC; Text[100])
        {
        }
        field(101; DeviceFamily; Text[100])
        {
        }
        field(102; FriendlyName; Text[100])
        {
        }
        field(103; Manufacturer; Text[100])
        {
        }
        field(104; ModelDescription; Text[100])
        {
        }
        field(105; ModelName; Text[100])
        {
        }
        field(106; ModelNumber; Text[100])
        {
        }
        field(107; ICSVersions; Text[250])
        {
        }
        field(108; JDFErrorURL; Text[100])
        {
        }
        field(109; JDFInputURL; Text[100])
        {
        }
        field(110; JDFOutputURL; Text[100])
        {
        }
        field(111; JDFVersions; Text[100])
        {
        }
        field(112; JMFSenderID; Text[100])
        {
        }
        field(113; JMFURL; Text[100])
        {
        }
        field(114; "Serial No."; Text[100])
        {
        }
        field(115; PresentationURL; Text[100])
        {
        }
        field(116; SecureJMFURL; Text[100])
        {
        }
        field(117; Directory; Text[100])
        {
        }
        field(118; Type; Text[100])
        {
        }
        field(120; "Counter Channel"; Integer)
        {
        }
        field(121; "Switches From Channel"; Integer)
        {
        }
        field(122; "Switches To Channel"; Integer)
        {
        }
        field(123; "Switches No. Of Channels"; Integer)
        {
        }
        field(124; "Switches Channels"; Code[40])
        {
        }
        field(130; "Enable Switches"; Boolean)
        {
        }
        field(140; "AutoCount ID"; Text[20])
        {
        }
        field(141; "AutoCount Plant ID"; Text[20])
        {
        }
        field(142; "Use AutoCount As Machine Cntr"; Boolean)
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
