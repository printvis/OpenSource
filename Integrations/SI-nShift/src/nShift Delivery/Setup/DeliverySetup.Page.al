namespace PrintVis.OpenSource.NShift.Delivery.Setup;

using PrintVis.OpenSource.NShift.Delivery;

page 80531 "SINS Delivery Setup"
{
    ApplicationArea = All;
    Caption = 'nShift Delivery Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "SINS Delivery Setup";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(Enabled; Rec.Enabled) { }
            }
            group(Server)
            {
                Caption = 'Server';
                Editable = not Rec.Enabled;

                field("Server Url"; Rec."Server Url")
                {
                    ShowMandatory = true;
                }
            }
            group(Authentication)
            {
                Caption = 'Authentication';
                Editable = not Rec.Enabled;

                group(ApiKeyAuth)
                {
                    ShowCaption = false;

                    field("Api Key"; ApiKey)
                    {
                        Caption = 'API Key';
                        ExtendedDatatype = Masked;
                        ShowMandatory = true;
                        ToolTip = 'Specifies the API key used to authenticate against nShift Delivery, entered as <ID>-<Secret>.';

                        trigger OnValidate()
                        begin
                            Rec.SaveApiKey(ApiKey);
                        end;
                    }
                }
            }

            group(TrackAndTrace)
            {
                Caption = 'Track and Trace';
                Editable = not Rec.Enabled;

                field("Shipment Tracking Url"; Rec."Shipment Tracking Url")
                {
                    ShowMandatory = true;
                }
                field("User ID"; Rec."User ID")
                {
                    ShowMandatory = true;
                }
                field("Language Code"; Rec."Language Code")
                {
                    ShowMandatory = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(ImportPartner)
            {
                Caption = 'Import nShift Partner';
                Ellipsis = true;
                Image = Import;
                ToolTip = 'Fetches the partners from nShift Delivery and creates the shipping agent, its services and package types for the selected partner.';

                trigger OnAction()
                var
                    PartnerImport: Codeunit "SINS Delivery Partner Import";
                begin
                    PartnerImport.ImportPartner();
                end;
            }
        }
        area(Promoted)
        {
            actionref(ImportPartner_Promoted; ImportPartner) { }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Initialize();
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.ApiKeyIsSet() then
            ApiKey := '********';
    end;

    var
        [NonDebuggable]
        ApiKey: Text;
}