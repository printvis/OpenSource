namespace PrintVis.ShippingIntegration.EasyPost.Configuration;

page 80510 "SIEP Setup"
{
    ApplicationArea = All;
    Caption = 'EasyPost Setup';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Card;
    RefreshOnActivate = true;
    SourceTable = "SIEP Setup";
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(Enabled; Rec.Enabled)
                {
                    Caption = 'Enabled';
                }
            }
            group(Server)
            {
                Caption = 'Server';
                Editable = not Rec.Enabled;

                field("Server Url"; Rec."Server Url")
                {
                    Caption = 'Server Url';
                    ShowMandatory = true;
                }
            }

            group(Authorization)
            {
                Caption = 'Authorization';
                Editable = not Rec.Enabled;

                field(ApiKey; this.ApiKey)
                {
                    Caption = 'API Key';
                    ExtendedDatatype = Masked;
                    ToolTip = 'Specifies the EasyPost API key. The key is kept in isolated storage.';

                    trigger OnValidate()
                    begin
                        if this.ApiKey <> this.ApiKeyPlaceholderTok then
                            Rec.SaveApiKey(this.ApiKey);
                    end;
                }
            }

            group("Label")
            {
                Caption = 'Label';
                Editable = not Rec.Enabled;

                field("Label Type"; Rec."Label Type") { }
                field("Label Size"; Rec."Label Size") { }
            }
        }
    }

    trigger OnOpenPage()
    begin
        Rec.Initialize();
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec.ApiKeyIsSet() then
            this.ApiKey := this.ApiKeyPlaceholderTok;
    end;

    var
        ApiKeyPlaceholderTok: Label '********', Locked = true;
        [NonDebuggable]
        ApiKey: Text;
}