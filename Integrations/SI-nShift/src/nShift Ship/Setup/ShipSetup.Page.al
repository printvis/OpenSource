namespace PrintVis.OpenSource.NShift.Ship.Setup;

using PrintVis.OpenSource.NShift.Ship.API;

page 80530 "SINS Ship Setup"
{
    ApplicationArea = All;
    Caption = 'nShift Ship Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "SINS Ship Setup";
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
                field("Authentication Server Url"; Rec."Authentication Server Url")
                {
                    ShowMandatory = true;
                }
            }
            group(Authentication)
            {
                Caption = 'Authentication';
                Editable = not Rec.Enabled;

                field("Actor ID"; Rec."Actor ID")
                {
                    ShowMandatory = true;
                }
                group(BearerTokenAuth)
                {
                    ShowCaption = false;
                    field("Client ID"; Rec."Client ID")
                    {
                        ShowMandatory = true;
                    }
                    field("Client Secret"; ClientSecret)
                    {
                        Caption = 'Client Secret';
                        ExtendedDatatype = Masked;
                        ShowMandatory = true;
                        ToolTip = 'Specifies the OAuth2 client secret used to get an access token.';

                        trigger OnValidate()
                        begin
                            Rec.SaveClientSecret(ClientSecret);
                        end;
                    }
                }
            }
            group(Tracking)
            {
                Caption = 'Tracking';
                Editable = not Rec.Enabled;

                field("Shipment Tracking Url"; Rec."Shipment Tracking Url") { }
                field("Package Tracking Url"; Rec."Package Tracking Url") { }
            }
            group(labels)
            {
                Caption = 'Labels';
                Editable = not Rec.Enabled;

                field("Label Type"; Rec."Label Type") { }
            }
            group(Prices)
            {
                Caption = 'Prices';
                Editable = not Rec.Enabled;

                field("Enable Price Calculation"; Rec."Enable Price Calculation") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(TestConnection)
            {
                Caption = 'Test Connection';
                Ellipsis = true;
                Image = TestFile;
                ToolTip = 'Requests a new access token from nShift Ship to verify the authentication settings.';

                trigger OnAction()
                var
                    APIClient: Codeunit "SINS Ship API Client";
                    Client: HttpClient;
                    ConnectionSuccessfulMsg: Label 'Connection to nShift Ship is successful.';
                begin
                    Rec.ClearAccessToken();
                    APIClient.AddAuthHeader(Client);
                    CurrPage.Update(false);
                    Message(ConnectionSuccessfulMsg);
                end;
            }
        }
        area(Promoted)
        {
            actionref(TestConnection_Promoted; TestConnection) { }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Initialize();
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.ClientSecretIsSet() then
            ClientSecret := '********';
    end;

    var
        [NonDebuggable]
        ClientSecret: Text;
}