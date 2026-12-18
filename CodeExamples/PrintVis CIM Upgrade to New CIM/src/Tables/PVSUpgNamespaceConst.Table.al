table 80673 "PVS Upg Namespace Const"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Controller Code"; Code[20])
        {
        }
        field(2; Namespace; Text[30])
        {
        }
        field(3; "Private Namespace"; Option)
        {
            OptionMembers = " ",Kodak,manroland,Komori,Agfa,"Esko Graphics",Xerox,Heidelberg;
        }
        field(10; "Tag Name"; Text[50])
        {
        }
        field(11; Value; Text[250])
        {
        }
        field(12; Description; Text[250])
        {
        }
    }

    keys
    {
        key(PK; "Controller Code", Namespace, "Tag Name")
        {
            Clustered = true;
        }
    }
}
