table 80684 "PVS Upg CIM Controller"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
        }
        field(11; "Hot Folder Incoming"; Text[250])
        {
        }
        field(12; "Target URL"; Text[250])
        {
        }
        field(13; Port; Text[30])
        {
        }
        field(15; "Receiving Method"; Option)
        {
            OptionMembers = Hotfolder,JMF;
        }
        field(16; "Submission Method"; Integer)
        {
            // Stores the source enum ordinal without a dependency on PrintVis CIM.
        }
        field(19; "MIME Packaging"; Boolean)
        {
        }
        field(51; "Receive Detail Level"; Option)
        {
            OptionMembers = "JDF Audit","JMF Signal";
        }
        field(52; "JDF Structure"; Option)
        {
            OptionMembers = Standard,"Process Level",,,"Single Process",Intent;
        }
        field(80; "Workflow Submission"; Option)
        {
            OptionMembers = "First only",Always,OnePerController;
        }
        field(100; "Private Namespace"; Option)
        {
            OptionMembers = " ",Kodak,manroland,Komori,Agfa,"Esko Graphics",Xerox,Heidelberg;
        }
        field(101; "Resubmission Allowed"; Boolean)
        {
        }
        field(102; "Subscription Method"; Option)
        {
            OptionMembers = "SubmitQueueEntry Device Globally","Query Device Globally","Job Level JDF Node","Query Job Level JDF Node","None","Job Level JDF Node (Device)";
        }
        field(103; "No. Of Submission Retries"; Integer)
        {
        }
        field(110; "SM Hot Folder"; Text[250])
        {
        }
        field(111; "SM File Schema Support"; Boolean)
        {
        }
        field(112; "SM FTP Schema Support"; Boolean)
        {
        }
        field(113; "SM HTTP Schema Support"; Boolean)
        {
        }
        field(114; "SM HTTPS Schema Support"; Boolean)
        {
        }
        field(115; "SM MIME Packaging Support"; Boolean)
        {
        }
        field(120; "Sender ID"; Text[250])
        {
        }
        field(130; "Subscribed To Status"; Boolean)
        {
        }
        field(131; "Subscribed To Resource"; Boolean)
        {
        }
        field(132; "Subscribed To Events"; Boolean)
        {
        }
        field(133; "Subscribed To Notifications"; Boolean)
        {
        }
        field(150; "Clean Org. Name"; Boolean)
        {
        }
        field(200; "Paper Media Partioned"; Boolean)
        {
        }
        field(201; "Plate Media Partioned"; Boolean)
        {
        }
        field(202; "Position Type"; Option)
        {
            OptionMembers = RelativeBox,AbsoluteBox;
        }
        field(210; "Preview Separation Node"; Boolean)
        {
        }
        field(211; "Preview Thumbnail Node"; Boolean)
        {
        }
        field(212; "Preview Sep. Thumbnail Node"; Boolean)
        {
        }
        field(213; "Media Intent Dim. Node"; Boolean)
        {
        }
        field(220; "JDF ProductTypeDetails Value"; Option)
        {
            OptionMembers = " ",ProductGroupJDFProductTypeDetails,Custom;
        }
        field(221; "JDF ProductTypeDetails Buildup"; Text[50])
        {
        }
        field(222; "JDF GeneralID ProductClass"; Boolean)
        {
        }
        field(223; "JDF GeneralID ProductionType"; Boolean)
        {
        }
        field(240; "Format Contact Names"; Option)
        {
            OptionMembers = "None","Case Folder rules";
        }
        field(300; "HTTP Use"; Boolean)
        {
        }
        field(400; "JMF AcknowledgeURL Attribute"; Boolean)
        {
        }
        field(401; "JMF WatchURL Attribute"; Boolean)
        {
        }
        field(402; "JMF ResubmitQueue Supported"; Boolean)
        {
        }
        field(450; "Deactivate Auto. Processing"; Boolean)
        {
        }
        field(502; "Job Ticket ID"; Integer)
        {
        }
        field(504; "File Type"; Option)
        {
            OptionMembers = " ",,,,PDF,WORD;
        }
        field(600; "Special Target URL"; Text[250])
        {
        }
        field(700; "JMF Port"; Integer)
        {
        }
        field(701; "Status Port"; Integer)
        {
        }
        field(800; "Auto Count Plant ID"; Text[20])
        {
        }
        field(900; "Use Agfa TicketTemplate"; Boolean)
        {
        }
        field(901; "Use Agfa JobDescriptiveName"; Boolean)
        {
        }
        field(920; "Esko Label PrePress Workflow"; Text[50])
        {
        }
        field(921; "Esko Label Production Workflow"; Text[50])
        {
        }
        field(1000; "Status Subscription ID"; Text[50])
        {
        }
        field(1001; "Resource Subscription ID"; Text[50])
        {
        }
        field(1002; "Event Subscription ID"; Text[50])
        {
        }
        field(1003; "Notification Subscription ID"; Text[50])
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
