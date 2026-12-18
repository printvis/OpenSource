codeunit 80561 "PTE DCM Error Handler"
{
    TableNo = "PVS CIM Setup";

    trigger OnRun()
    begin
        JobQueueCIMDCM.SetErrorLog(Sessiontypeenum::Generic, GetLastErrorText(), Severityenum::Error, Codeunit::"PVS CIM Job Queue - CIM/DCM");
    end;

    var
        JobQueueCIMDCM: Codeunit "PVS CIM Job Queue - CIM/DCM";
        SessionTypeEnum: Option DCM,CIM,Generic;
        SeverityEnum: Option Information,Warning,Error;
}

