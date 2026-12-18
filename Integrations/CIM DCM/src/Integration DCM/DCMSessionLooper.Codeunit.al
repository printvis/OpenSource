codeunit 80560 "PTE DCM Session Looper"
{

    trigger OnRun()
    var
        JobQueueEntry: Record "Job Queue Entry";
        PVSCIMSetup: Record "PVS CIM Setup";
    begin
        if not PVSCIMSetup.FindFirst() then
            exit;

        if PVSCIMSetup."DCM Queue Blocked" then
            exit;

        JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."object type to run"::Codeunit);
        JobQueueEntry.SetRange("Object ID to Run", Codeunit::"PVS CIM Job Queue - CIM/DCM");
        if JobQueueEntry.IsEmpty() then
            exit;

        if JobQueueEntry.Status <> JobQueueEntry.Status::Ready then
            exit;

        StartProcessing(PVSCIMSetup);
        RescheduleTask(PVSCIMSetup);
    end;

    var
        MillisecondsBetweenPolls: Integer;
        SessionTypeEnum: Option DCM,CIM,Generic;

    local procedure StartProcessing(var PVSCIMSetup: Record "PVS CIM Setup")
    var
        DCMMgt: Codeunit "PTE DCM Management";
    begin
        MillisecondsBetweenPolls := PVSCIMSetup.DCM_UpdateHeartbeat();
        if MillisecondsBetweenPolls = 0 then
            MillisecondsBetweenPolls := 10000;

        SelectLatestVersion();
        DCMMgt.LoopDCMControllers();
        Commit();
    end;

    local procedure RescheduleTask(var PVSCIMSetup: Record "PVS CIM Setup")
    var
        JobQueueCIMDCM: Codeunit "PVS CIM Job Queue - CIM/DCM";
        TaskId: Guid;
    begin

        ClearLastError();
        TaskId := JobQueueCIMDCM.StartBackgroundTask(Codeunit::"PTE DCM Session Looper", Codeunit::"PTE DCM Error Handler", PVSCIMSetup.RecordId(), MillisecondsBetweenPolls);
        JobQueueCIMDCM.SetCreatedTask(Sessiontypeenum::DCM, TaskId, PVSCIMSetup);
    end;
}

