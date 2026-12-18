table 80678 "PVS Upg Partner Responses"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
        }
        field(2; SenderID; Text[100])
        {
        }
        field(3; "Device Code"; Code[20])
        {
        }
        field(4; "Controller Code"; Code[20])
        {
        }
        field(5; DeviceID; Text[200])
        {
        }
        field(6; "Event TimeStamp"; DateTime)
        {
        }
        field(7; "JobPhase JobID"; Text[50])
        {
        }
        field(8; "JobPhase JobPartID"; Text[50])
        {
        }
        field(9; "Event System"; Option)
        {
            OptionMembers = "JDF/JMF","JDF Intent",CP2000,DCM,AutoCount;
        }
        field(10; "PVS ID"; Integer)
        {
        }
        field(11; Job; Integer)
        {
        }
        field(12; "Plan ID"; Integer)
        {
        }
        field(13; "Job Item No."; Integer)
        {
        }
        field(14; "Job Item Entry No."; Integer)
        {
        }
        field(15; "Process ID"; Integer)
        {
        }
        field(18; "Device TotalProductionCounter"; Integer)
        {
        }
        field(19; ID; Text[100])
        {
        }
        field(20; "Device Status Text"; Text[100])
        {
        }
        field(21; "Device StatusDetails Text"; Text[100])
        {
        }
        field(22; "JobPhase Status Text"; Text[100])
        {
        }
        field(23; "JobPhase StatusDetails Text"; Text[100])
        {
        }
        field(24; "JobPhase Amount"; Decimal)
        {
        }
        field(25; "JobPhase Waste"; Decimal)
        {
        }
        field(26; JobPhaseCounter; Decimal)
        {
        }
        field(27; "Sheet ID"; Integer)
        {
        }
        field(30; "JobPhase Included"; Boolean)
        {
        }
        field(40; EmployeeID; Code[20])
        {
        }
        field(41; "JobPhase PercentCompleted"; Decimal)
        {
        }
        field(42; "JobPhase RestTime"; Decimal)
        {
        }
        field(43; "JobPhase Speed"; Decimal)
        {
        }
        field(44; "JobPhase Start DateTime"; DateTime)
        {
        }
        field(45; "JobPhase PhaseAmount"; Decimal)
        {
        }
        field(46; "JobPhase TotalAmount"; Decimal)
        {
        }
        field(47; "Device OperationMode"; Integer)
        {
        }
        field(48; "Device Condition"; Integer)
        {
        }
        field(49; "JobPhase End DateTime"; DateTime)
        {
        }
        field(50; "Costing Type"; Option)
        {
            OptionMembers = Time,Materials;
        }
        field(51; "Cost Center Code"; Code[20])
        {
        }
        field(52; "Order No."; Code[20])
        {
        }
        field(53; "Item No."; Code[20])
        {
        }
        field(54; "Event Comment"; Text[250])
        {
        }
        field(55; "Work Code"; Code[20])
        {
        }
        field(56; "Event Text"; Code[250])
        {
        }
        field(60; "Resource Actual Amount"; Decimal)
        {
        }
        field(61; "Resource Amount"; Decimal)
        {
        }
        field(62; "Resource AvailableAmount"; Decimal)
        {
        }
        field(63; "Resource Level"; Integer)
        {
        }
        field(64; "Resource Location"; Text[100])
        {
        }
        field(65; "Resource ModuleID"; Text[100])
        {
        }
        field(66; "Resource ModuleIndex"; Text[100])
        {
        }
        field(67; "Resource ResourceName"; Text[100])
        {
        }
        field(68; "Resource ProcessUsage"; Text[100])
        {
        }
        field(69; "Resource ProductID"; Text[50])
        {
        }
        field(70; "Resource Status"; Integer)
        {
        }
        field(71; "Resource Unit"; Text[30])
        {
        }
        field(72; CostCenterID; Text[30])
        {
        }
        field(73; CostCenterName; Text[100])
        {
        }
        field(80; QueueEntryID; Code[100])
        {
        }
        field(81; "ReturnQueueEntry Aborted"; Text[100])
        {
        }
        field(82; "ReturnQueueEntry Completed"; Text[100])
        {
        }
        field(83; "ReturnQueueEntry Priority"; Integer)
        {
        }
        field(84; "ReturnQueueEntry URL"; Text[150])
        {
        }
        field(98; "Device JMFURL"; Text[150])
        {
        }
        field(99; "File BLOB"; Blob)
        {
        }
        field(100; "DateTime Received"; DateTime)
        {
        }
        field(101; "File Name"; Text[250])
        {
        }
        field(102; "Response Type"; Option)
        {
            OptionMembers = " ",Status,Resource,Notification,Occupation;
        }
        field(103; "Response Sub Type"; Option)
        {
            OptionMembers = " ",DeviceStatus,JobPhase,Resource,Employee,ReturnQueueEntry;
        }
        field(200; "PVS Status"; Option)
        {
            OptionMembers = New,Processed,Error;
        }
        field(201; "Posted To Journal"; Code[20])
        {
        }
        field(202; "Posted DateTime"; DateTime)
        {
        }
        field(203; "Error Text"; Text[250])
        {
        }
        field(204; "Message Status"; Option)
        {
            OptionMembers = " ",WithControllerInfoOnly,WithDeviceInfo,WithControllerDeviceFromEstimate;
        }
        field(210; "File Date"; Date)
        {
        }
        field(211; "File Time"; Time)
        {
        }
        field(212; "File Size"; Integer)
        {
        }
        field(300; "Device Type"; Text[50])
        {
        }
        field(301; "Device Manufacturer"; Text[30])
        {
        }
        field(400; EmployeeShift; Text[20])
        {
        }
        field(401; EmployeeCostCenterID; Text[20])
        {
        }
        field(402; EmployeeCostCenterName; Text[50])
        {
        }
        field(403; EmployeeFirstName; Text[30])
        {
        }
        field(404; EmployeeFamilyName; Text[30])
        {
        }
        field(405; EmployeeRoleApprentice; Boolean)
        {
        }
        field(406; EmployeeRoleAssistant; Boolean)
        {
        }
        field(407; EmployeeRoleCraftsman; Boolean)
        {
        }
        field(408; EmployeeRoleCSR; Boolean)
        {
        }
        field(409; EmployeeRoleManager; Boolean)
        {
        }
        field(410; EmployeeRoleMaster; Boolean)
        {
        }
        field(411; EmployeeRoleOperator; Boolean)
        {
        }
        field(412; EmployeeRoleShiftLeader; Boolean)
        {
        }
        field(413; EmployeeRoleStandBy; Boolean)
        {
        }
        field(601; "Body Parts In Transit"; Boolean)
        {
        }
        field(602; "Original JMF File"; Blob)
        {
        }
        field(700; "Device Status Text Backup"; Text[100])
        {
        }
        field(701; "Device StatusDetails Text Back"; Text[100])
        {
        }
        field(703; "Device Status Activity Backup"; Text[100])
        {
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }
}
