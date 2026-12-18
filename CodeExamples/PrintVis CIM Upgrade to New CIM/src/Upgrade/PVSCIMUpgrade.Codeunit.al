codeunit 80665 "PVS CIM Upgrade"
{
    Access = Internal;
    Permissions =
        tabledata AllObj = R,
        tabledata "PVS Upgrade DCM Input Mask" = RIMD,
        tabledata "PVS Upgrade DCM Moxa Entry" = RIMD,
        tabledata "PVS Upgrade DCM Moxa Status" = RIMD,
        tabledata "PVS Upgrade Esko Setup" = RIMD,
        tabledata "PVS Upgrade Esko Manufacturing" = RIMD,
        tabledata "PVS Upg Controller URL" = RIMD,
        tabledata "PVS Upg Controller URL Map" = RIMD,
        tabledata "PVS Upg Connector Log" = RIMD,
        tabledata "PVS Upg CIM Setup" = RIMD,
        tabledata "PVS Upg Customer Intent Files" = RIMD,
        tabledata "PVS Upg JMF Known Messages" = RIMD,
        tabledata "PVS Upg Namespace Const" = RIMD,
        tabledata "PVS Upg Partner Commands" = RIMD,
        tabledata "PVS Upg Partner MIME Buffer" = RIMD,
        tabledata "PVS Upg Partner Queue Entry" = RIMD,
        tabledata "PVS Upg Partner Response Att" = RIMD,
        tabledata "PVS Upg Partner Responses" = RIMD,
        tabledata "PVS Upg CIM Controller" = RIMD,
        tabledata "PVS Upg CIM Device" = RIMD,
        tabledata "PVS Upg Cost Center" = RIMD,
        tabledata "PVS Upg Cost Center Config" = RIMD,
        tabledata "PVS Upg Product Group" = RIMD,
        tabledata "PVS Upg Job Sheet" = RIMD,
        tabledata "PVS Upg Table Status" = RIMD;

    procedure CopyFromPrintVisCim(Source: Enum "PVS Upg CIM Source")
    var
        Skipped: TextBuilder;
    begin
        if not Confirm(StrSubstNo(CopyConfirmQst, Format(Source))) then
            exit;

        NormalizeTableStatuses();

        // Source tables are referenced by ID so this app has no compile-time dependency on PrintVis CIM.
        CopyTable(GetCimTableId(Source, 6010753), Database::"PVS Upgrade DCM Input Mask", Skipped);
        CopyTable(GetCimTableId(Source, 6010920), Database::"PVS Upgrade DCM Moxa Entry", Skipped);
        CopyTable(GetCimTableId(Source, 6010925), Database::"PVS Upgrade DCM Moxa Status", Skipped);
        CopyTable(GetCimTableId(Source, 6010102), Database::"PVS Upgrade Esko Setup", Skipped);
        CopyTable(GetCimTableId(Source, 6010109), Database::"PVS Upgrade Esko Manufacturing", Skipped);

        CopyTable(GetCimTableId(Source, 6010912), Database::"PVS Upg Controller URL", Skipped);
        CopyTable(GetCimTableId(Source, 6010914), Database::"PVS Upg Controller URL Map", Skipped);
        CopyTable(GetCimTableId(Source, 6010924), Database::"PVS Upg Connector Log", Skipped);
        CopyTable(GetCimTableId(Source, 6010910), Database::"PVS Upg CIM Setup", Skipped);
        CopyTable(GetCimTableId(Source, 6010911), Database::"PVS Upg Customer Intent Files", Skipped);
        CopyTable(GetCimTableId(Source, 6010918), Database::"PVS Upg JMF Known Messages", Skipped);
        CopyTable(GetCimTableId(Source, 6010919), Database::"PVS Upg Namespace Const", Skipped);
        CopyTable(GetCimTableId(Source, 6010913), Database::"PVS Upg Partner Commands", Skipped);
        CopyTable(GetCimTableId(Source, 6010923), Database::"PVS Upg Partner MIME Buffer", Skipped);
        CopyTable(GetCimTableId(Source, 6010922), Database::"PVS Upg Partner Queue Entry", Skipped);
        CopyTable(GetCimTableId(Source, 6010921), Database::"PVS Upg Partner Response Att", Skipped);
        CopyTable(GetCimTableId(Source, 6010917), Database::"PVS Upg Partner Responses", Skipped);
        // These six tables are in the PrintVis core app, which PTE also depends on, so their IDs do not change.
        CopyTable(6010915, Database::"PVS Upg CIM Controller", Skipped);
        CopyTable(6010916, Database::"PVS Upg CIM Device", Skipped);
        CopyTable(6010347, Database::"PVS Upg Cost Center", Skipped);
        CopyTable(6010354, Database::"PVS Upg Cost Center Config", Skipped);
        CopyTable(6010356, Database::"PVS Upg Product Group", Skipped);
        CopyTable(6010318, Database::"PVS Upg Job Sheet", Skipped);

        ShowResult('', Skipped);
    end;

    local procedure GetCimTableId(Source: Enum "PVS Upg CIM Source"; BaseTableId: Integer): Integer
    begin
        // PTE keeps the last three digits of the base ID in the 75xxx range, for example 6010913 becomes 75913.
        if Source = Source::"PrintVis CIM PTE" then
            exit(75000 + BaseTableId mod 1000);
        exit(BaseTableId);
    end;

    procedure MoveToPrintVisCimAndIntegrations()
    var
        MovedRows: Integer;
        Skipped: TextBuilder;
    begin
        if not Confirm(MoveConfirmQst) then
            exit;

        NormalizeTableStatuses();

        MoveTable(Database::"PVS Upgrade DCM Input Mask", 80560, 6010753, MovedRows, Skipped);
        MoveTable(Database::"PVS Upgrade DCM Moxa Entry", 80561, 6010920, MovedRows, Skipped);
        MoveTable(Database::"PVS Upgrade DCM Moxa Status", 80562, 6010925, MovedRows, Skipped);
        MoveTable(Database::"PVS Upgrade Esko Setup", 80581, 6010102, MovedRows, Skipped);
        MoveTable(Database::"PVS Upgrade Esko Manufacturing", 80580, 6010109, MovedRows, Skipped);

        ShowResult(StrSubstNo(MoveDoneMsg, MovedRows), Skipped);
    end;

    var
        CopyConfirmQst: Label 'Copy the data of %1 into the PrintVis CIM Upgrade app? Rows already staged in the upgrade app are replaced.', Comment = '%1 = source app name';
        CimTableMissingReasonTxt: Label 'table %1 does not exist in PrintVis CIM', Comment = '%1 = table ID';
        DestinationNotEmptyReasonTxt: Label 'the destination table %1 already contains rows', Comment = '%1 = destination table name';
        IntegrationMissingReasonTxt: Label 'table %1 does not exist, install the integration app first', Comment = '%1 = table ID';
        MoveConfirmQst: Label 'Move the five staged DCM and Esko tables into PrintVis CIM and the integration apps? Other staged CIM data is not moved yet. Tables whose destination already contains rows are skipped.';
        MoveDoneMsg: Label 'Move finished. Rows moved: %1.', Comment = '%1 = number of rows moved';
        NoTargetFieldErr: Label 'Cannot move field %1 of table %2 because neither the integration app nor PrintVis CIM has it.', Comment = '%1 = field name, %2 = table name';
        SkippedHeaderTxt: Label 'The following tables or fields were skipped or failed:';
        SkippedLineTxt: Label '%1: %2', Comment = '%1 = table name, %2 = reason';
        MissingSourceFieldReasonTxt: Label 'field %1 is not present in the source', Comment = '%1 = field ID';
        InactiveSourceFieldReasonTxt: Label 'field %1 is inactive or is not a stored field', Comment = '%1 = field ID';
        KeyMismatchReasonTxt: Label 'the source and staging primary keys do not match';
        FailedReasonTxt: Label 'failed with error: %1', Comment = '%1 = error message';
        FieldTypeMismatchErr: Label 'Cannot copy field %1 of table %2: its type or length does not match the staging field.', Comment = '%1 = field name, %2 = table name';

    local procedure CopyTable(SourceTableId: Integer; StagingTableId: Integer; var Skipped: TextBuilder)
    var
        EntryStatus: Enum "PVS Upg Entry Status";
        RowCount: Integer;
        TableLog: TextBuilder;
    begin
        EntryStatus := Enum::"PVS Upg Entry Status"::Success;
        if not TryCopyTable(SourceTableId, StagingTableId, EntryStatus, RowCount, TableLog) then begin
            EntryStatus := Enum::"PVS Upg Entry Status"::Failed;
            RowCount := 0;
            AddDetail(TableLog, StrSubstNo(FailedReasonTxt, GetLastErrorText()));
        end;
        LogTableResult(Enum::"PVS Upg Run Step"::CopyFromCim, StagingTableId, EntryStatus, RowCount, TableLog.ToText(), Skipped);
    end;

    [TryFunction]
    local procedure TryCopyTable(SourceTableId: Integer; StagingTableId: Integer; var EntryStatus: Enum "PVS Upg Entry Status"; var RowCount: Integer; var TableLog: TextBuilder)
    var
        SourceRef: RecordRef;
        StagingRef: RecordRef;
        SourceField: FieldRef;
        StagingField: FieldRef;
        SourceKey: KeyRef;
        StagingKey: KeyRef;
        SourceFieldIds: List of [Integer];
        TargetFieldIds: List of [Integer];
        FieldId: Integer;
        SourceFieldId: Integer;
        i: Integer;
    begin
        StagingRef.Open(StagingTableId);
        if not TableExists(SourceTableId) then begin
            AddDetail(TableLog, StrSubstNo(CimTableMissingReasonTxt, SourceTableId));
            EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
            StagingRef.Close();
            exit;
        end;

        SourceRef.Open(SourceTableId);
        SourceKey := SourceRef.KeyIndex(1);
        StagingKey := StagingRef.KeyIndex(1);
        if SourceKey.FieldCount <> StagingKey.FieldCount then begin
            AddDetail(TableLog, KeyMismatchReasonTxt);
            EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
            SourceRef.Close();
            StagingRef.Close();
            exit;
        end;
        for i := 1 to SourceKey.FieldCount do
            if SourceKey.FieldIndex(i).Number <> StagingKey.FieldIndex(i).Number then begin
                AddDetail(TableLog, KeyMismatchReasonTxt);
                EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
                SourceRef.Close();
                StagingRef.Close();
                exit;
            end;
        for i := 1 to StagingRef.FieldCount do begin
            StagingField := StagingRef.FieldIndex(i);
            FieldId := StagingField.Number;
            if IsDataField(FieldId) then begin
                SourceFieldId := ResolveSourceFieldId(SourceRef, StagingField);
                if SourceFieldId > 0 then begin
                    SourceField := SourceRef.Field(SourceFieldId);
                    if SourceField.Active and (SourceField.Class = FieldClass::Normal) then begin
                        if not ((SourceField.Type = StagingField.Type) or
                           (SourceField.IsEnum() and (StagingField.Type = FieldType::Integer))) then
                            Error(FieldTypeMismatchErr, SourceField.Name, SourceRef.Name);
                        if (SourceField.Type in [FieldType::Text, FieldType::Code]) and
                           (SourceField.Length > StagingField.Length) then
                            Error(FieldTypeMismatchErr, SourceField.Name, SourceRef.Name);
                        SourceFieldIds.Add(SourceFieldId);
                        TargetFieldIds.Add(FieldId);
                    end else
                        AddDetail(TableLog, StrSubstNo(InactiveSourceFieldReasonTxt, FieldId));
                end else
                    AddDetail(TableLog, StrSubstNo(MissingSourceFieldReasonTxt, FieldId));
            end;
        end;
        if TableLog.Length() > 0 then
            EntryStatus := Enum::"PVS Upg Entry Status"::Partial;

        StagingRef.DeleteAll(false);
        if SourceRef.FindSet() then
            repeat
                StagingRef.Init();
                CopyFieldValues(SourceRef, StagingRef, SourceFieldIds, TargetFieldIds);
                StagingRef.Insert(false);
                RowCount += 1;
            until SourceRef.Next() = 0;

        SourceRef.Close();
        StagingRef.Close();
    end;

    local procedure MoveTable(StagingTableId: Integer; IntegrationTableId: Integer; CimTableId: Integer; var MovedRows: Integer; var Skipped: TextBuilder)
    var
        EntryStatus: Enum "PVS Upg Entry Status";
        RowCount: Integer;
        TableLog: TextBuilder;
    begin
        EntryStatus := Enum::"PVS Upg Entry Status"::Success;
        if not TryMoveTable(StagingTableId, IntegrationTableId, CimTableId, EntryStatus, RowCount, TableLog) then begin
            EntryStatus := Enum::"PVS Upg Entry Status"::Failed;
            RowCount := 0;
            AddDetail(TableLog, StrSubstNo(FailedReasonTxt, GetLastErrorText()));
        end;
        MovedRows += RowCount;
        LogTableResult(Enum::"PVS Upg Run Step"::MoveToCim, StagingTableId, EntryStatus, RowCount, TableLog.ToText(), Skipped);
    end;

    [TryFunction]
    local procedure TryMoveTable(StagingTableId: Integer; IntegrationTableId: Integer; CimTableId: Integer; var EntryStatus: Enum "PVS Upg Entry Status"; var RowCount: Integer; var TableLog: TextBuilder)
    var
        StagingRef: RecordRef;
        IntegrationRef: RecordRef;
        CimRef: RecordRef;
        IntegrationFieldIds: List of [Integer];
        CimFieldIds: List of [Integer];
        CimInsertFieldIds: List of [Integer];
        FieldId: Integer;
        i: Integer;
    begin
        StagingRef.Open(StagingTableId);
        if not TableExists(IntegrationTableId) then begin
            AddDetail(TableLog, StrSubstNo(IntegrationMissingReasonTxt, IntegrationTableId));
            EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
            StagingRef.Close();
            exit;
        end;
        IntegrationRef.Open(IntegrationTableId);
        if not IntegrationRef.IsEmpty() then begin
            AddDetail(TableLog, StrSubstNo(DestinationNotEmptyReasonTxt, IntegrationRef.Name));
            EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
            IntegrationRef.Close();
            StagingRef.Close();
            exit;
        end;

        // A field goes to the integration app if it has the field, and to PrintVis CIM only if no integration app has it.
        for i := 1 to StagingRef.FieldCount do begin
            FieldId := StagingRef.FieldIndex(i).Number;
            if IsDataField(FieldId) then
                if IntegrationRef.FieldExist(FieldId) then
                    IntegrationFieldIds.Add(FieldId)
                else
                    CimFieldIds.Add(FieldId);
        end;

        if CimFieldIds.Count() > 0 then begin
            if not TableExists(CimTableId) then begin
                AddDetail(TableLog, StrSubstNo(CimTableMissingReasonTxt, CimTableId));
                EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
                IntegrationRef.Close();
                StagingRef.Close();
                exit;
            end;
            CimRef.Open(CimTableId);
            if not CimRef.IsEmpty() then begin
                AddDetail(TableLog, StrSubstNo(DestinationNotEmptyReasonTxt, CimRef.Name));
                EntryStatus := Enum::"PVS Upg Entry Status"::Skipped;
                CimRef.Close();
                IntegrationRef.Close();
                StagingRef.Close();
                exit;
            end;
            GetPrimaryKeyFieldIds(StagingRef, CimInsertFieldIds);
            foreach FieldId in CimFieldIds do
                CimInsertFieldIds.Add(FieldId);
            foreach FieldId in CimInsertFieldIds do
                if not CimRef.FieldExist(FieldId) then
                    Error(NoTargetFieldErr, StagingRef.Field(FieldId).Name, StagingRef.Name);
        end;

        if StagingRef.FindSet() then
            repeat
                IntegrationRef.Init();
                CopyFieldValues(StagingRef, IntegrationRef, IntegrationFieldIds, IntegrationFieldIds);
                IntegrationRef.Insert(false);
                if CimFieldIds.Count() > 0 then begin
                    CimRef.Init();
                    CopyFieldValues(StagingRef, CimRef, CimInsertFieldIds, CimInsertFieldIds);
                    CimRef.Insert(false);
                end;
                RowCount += 1;
            until StagingRef.Next() = 0;

        if CimFieldIds.Count() > 0 then
            CimRef.Close();
        IntegrationRef.Close();
        StagingRef.Close();
    end;

    local procedure AddSkipped(var Skipped: TextBuilder; TableName: Text; Reason: Text)
    begin
        Skipped.AppendLine(StrSubstNo(SkippedLineTxt, TableName, Reason));
    end;

    local procedure AddDetail(var Details: TextBuilder; Reason: Text)
    begin
        if Details.Length() > 0 then
            Details.Append('; ');
        Details.Append(Reason);
    end;

    local procedure LogTableResult(RunStep: Enum "PVS Upg Run Step"; TableId: Integer; EntryStatus: Enum "PVS Upg Entry Status"; RowCount: Integer; DetailsText: Text; var Skipped: TextBuilder)
    var
        TableStatus: Record "PVS Upg Table Status";
        TableName: Text[250];
    begin
        TableName := GetTableName(TableId);
        TableStatus.SetCurrentKey("Table ID", "Entry No.");
        TableStatus.SetRange("Table ID", TableId);
        if not TableStatus.FindFirst() then begin
            TableStatus.Init();
            TableStatus."Table ID" := TableId;
            TableStatus."Table Name" := TableName;
            TableStatus.Insert(false);
        end;

        TableStatus.Step := RunStep;
        TableStatus.Status := EntryStatus;
        if RunStep = Enum::"PVS Upg Run Step"::CopyFromCim then
            TableStatus."Copy From Status" := EntryStatus
        else
            TableStatus."Copy To Status" := EntryStatus;
        TableStatus."Table Name" := TableName;
        TableStatus."Row Count" := RowCount;
        TableStatus.Details := CopyStr(DetailsText, 1, MaxStrLen(TableStatus.Details));
        TableStatus."Run Date Time" := CurrentDateTime();
        TableStatus.Modify(false);

        if EntryStatus <> Enum::"PVS Upg Entry Status"::Success then
            AddSkipped(Skipped, TableName, DetailsText);
    end;

    local procedure NormalizeTableStatuses()
    var
        TableStatus: Record "PVS Upg Table Status";
        DuplicateStatus: Record "PVS Upg Table Status";
        TableId: Integer;
        CanonicalEntryNo: Integer;
    begin
        TableStatus.SetCurrentKey("Table ID", "Entry No.");
        while TableStatus.FindFirst() do begin
            TableId := TableStatus."Table ID";
            DuplicateStatus.SetCurrentKey("Table ID", "Entry No.");
            DuplicateStatus.SetRange("Table ID", TableId);
            if DuplicateStatus.FindLast() then begin
                CanonicalEntryNo := DuplicateStatus."Entry No.";
                TableStatus.Get(CanonicalEntryNo);
                MergeLegacyTableStatus(TableStatus);

                DuplicateStatus.SetRange("Table ID", TableId);
                if DuplicateStatus.FindLast() then
                    repeat
                        if DuplicateStatus."Entry No." <> CanonicalEntryNo then begin
                            MergeTableStatus(TableStatus, DuplicateStatus);
                            DuplicateStatus.Delete(false);
                        end;
                    until DuplicateStatus.Next(-1) = 0;

                TableStatus.Modify(false);
            end;
            TableStatus.Reset();
            TableStatus.SetCurrentKey("Table ID", "Entry No.");
            TableStatus.SetFilter("Table ID", '>%1', TableId);
        end;
    end;

    local procedure MergeTableStatus(var TargetStatus: Record "PVS Upg Table Status"; SourceStatus: Record "PVS Upg Table Status")
    begin
        if TargetStatus."Copy From Status" = Enum::"PVS Upg Entry Status"::NotRun then
            if SourceStatus."Copy From Status" <> Enum::"PVS Upg Entry Status"::NotRun then
                TargetStatus."Copy From Status" := SourceStatus."Copy From Status"
            else
                if SourceStatus.Step = Enum::"PVS Upg Run Step"::CopyFromCim then
                    TargetStatus."Copy From Status" := SourceStatus.Status;

        if TargetStatus."Copy To Status" = Enum::"PVS Upg Entry Status"::NotRun then
            if SourceStatus."Copy To Status" <> Enum::"PVS Upg Entry Status"::NotRun then
                TargetStatus."Copy To Status" := SourceStatus."Copy To Status"
            else
                if SourceStatus.Step = Enum::"PVS Upg Run Step"::MoveToCim then
                    TargetStatus."Copy To Status" := SourceStatus.Status;
    end;

    local procedure MergeLegacyTableStatus(var TableStatus: Record "PVS Upg Table Status")
    begin
        if (TableStatus.Step = Enum::"PVS Upg Run Step"::CopyFromCim) and
           (TableStatus."Copy From Status" = Enum::"PVS Upg Entry Status"::NotRun)
        then
            TableStatus."Copy From Status" := TableStatus.Status;

        if (TableStatus.Step = Enum::"PVS Upg Run Step"::MoveToCim) and
           (TableStatus."Copy To Status" = Enum::"PVS Upg Entry Status"::NotRun)
        then
            TableStatus."Copy To Status" := TableStatus.Status;
    end;

    local procedure GetTableName(TableId: Integer): Text[250]
    var
        AllObj: Record AllObj;
    begin
        if not AllObj.Get(AllObj."Object Type"::Table, TableId) then
            exit('');
        exit(AllObj."Object Name");
    end;

    local procedure ShowResult(ResultMsg: Text; var Skipped: TextBuilder)
    var
        ResultText: TextBuilder;
    begin
        if ResultMsg <> '' then
            ResultText.AppendLine(ResultMsg);
        if Skipped.Length() > 0 then begin
            ResultText.AppendLine(SkippedHeaderTxt);
            ResultText.Append(Skipped.ToText());
        end;
        if ResultText.Length() > 0 then
            Message(ResultText.ToText());
    end;

    local procedure GetPrimaryKeyFieldIds(var SourceRef: RecordRef; var FieldIds: List of [Integer])
    var
        PrimaryKey: KeyRef;
        i: Integer;
    begin
        PrimaryKey := SourceRef.KeyIndex(1);
        for i := 1 to PrimaryKey.FieldCount do
            FieldIds.Add(PrimaryKey.FieldIndex(i).Number);
    end;

    local procedure ResolveSourceFieldId(var SourceRef: RecordRef; StagingField: FieldRef): Integer
    var
        i: Integer;
    begin
        // Some apps renumber a field, for example PTE uses 75111 for Controller Code, so fall back to matching the name.
        if SourceRef.FieldExist(StagingField.Number) then
            exit(StagingField.Number);
        for i := 1 to SourceRef.FieldCount do
            if SourceRef.FieldIndex(i).Name = StagingField.Name then
                exit(SourceRef.FieldIndex(i).Number);
        exit(0);
    end;

    local procedure CopyFieldValues(var SourceRef: RecordRef; var TargetRef: RecordRef; SourceFieldIds: List of [Integer]; TargetFieldIds: List of [Integer])
    var
        TempBlob: Codeunit "Temp Blob";
        SourceField: FieldRef;
        TargetField: FieldRef;
        EnumOrdinal: Integer;
        SourceFieldId: Integer;
        TargetFieldId: Integer;
        i: Integer;
    begin
        for i := 1 to TargetFieldIds.Count() do begin
            SourceFieldId := SourceFieldIds.Get(i);
            TargetFieldId := TargetFieldIds.Get(i);
            SourceField := SourceRef.Field(SourceFieldId);
            TargetField := TargetRef.Field(TargetFieldId);
            if SourceField.Type = FieldType::Blob then begin
                SourceField.CalcField();
                Clear(TempBlob);
                TempBlob.FromRecordRef(SourceRef, SourceFieldId);
                TempBlob.ToRecordRef(TargetRef, TargetFieldId);
            end else
                if SourceField.IsEnum() and (TargetField.Type = FieldType::Integer) then begin
                    EnumOrdinal := SourceField.Value();
                    TargetField.Value(EnumOrdinal);
                end else
                    TargetField.Value(SourceField.Value());
        end;
    end;

    local procedure TableExists(TableId: Integer): Boolean
    var
        AllObj: Record AllObj;
    begin
        exit(AllObj.Get(AllObj."Object Type"::Table, TableId));
    end;

    local procedure IsDataField(FieldId: Integer): Boolean
    begin
        // Excludes the Timestamp field (0) and the system fields (2000000000 and up).
        exit((FieldId > 0) and (FieldId < 2000000000));
    end;

}
