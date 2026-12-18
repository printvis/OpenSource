Report 80592 "PTE Heidelberg Import Workcode"
{
    Caption = 'PrintVis Excel Import of JDF Workcodes [Operation Codes]';
    ProcessingOnly = true;

    dataset
    {
    }

    requestpage
    {
        SaveValues = true;

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    group(Importfrom)
                    {
                        Caption = 'Import from';
                        field("PTE Heidelberg FileName"; FileNameTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Workbook File Name';
                            Editable = false;
                            ToolTip = 'Specifies the value of the Workbook File Name field';

                            trigger OnAssistEdit()
                            begin
                                RequestFile();
                                SheetNameTxt := ExcelBuf.SelectSheetsNameStream(ExcelInstr);
                            end;

                            trigger OnValidate()
                            begin
                                FileNameOnAfterValidate();
                            end;
                        }
                        field("PTE Heidelberg SheetName"; SheetNameTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Worksheet Name';
                            Editable = false;
                            ToolTip = 'Specifies the value of the Worksheet Name field';

                            trigger OnAssistEdit()
                            begin
                                if FileNameTxt = '' then
                                    RequestFile();

                                SheetNameTxt := ExcelBuf.SelectSheetsNameStream(ExcelInstr);
                            end;
                        }
                    }
                    group(Importto)
                    {
                        Caption = 'Import to';
                        field("PTE Heidelberg ToGLBudgetName"; ToGLBudgetNameTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Budget Name';
                            TableRelation = "G/L Budget Name";
                            ToolTip = 'Specifies the value of the Budget Name field';
                        }
                        field("PTE Heidelberg ImportOption"; ImportOptions)
                        {
                            ApplicationArea = All;
                            Caption = 'Option';
                            OptionCaption = 'Replace entries, Add entries';
                            ToolTip = 'Specifies the value of the Option field';
                        }
                        field("PTE Heidelberg Description"; DescriptionTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Description';
                            ToolTip = 'Specifies the value of the Description field';
                        }
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnOpenPage()
        begin
            DescriptionTxt := Text005 + Format(WorkDate());
        end;
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        SheetNameTxt := 'OperationCodes';
    end;

    trigger OnPostReport()
    begin
        ExcelBuf.DeleteAll();
    end;

    trigger OnPreReport()
    begin
        ExcelBuf.LockTable();

        ReadExcelSheet();
        AnalyzeData();
    end;

    var
        ExcelBuf: Record "Excel Buffer";
        WorkCodeRec: Record "PVS Work Code";
        Window: Dialog;
        DescriptionTxt: Text[50];
        FileNameTxt: Text[250];
        ExcelInstr: InStream;
        SheetNameTxt: Text[250];
        ToGLBudgetNameTxt: Code[10];
        RecNo: Integer;
        TotalRecNo: Integer;
        ImportOptions: Option "Replace entries","Add entries";
        Text002: label 'You must enter a File name';
        Text005: label 'Imported from Excel ';
        Text006: label 'Import Excel File';
        Text007: label 'Analyzing Data...\\';

    local procedure FileNameOnAfterValidate()
    begin
        RequestFile();
    end;

    procedure RequestFile()
    var
        FileUploaded: Boolean;
    begin
        FileUploaded := UploadIntoStream(Text006, '', '.xlsx', FileNameTxt, ExcelInstr);

        if not FileUploaded then begin
            FileNameTxt := '';
            SheetNameTxt := '';
            Error(Text002);
        end;
    end;

    local procedure ReadExcelSheet()
    begin
        if FileNameTxt = '' then
            RequestFile();

        ExcelBuf.OpenBookStream(ExcelInstr, SheetNameTxt);
        ExcelBuf.ReadSheet();
    end;

    local procedure AnalyzeData()
    begin
        Window.Open(
          Text007 +
          '@1@@@@@@@@@@@@@@@@@@@@@@@@@\');
        Window.Update(1, 0);
        TotalRecNo := ExcelBuf.Count();
        RecNo := 0;
        ExcelBuf.SetRange(ExcelBuf."Row No.", 34, 999);
        if ExcelBuf.Find('-') then
            repeat
                RecNo := RecNo + 1;
                Window.Update(1, ROUND(RecNo / TotalRecNo * 10000, 1));
                if ExcelBuf."Cell Value as Text" <> '' then begin
                    case ExcelBuf."Column No." of
                        3:
                            begin
                                WorkCodeRec.Init();
                                WorkCodeRec.Code := CopyStr(ExcelBuf."Cell Value as Text", 1, MaxStrLen(WorkCodeRec.Code));
                                WorkCodeRec.UOM := WorkCodeRec.Code;
                                WorkCodeRec."JDF Device Status" := CopyStr(ExcelBuf."Cell Value as Text", 1, MaxStrLen(WorkCodeRec."JDF Device Status"));
                                if WorkCodeRec.Insert() then;
                            end;
                        5:
                            WorkCodeRec.Text := CopyStr(ExcelBuf."Cell Value as Text", 1, MaxStrLen(WorkCodeRec.Text));
                        17, 23:
                            WorkCodeRec."JDF Device Status" := CopyStr(ExcelBuf."Cell Value as Text", 1, MaxStrLen(WorkCodeRec."JDF Device Status"));
                        19, 25:
                            WorkCodeRec."JDF Status Detail" := CopyStr(ExcelBuf."Cell Value as Text", 1, MaxStrLen(WorkCodeRec."JDF Status Detail"));
                    end;
                    if WorkCodeRec.Modify() then;
                end;
            until ExcelBuf.Next() = 0;

        Window.Close();
    end;
}

