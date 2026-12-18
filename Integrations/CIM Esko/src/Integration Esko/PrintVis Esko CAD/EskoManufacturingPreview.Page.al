Page 80582 "PTE Esko Manufacturing Preview"
{
    Caption = 'Image';
    PageType = CardPart;
    ShowFilter = false;
    SourceTable = "PTE Esko Manufacturing";

    layout
    {
        area(content)
        {
            usercontrol(PreviewImage; "PVS ImageBrowser")
            {
                ApplicationArea = All;

                trigger ControlAddInReady()
                begin
                    InitPage();
                    AddInReady := true;
                    if not PVSGlobal.Is_RTC() then
                        LoadImages();
                end;

                trigger OnStripImageClicked(identifier: Text; targetHeight: Integer; targetWidth: Integer)
                begin
                    SelectMainImage(identifier, targetHeight, targetWidth);
                end;

                trigger OnGetSize(width: Integer; height: Integer)
                begin
                    MainWidth := width;
                    MainHeight := height;
                end;
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        ReloadStrip();
    end;

    trigger OnInit()
    begin
        ShowPicture := false;
    end;

    var
        PVSGlobal: Codeunit "PVS Global";
        MiscFct: Codeunit "PVS Misc. Fct.";
        // AzureFunctionApi: Codeunit "PVS Azure Function Api";
        InitHeight: Integer;
        InitWidth: Integer;
        MainHeight: Integer;
        MainWidth: Integer;
        NewHeight: Integer;
        NewWidth: Integer;
        AddInReady: Boolean;
        ShowPicture: Boolean;

    local procedure LoadImages()
    var
        PVSImageManagement: Codeunit "PVS Image Management";
        TempBlob: Codeunit "Temp Blob";
        ImageId: Text;
        ImageUri: Text;
    begin
        CurrPage.PreviewImage.ShowFullImage('', '', '', MainWidth, MainHeight);

        if rec."PTE Esko Imposition Picture".Hasvalue() then begin
            ImageId := 'Preview';
            Rec.CalcFields("PTE Esko Imposition Picture");
            TempBlob.FromRecord(rec, rec.FieldNo("PTE Esko Imposition Picture"));

            NewWidth := 112;
            NewHeight := 76;
            ImageUri := PVSImageManagement.ScaleDownBlobGetHTMLImgSrc(TempBlob, NewWidth, NewHeight);

            if ImageUri = '' then
                exit;

            CurrPage.PreviewImage.AddStripImage(MiscFct.EncodeToBase64(ImageId), ImageId, ImageId, ImageUri, NewWidth, true);
        end;
    end;

    local procedure InitPage()
    var
        HTMLContainer: Text;
    begin
        HTMLContainer := '<table width="100%" height="100%"><tr>';
        HTMLContainer += '<td id="MainCol" style="vertical-align:top;"></td>';
        if (InitWidth * InitHeight) <> 0 then
            CurrPage.PreviewImage.SetSize(InitWidth, InitHeight);
        CurrPage.PreviewImage.SetWindowsClient(PVSGlobal.Is_RTC());
        CurrPage.PreviewImage.AddElement(HTMLContainer, '', false);
        CurrPage.PreviewImage.SetBrowserTarget('MainCol');

        LoadImages();
    end;

    local procedure ReloadStrip()
    begin
        if not AddInReady then
            exit;

        CurrPage.PreviewImage.InitImageStrip();
        LoadImages();
    end;

    local procedure SelectMainImage(in_Identifier: Text; in_Height: Integer; in_Width: Integer)
    var
        PVSImageManagement: Codeunit "PVS Image Management";
        TempBlob: Codeunit "Temp Blob";
        DecodedPosition: Text;
        ImageUri: Text;
    begin
        DecodedPosition := MiscFct.DecodeFromBase64(in_Identifier);
        Rec.CalcFields("PTE Esko Imposition Picture");
        TempBlob.FromRecord(rec, rec.FieldNo("PTE Esko Imposition Picture"));

        ImageUri := PVSImageManagement.ScaleDownBlobGetHTMLImgSrc(TempBlob, NewWidth, NewHeight);

        if ImageUri = '' then
            exit;

        CurrPage.PreviewImage.ShowFullImage(DecodedPosition, DecodedPosition, ImageUri, in_Width, in_Height);
    end;

    procedure SetInitSize(inWidth: Integer; inHeight: Integer)
    begin
        InitWidth := inWidth;
        InitHeight := inHeight;
    end;
}

