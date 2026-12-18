pageextension 80621 "PTE AutoCount Device Page" extends "PVS CIM Device"
{
    layout
    {
        addlast(General)
        {
            group("PTE AutoCount")
            {
                Caption = 'AutoCount';
                field("PTE AutoCount ID"; Rec."PTE AutoCount ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'To enable the usage of switches, and thus creating "Partner Workflow Responses", tick this box. To disable the usage of switches, untick this box.';
                }
                field("PTE AutoCount Plant ID"; Rec."PTE AutoCount Plant ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'To enable the usage of switches, and thus creating "Partner Workflow Responses", tick this box. To disable the usage of switches, untick this box.';
                }
                field("PTE AutoCount Use Machine Cntr"; Rec."PTE AutoCount Use Machine Cntr")
                {
                    ApplicationArea = All;
                    ToolTip = 'To enable the usage of switches, and thus creating "Partner Workflow Responses", tick this box. To disable the usage of switches, untick this box.';
                }
            }
        }
    }
}
