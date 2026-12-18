Report 80590 "PTE Heidelberg Export Costs"
{
    Caption = 'PrintVis Excel Export JDF Cost Center';
    ProcessingOnly = true;

    dataset
    {
        dataitem("PVS Cost Center"; "PVS Cost Center")
        {
            DataItemTableView = sorting(Code) order(ascending) where(Type = const(Machine));


            trigger OnAfterGetRecord()
            var
                CodeValue: Text[250];
            begin
                Window.Update(1, ROUND(RecNo / TotalRecNo * 10000, 1));
                RecNo := RecNo + 1;

                CodeValue := ConvertStr(Code, ' ', '_');

                EnterCell(RowNo, CostCenterCodeColumnNo, CodeValue, false, false, '');
                EnterCell(RowNo, CostCenterIDColumnNo, CodeValue, false, false, '');

                EnterCell(RowNo, CostCenterNameColumnNo, Name, false, false, '');

                RowNo := RowNo + 1;
            end;

            trigger OnPostDataItem()
            begin
                Window.Close();

                ExcelBuf.UpdateBookStream(ExcelInstr, SheetNameTxt, true);
                ExcelBuf.WriteSheet('TEST', COMPANYNAME(), UserId());
                ExcelBuf.CloseBook();
                ExcelBuf.OpenExcel();
            end;

            trigger OnPreDataItem()
            begin
                ReadExcelSheet();

                Window.Open(
                  Text007 +
                  '@1@@@@@@@@@@@@@@@@@@@@@@@@@\');
                Window.Update(1, 0);
                TotalRecNo := "PVS Cost Center".Count();

                RecNo := 0;
                RowNo := StartRowNo;

                CostCenterCodeColumnNo := DecodeValue(CostCenterCodeColumnText);
                CostCenterNameColumnNo := DecodeValue(CostCenterNameColumnText);
                UsedForJobCreationColumnNo := DecodeValue(UsedForJobCreationColumnText);
                UsedForJMFFeedbackColumnNo := DecodeValue(UsedForJMFFeedbackColumnText);
                CostCenterIDColumnNo := DecodeValue(CostCenterIDColumnText);

                if (CostCenterCodeColumnNo = 0) or (CostCenterNameColumnNo = 0) or (UsedForJobCreationColumnNo = 0) or (UsedForJMFFeedbackColumnNo = 0) or (CostCenterIDColumnNo = 0) then
                    Error(Text020);
            end;
        }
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
                    group(ExporttoExcel)
                    {
                        Caption = 'Export to Excel';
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
                    group(Exportto)
                    {
                        Caption = 'Export to';
                        field("PTE Heidelberg StartRow"; StartRowNo)
                        {
                            ApplicationArea = All;
                            Caption = 'Start Row';
                            ToolTip = 'Specifies the value of the Start Row field';
                        }
                        field("PTE Heidelberg CCCodeColumn"; CostCenterCodeColumnText)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Center Code Column';
                            ToolTip = 'Specifies the value of the Cost Center Code Column field';
                        }
                        field("PTE Heidelberg CCNameColumn"; CostCenterNameColumnText)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Center Name Column';
                            ToolTip = 'Specifies the value of the Cost Center Name Column field';
                        }
                        field("PTE Heidelberg CCIDColumn"; CostCenterIDColumnText)
                        {
                            ApplicationArea = All;
                            Caption = 'Cost Center ID Column';
                            ToolTip = 'Specifies the value of the Cost Center ID Column field';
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
        SheetNameTxt := 'Cost Centers + DeviceIDs';

        StartRowNo := 16;
        CostCenterCodeColumnText := 'D';
        CostCenterNameColumnText := 'F';
        UsedForJobCreationColumnText := 'H';
        UsedForJMFFeedbackColumnText := 'J';
        CostCenterIDColumnText := 'R';
    end;

    trigger OnPostReport()
    begin
        ExcelBuf.DeleteAll();
    end;

    var
        ExcelBuf: Record "Excel Buffer";
        Window: Dialog;
        CostCenterCodeColumnText: Text[2];
        CostCenterIDColumnText: Text[2];
        CostCenterNameColumnText: Text[2];
        DescriptionTxt: Text[50];
        FileNameTxt: Text[250];
        ExcelInstr: InStream;
        SheetNameTxt: Text[250];
        UsedForJMFFeedbackColumnText: Text[2];
        UsedForJobCreationColumnText: Text[2];
        CostCenterCodeColumnNo: Integer;
        CostCenterIDColumnNo: Integer;
        CostCenterNameColumnNo: Integer;
        RecNo: Integer;
        RowNo: Integer;
        StartRowNo: Integer;
        TotalRecNo: Integer;
        UsedForJMFFeedbackColumnNo: Integer;
        UsedForJobCreationColumnNo: Integer;
        Text005: label 'Imported from Excel ';
        Text006: label 'Import Excel File';
        Text007: label 'Exporting Data...\\';
        Text020: label 'Check Excel Column data!';
        Text029: label 'You must enter a Filename';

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
            Error(Text029);
        end;
    end;

    local procedure ReadExcelSheet()
    begin
        if FileNameTxt = '' then
            RequestFile();

        ExcelBuf.OpenBookStream(ExcelInstr, SheetNameTxt);
        ExcelBuf.ReadSheet();
    end;

    local procedure EnterCell(RowNo: Integer; ColumnNo: Integer; CellValue: Text[250]; Bold: Boolean; UnderLine: Boolean; NumberFormat: Text[30])
    begin
        ExcelBuf.Init();
        ExcelBuf.Validate(ExcelBuf."Row No.", RowNo);
        ExcelBuf.Validate(ExcelBuf."Column No.", ColumnNo);
        ExcelBuf."Cell Value as Text" := CellValue;
        ExcelBuf.Formula := '';
        ExcelBuf.Bold := Bold;
        ExcelBuf.Underline := UnderLine;
        ExcelBuf.NumberFormat := NumberFormat;
        ExcelBuf.Insert();
    end;

    procedure DecodeValue(in_ExcelCode: Text[2]) Result: Integer
    begin
        in_ExcelCode := UpperCase(in_ExcelCode);

        if StrLen(in_ExcelCode) = 1 then
            Result := GetCharacterValue(CopyStr(in_ExcelCode, 1, 1))
        else
            if StrLen(in_ExcelCode) = 2 then
                Result := (26 * GetCharacterValue(CopyStr(in_ExcelCode, 1, 1)) + GetCharacterValue(CopyStr(in_ExcelCode, 2, 1)));
    end;

    procedure GetCharacterValue(in_Character: Text[1]) Result: Integer
    begin
        Result := StrPos('ABCDEFGHIJKLNOPQRSTUVWXYZ', CopyStr(in_Character, 1, 1));
    end;
}

