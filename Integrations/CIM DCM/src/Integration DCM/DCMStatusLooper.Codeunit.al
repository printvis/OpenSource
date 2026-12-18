codeunit 80562 "PTE DCM Status Looper"

{
    trigger OnRun()
    begin
        CheckCIMJobQueue();
    end;

    local procedure CheckCIMJobQueue()
    var
        JobQueueEntry: Record "Job Queue Entry";
        CIMSetup: Record "PVS CIM Setup";
    begin
        if not CIMSetup.FindFirst() then
            exit;

        if CIMSetup."CIM Queue Blocked" and CIMSetup."DCM Queue Blocked" then
            exit;

        JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."object type to run"::Codeunit);
        JobQueueEntry.SetRange("Object ID to Run", Codeunit::"PVS CIM Job Queue - CIM/DCM");
        JobQueueEntry.SetRange(Status, JobQueueEntry.Status::Error);
        if JobQueueEntry.IsEmpty() then
            exit;

        if JobQueueEntry.FindSet() then
            repeat
                JobQueueEntry.SetStatus(JobQueueEntry.Status::Ready);
                JobQueueEntry.Modify(false);
            until JobQueueEntry.Next() = 0;
    end;
}
