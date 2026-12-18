Report 80591 "PTE Heidelberg Export Empl."
{
    Caption = 'PrintVis Excel Export JDF Employees';
    ProcessingOnly = true;

    dataset
    {
        dataitem("PVS Capacity Resource"; "PVS Capacity Resource")
        {
            DataItemTableView = sorting(Type, "No.") order(ascending) where(Type = const(Person), Status = const(Active));


            trigger OnAfterGetRecord()
            begin
                Window.Update(1, ROUND(RecNo / TotalRecNo * 10000, 1));
                RecNo := RecNo + 1;

                DecodeNames();

                EnterCell(RowNo, EmployeeCodeColumnNo, "No.", false, false, '');
                EnterCell(RowNo, EmployeeFirstNameColumnNo, FirstName, false, false, '');
                EnterCell(RowNo, EmployeeLastNameColumnNo, LastName, false, false, '');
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
                TotalRecNo := Count();

                RecNo := 0;
                RowNo := StartRowNo;

                EmployeeCodeColumnNo := DecodeValue(EmployeeCodeColumnTxt);
                EmployeeFirstNameColumnNo := DecodeValue(EmployeeFirstNameColumnTxt);
                EmployeeLastNameColumnNo := DecodeValue(EmployeeLastNameColumnTxt);

                if (EmployeeCodeColumnNo = 0) or (EmployeeFirstNameColumnNo = 0) or (EmployeeLastNameColumnNo = 0) then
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
                        field("PTE Heidelberg EmplCodeColumn"; EmployeeCodeColumnTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Employee Code Column';
                            ToolTip = 'Specifies the value of the Employee Code Column field';
                        }
                        field("PTE Heidelberg FirstNameColumn"; EmployeeFirstNameColumnTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Employee FirstName Column';
                            ToolTip = 'Specifies the value of the Employee FirstName Column field';
                        }
                        field("PTE Heidelberg LastNameColumn"; EmployeeLastNameColumnTxt)
                        {
                            ApplicationArea = All;
                            Caption = 'Employee LastName Column';
                            ToolTip = 'Specifies the value of the Employee LastName Column field';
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
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        SheetNameTxt := 'Employees';

        StartRowNo := 20;
        EmployeeCodeColumnTxt := 'C';
        EmployeeFirstNameColumnTxt := 'E';
        EmployeeLastNameColumnTxt := 'G';
    end;

    trigger OnPostReport()
    begin
        ExcelBuf.DeleteAll();
    end;

    var
        ExcelBuf: Record "Excel Buffer";
        Window: Dialog;
        DescriptionTxt: Text[50];
        EmployeeCodeColumnTxt: Text[2];
        EmployeeFirstNameColumnTxt: Text[2];
        EmployeeLastNameColumnTxt: Text[2];
        FileNameTxt: Text[250];
        FirstName: Text[250];
        LastName: Text[250];
        ExcelInstr: InStream;
        SheetNameTxt: Text[250];
        EmployeeCodeColumnNo: Integer;
        EmployeeFirstNameColumnNo: Integer;
        EmployeeLastNameColumnNo: Integer;
        RecNo: Integer;
        RowNo: Integer;
        StartRowNo: Integer;
        TotalRecNo: Integer;
        Text002: label 'You must enter a file name.';
        Text006: label 'Import Excel File';
        Text007: label 'Exporting Data...\\';
        Text020: label 'Check Excel Column data!';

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

    procedure DecodeNames()
    var
        Position: Decimal;
        Done: Boolean;
    begin
        Clear(FirstName);
        Clear(LastName);

        LastName := "PVS Capacity Resource".Name;
        LastName := DelChr(LastName, '<>', ' ');

        if StrPos(LastName, ' ') <> 0 then
            repeat
                Position := StrPos(LastName, ' ');
                FirstName := FirstName +
                    CopyStr(LastName, 1, Position);
                LastName := DelStr(LastName, 1, Position);

                Done := StrPos(LastName, ' ') = 0;
            until Done;

        FirstName := DelChr(FirstName, '<>', ' ');
        LastName := DelChr(LastName, '<>', ' ');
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

