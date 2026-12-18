namespace PrintVis.ShippingIntegration.EasyPost.Configuration;
using PrintVis.ShippingIntegration.EasyPost.Enums;

table 80510 "SIEP Setup"
{
    Caption = 'EasyPost Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[20])
        {
            Caption = 'Primary Key';
        }
        field(2; Enabled; Boolean)
        {
            Caption = 'Enabled';
            ToolTip = 'Specifies whether the EasyPost shipping integration is enabled.';

            trigger OnValidate()
            var
                ShippingIntegration: Codeunit "PVS Shipping Integration";
            begin
                if Enabled then
                    ShippingIntegration.EnsureNewShippingIntegrationFeaturesEnabled();
            end;
        }
        field(5; "Server Url"; Text[300])
        {
            Caption = 'Server Url';
            ToolTip = 'Specifies the base URL of the EasyPost API, for example https://api.easypost.com/v2.';
        }
        field(30; "Api Key ID"; Guid)
        {
            Caption = 'Api Key ID';
        }
        field(40; "Label Type"; Enum "PVS Label Type")
        {
            Caption = 'Label Type';
            ToolTip = 'Specifies the file format of the shipping labels requested from EasyPost.';

            trigger OnValidate()
            var
                UnsupportedLabelTypeErr: Label 'EasyPost supports only the PNG, PDF, ZPL and EPL label types.';
            begin
                case "Label Type" of
                    "Label Type"::PDF:
                        "Label Size" := "Label Size"::"8.5x11";
                    "Label Type"::EPL:
                        "Label Size" := "Label Size"::"4x5";
                    "Label Type"::PNG, "Label Type"::ZPL:
                        "Label Size" := "Label Size"::"4x6";
                    else
                        Error(UnsupportedLabelTypeErr);
                end;
            end;
        }
        field(45; "Label Size"; Enum "SIEP Label Size")
        {
            Caption = 'Label Size';
            ToolTip = 'Specifies the size of the shipping labels requested from EasyPost.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    procedure Initialize()
    var
        DefaultServerUrlTok: Label 'https://api.easypost.com/v2', Locked = true;
    begin
        if not this.Get() then begin
            this.Init();
            this."Api Key ID" := CreateGuid();
            this."Server Url" := DefaultServerUrlTok;
            this.Validate("Label Type", "Label Type"::PDF);
            this.Insert();
        end;
    end;

    procedure IsEnabled(): Boolean
    begin
        if this.Get() and Enabled then
            exit(true);
    end;

    procedure ApiKeyIsSet(): Boolean
    begin
        exit(IsolatedStorage.Contains("Api Key ID", this.GetApiKeyDataScope()))
    end;

    internal procedure GetApiKey() ApiKeyAsSecretText: SecretText
    var
        ApiKeyIsNotSetErr: Label 'API Key is not set!';
    begin
        if not this.ApiKeyIsSet() then
            Error(ApiKeyIsNotSetErr);

        IsolatedStorage.Get("Api Key ID", this.GetApiKeyDataScope(), ApiKeyAsSecretText);
    end;

    internal procedure SaveApiKey(in_NewApiKey: SecretText): Boolean
    begin
        if IsNullGuid("Api Key ID") then begin
            "Api Key ID" := CreateGuid();
            this.Modify();
        end;

        exit(IsolatedStorage.Set("Api Key ID", in_NewApiKey, this.GetApiKeyDataScope()));
    end;

    local procedure GetApiKeyDataScope(): DataScope
    begin
        exit(DataScope::Company);
    end;
}