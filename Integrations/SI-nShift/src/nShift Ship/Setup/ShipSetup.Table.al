namespace PrintVis.OpenSource.NShift.Ship.Setup;

table 80530 "SINS Ship Setup"
{
    Caption = 'nShift Ship Setup';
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
            ToolTip = 'Specifies whether the nShift Ship integration is enabled.';
        }
        field(5; "Server Url"; Text[300])
        {
            Caption = 'Server Url';
            ToolTip = 'Specifies the base URL of the nShift Ship server.';
        }
        field(6; "Authentication Server Url"; Text[300])
        {
            Caption = 'Authentication Server Url';
            ToolTip = 'Specifies the URL of the OAuth2 token endpoint used to get an access token.';
        }
        field(15; "Actor ID"; Integer)
        {
            BlankZero = true;
            Caption = 'Actor ID';
            MinValue = 0;
            ToolTip = 'Specifies the nShift Ship actor ID that is part of every request URL.';
        }
        field(25; "Client ID"; Text[100])
        {
            Caption = 'Client ID';
            ToolTip = 'Specifies the OAuth2 client ID used to get an access token.';
        }
        field(26; "Client Secret ID"; Guid)
        {
            Caption = 'Client Secret ID';
        }
        field(40; "Label Type"; Enum "PVS Label Type")
        {
            Caption = 'Label Type';
            ToolTip = 'Specifies the format of the shipping labels returned by nShift Ship.';
        }
        field(50; "Shipment Tracking Url"; Text[250])
        {
            Caption = 'Tracking Url';
            ToolTip = 'Specifies the URL of the shipment tracking page.';
        }
        field(51; "Package Tracking Url"; Text[250])
        {
            Caption = 'Package Tracking Url';
            ToolTip = 'Specifies the URL of the package tracking page.';
        }
        field(60; "Enable Price Calculation"; Boolean)
        {
            Caption = 'Price Calculation';
            ToolTip = 'Specifies whether shipping rates are fetched from nShift Ship.';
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
    begin
        if not this.Get() then begin
            this.Init();
            "Client Secret ID" := CreateGuid();
            this.Insert();
        end;
    end;

    internal procedure SaveClientSecret(in_NewClientSecret: SecretText): Boolean
    begin
        if IsNullGuid("Client Secret ID") then begin
            "Client Secret ID" := CreateGuid();
            this.Modify();
        end;

        exit(IsolatedStorage.Set("Client Secret ID", in_NewClientSecret, this.GetClientSecretDataScope()));
    end;

    internal procedure GetClientSecret() ClientSecretAsSecretText: SecretText
    var
        ClientSecretIsNotSetErrorInfo: ErrorInfo;
        ClientSecretIsNotSetErr: Label 'Client Secret is not set!';
        OpenSetupLbl: Label 'Open nShift Ship Setup';
    begin
        if not this.ClientSecretIsSet() then begin
            ClientSecretIsNotSetErrorInfo := ErrorInfo.Create(ClientSecretIsNotSetErr);
            ClientSecretIsNotSetErrorInfo.PageNo := Page::"SINS Ship Setup";
            ClientSecretIsNotSetErrorInfo.AddNavigationAction(OpenSetupLbl);
            Error(ClientSecretIsNotSetErrorInfo);
        end;

        IsolatedStorage.Get("Client Secret ID", this.GetClientSecretDataScope(), ClientSecretAsSecretText);
    end;

    internal procedure ClientSecretIsSet(): Boolean
    begin
        exit(IsolatedStorage.Contains("Client Secret ID", this.GetClientSecretDataScope()))
    end;

    local procedure GetClientSecretDataScope(): DataScope
    begin
        exit(DataScope::Company);
    end;

    internal procedure ClearAccessToken()
    begin
        if IsolatedStorage.Delete(this.AccessTokenKeyTok, this.AccessTokenDataScope()) then;
        if IsolatedStorage.Delete(this.AccessTokenDueKeyTok, this.AccessTokenDataScope()) then;
    end;

    internal procedure SaveAccessToken(in_NewToken: SecretText; in_NewTokenDueDateTime: DateTime)
    begin
        IsolatedStorage.Set(this.AccessTokenKeyTok, in_NewToken, this.AccessTokenDataScope());

        IsolatedStorage.Set(this.AccessTokenDueKeyTok, Format(in_NewTokenDueDateTime, 0, 9), this.AccessTokenDataScope());
    end;

    internal procedure GetAccessToken() AccessTokenAsSecretText: SecretText
    begin
        IsolatedStorage.Get(this.AccessTokenKeyTok, this.AccessTokenDataScope(), AccessTokenAsSecretText);
    end;

    local procedure AccessTokenDataScope(): DataScope
    begin
        exit(DataScope::Company);
    end;

    internal procedure AccessTokenIsValid(): Boolean
    var
        AccessTokenDueDateTime: DateTime;
        AccessTokenDueDateTimeText: Text;
    begin
        if not IsolatedStorage.Get(this.AccessTokenDueKeyTok, this.AccessTokenDataScope(), AccessTokenDueDateTimeText) then
            exit(false);
        if not Evaluate(AccessTokenDueDateTime, AccessTokenDueDateTimeText, 9) then
            exit(false);

        exit(CurrentDateTime < AccessTokenDueDateTime);
    end;

    procedure IsEnabled(): Boolean
    begin
        if this.Get() and Enabled then
            exit(true);
        exit(false);
    end;

    var
        RecordHasBeenRead: Boolean;
        AccessTokenDueKeyTok: Label 'SINSShipAccessTokenDue', Locked = true;
        AccessTokenKeyTok: Label 'SINSShipAccessToken', Locked = true;
}