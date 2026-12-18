table 80670 "PVS Upg CIM Setup"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "KEY"; Code[10])
        {
        }
        field(3; "Test Mode"; Boolean)
        {
        }
        field(4; "Hotfolder Customer Intents"; Text[250])
        {
        }
        field(12; "JMF Channel IP"; Text[100])
        {
        }
        field(13; "JMF Channel Port"; Integer)
        {
        }
        field(14; "JMF Channel Domain"; Text[100])
        {
        }
        field(20; "WCF OnPremise Port"; Integer)
        {
        }
        field(21; "HTTP Listener Port"; Integer)
        {
        }
        field(22; "HTTP Status Port"; Integer)
        {
        }
        field(24; "JDF Sender ID Suffix"; Text[30])
        {
        }
        field(25; "Disable Scheduler in External"; Boolean)
        {
        }
        field(30; "Delete Response History"; Boolean)
        {
        }
        field(31; "Retain History Date Formula"; DateFormula)
        {
        }
        field(40; "JDF Version"; Option)
        {
            OptionMembers = "1.3","1.4","1.5","1.6";
        }
        field(50; "Max Msg Size For Service Tier"; Integer)
        {
        }
        field(51; "Max Msg Size To Initiate Async"; Integer)
        {
        }
        field(52; "Transform URL To MIME"; Boolean)
        {
        }
        field(201; "Test Controller Code"; Code[20])
        {
        }
        field(203; "Test Disable Auto Processing"; Boolean)
        {
        }
        field(204; "Test Enable Multi-ID Encoding"; Boolean)
        {
        }
        field(210; "Test JDF File Blob"; Blob)
        {
        }
        field(211; "Test JDF File Name"; Text[50])
        {
        }
        field(300; "JDF Descriptive Naming"; Option)
        {
            OptionMembers = "From Case","From Job";
        }
        field(400; "CIM Queue Blocked"; Boolean)
        {
        }
        field(401; "CIM Session ID"; Integer)
        {
        }
        field(402; "CIM Server Instance ID"; Integer)
        {
        }
        field(406; "CIM Task ID"; Guid)
        {
        }
        field(410; "DCM Queue Blocked"; Boolean)
        {
        }
        field(411; "DCM Session ID"; Integer)
        {
        }
        field(412; "DCM Server Instance ID"; Integer)
        {
        }
        field(413; "DCM Task ID"; Guid)
        {
        }
        field(420; "Timer Interval"; Integer)
        {
        }
        field(500; "Messages Received"; Integer)
        {
        }
        field(501; "WCF Service Started"; DateTime)
        {
        }
        field(502; "WCF Service Running"; Boolean)
        {
        }
        field(503; "WCF Service Stopped"; DateTime)
        {
        }
        field(504; "WCF Service Version"; Text[50])
        {
        }
        field(505; "WCF Service Started As User ID"; Text[50])
        {
        }
        field(508; "WCF Service IP Address"; Text[50])
        {
        }
        field(600; "Timer Interval (DCM)"; Integer)
        {
        }
        field(700; "Job Ticket ID"; Integer)
        {
        }
        field(701; "Job Ticket File Type"; Option)
        {
            OptionMembers = " ",,,,PDF,WORD;
        }
        field(900; Responsible; Code[50])
        {
        }
        field(1000; "Esko JDF Integration Active"; Boolean)
        {
        }
        field(1100; "PVS User Login"; Code[50])
        {
        }
        field(1101; "PVS User Password"; Text[1024])
        {
        }
        field(2100; "XMPIE Front End Port"; Integer)
        {
        }
        field(2101; "XMPIE Web Service URL"; Text[250])
        {
        }
    }

    keys
    {
        key(PK; "KEY")
        {
            Clustered = true;
        }
    }
}
