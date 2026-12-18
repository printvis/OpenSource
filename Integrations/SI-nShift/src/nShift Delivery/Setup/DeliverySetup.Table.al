namespace PrintVis.OpenSource.NShift.Delivery.Setup;

using System.Utilities;

table 80531 "SINS Delivery Setup"
{
    Caption = 'nShift Delivery Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; Enabled; Boolean)
        {
            Caption = 'Enabled';
            ToolTip = 'Specifies whether the nShift Delivery integration is enabled.';
        }
        field(5; "Server Url"; Text[300])
        {
            Caption = 'Server Url';
            ToolTip = 'Specifies the base URL of the nShift Delivery API.';
        }
        field(20; "User ID"; Text[50])
        {
            Caption = 'User ID';
            ToolTip = 'Specifies the nShift Delivery user ID, for example 0000000001. The tracking URL uses it as the key parameter.';
        }
        field(30; "Api Key ID"; Guid)
        {
            Caption = 'Api Key ID';
        }
        field(50; "Shipment Tracking Url"; Text[250])
        {
            Caption = 'Tracking Url';
            ToolTip = 'Specifies the address of the nShift Delivery tracking page without query parameters. %1 is replaced with the language code. The extension adds the user ID and the sender reference.';

            trigger OnValidate()
            begin
                if this.TrackingUrlHasQuery() then
                    Error(TrackingUrlHasQueryErr, this.FieldCaption("Shipment Tracking Url"));
            end;
        }
        field(55; "Language Code"; Enum "SINS Language Code")
        {
            Caption = 'Language Code';
            InitValue = en;
            ToolTip = 'Specifies the language of the online tracking page.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    var
        DefaultServerUrlTxt: Label 'https://api.unifaun.com/rs-extapi/v1', Locked = true;
        DefaultTrackingUrlTxt: Label 'https://www.unifaunonline.com/ext.uo.%1.track', Locked = true;
        TrackingUrlHasQueryErr: Label '%1 must not contain query parameters. The extension adds them.', Comment = '%1 = Tracking Url field caption';

    internal procedure GetTrackingUrl(in_SenderReference: Text): Text
    var
        Uri: Codeunit Uri;
        TrackingUrlTxt: Label '%1?key=%2&reference=%3', Locked = true;
    begin
        if (this."Shipment Tracking Url" = '') or this.TrackingUrlHasQuery() or (this."User ID".Trim() = '') then
            exit('');

        exit(StrSubstNo(TrackingUrlTxt,
            StrSubstNo(this."Shipment Tracking Url", this.GetLanguageCode()),
            Uri.EscapeDataString(this."User ID".Trim()),
            Uri.EscapeDataString(in_SenderReference)));
    end;

    internal procedure TrackingUrlHasQuery(): Boolean
    begin
        exit(this."Shipment Tracking Url".Contains('?'));
    end;

    internal procedure GetLanguageCode(): Text
    begin
        exit(this."Language Code".Names.Get(this."Language Code".Ordinals.IndexOf(this."Language Code".AsInteger())));
    end;

    internal procedure ApiKeyIsSet(): Boolean
    begin
        exit(IsolatedStorage.Contains("Api Key ID", GetApiKeyDataScope()))
    end;

    internal procedure GetApiKey() ApiKeyAsSecretText: SecretText
    var
        ApiKeyIsNotSetErrorInfo: ErrorInfo;
        ApiKeyIsNotSetErr: Label 'API Key is not set!';
        OpenSetupLbl: Label 'Open nShift Delivery Setup';
    begin
        if not ApiKeyIsSet() then begin
            ApiKeyIsNotSetErrorInfo := ErrorInfo.Create(ApiKeyIsNotSetErr);
            ApiKeyIsNotSetErrorInfo.PageNo := Page::"SINS Delivery Setup";
            ApiKeyIsNotSetErrorInfo.AddNavigationAction(OpenSetupLbl);
            Error(ApiKeyIsNotSetErrorInfo);
        end;

        IsolatedStorage.Get("Api Key ID", GetApiKeyDataScope(), ApiKeyAsSecretText);
    end;

    internal procedure SaveApiKey(in_NewApiKey: SecretText): Boolean
    begin
        if IsNullGuid("Api Key ID") then begin
            "Api Key ID" := CreateGuid();
            Modify();
        end;

        exit(IsolatedStorage.Set("Api Key ID", in_NewApiKey, GetApiKeyDataScope()));
    end;

    local procedure GetApiKeyDataScope(): DataScope
    begin
        exit(DataScope::Company);
    end;

    procedure Initialize()
    begin
        if not this.Get() then begin
            this.Init();
            "Server Url" := DefaultServerUrlTxt;
            "Shipment Tracking Url" := DefaultTrackingUrlTxt;
            "Api Key ID" := CreateGuid();
            this.Insert();
            exit;
        end;

        if "Shipment Tracking Url" = '' then begin
            "Shipment Tracking Url" := DefaultTrackingUrlTxt;
            this.Modify();
        end;
    end;

    procedure IsEnabled(): Boolean
    begin
        exit(this.Get() and this.Enabled);
    end;
}