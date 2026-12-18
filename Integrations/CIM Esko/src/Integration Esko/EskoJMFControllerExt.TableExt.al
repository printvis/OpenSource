tableextension 80586 "PTE Esko JMF Controller Ext" extends "PVS CIM Controller"
{
    fields
    {
        modify("JMF AcknowledgeURL Attribute")
        {
            trigger OnAfterValidate()
            begin
                if "Private Namespace" <> "Private Namespace"::"PTE Esko" then
                    exit;

                "JMF AcknowledgeURL Attribute" := false;
                "JMF WatchURL Attribute" := false;
            end;
        }
        modify("JMF WatchURL Attribute")
        {
            trigger OnAfterValidate()
            begin
                if "Private Namespace" <> "Private Namespace"::"PTE Esko" then
                    exit;

                "JMF AcknowledgeURL Attribute" := false;
                "JMF WatchURL Attribute" := false;
            end;
        }
    }
}
