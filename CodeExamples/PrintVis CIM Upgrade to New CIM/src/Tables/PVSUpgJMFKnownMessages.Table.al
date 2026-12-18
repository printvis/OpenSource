table 80672 "PVS Upg JMF Known Messages"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Controller Code"; Code[20])
        {
        }
        field(5; Type; Text[50])
        {
        }
        field(10; JMFRole; Option)
        {
            OptionMembers = " ",Receiver,Sender;
        }
        field(11; Acknowledge; Boolean)
        {
        }
        field(12; Command; Boolean)
        {
        }
        field(13; Persistent; Boolean)
        {
        }
        field(14; "Query"; Boolean)
        {
        }
        field(15; Registration; Boolean)
        {
        }
        field(16; Signal; Boolean)
        {
        }
        field(17; "URLSchema File"; Boolean)
        {
        }
        field(18; "URLSchema FTP"; Boolean)
        {
        }
        field(19; "URLSchema HTTP"; Boolean)
        {
        }
        field(20; "URLSchema HTTPS"; Boolean)
        {
        }
    }

    keys
    {
        key(PK; "Controller Code", Type)
        {
            Clustered = true;
        }
    }
}
