codeunit 80563 "PTE DCM Management"
{
    // // **************************************
    // // * Base function 1  * Reads ONE port on a specified box
    // // **************************************
    // // Purpose: This function will return a string:
    // // Example: If called like this:
    // // Res := PVS_Machine_Counter.GetCounter(BoxID,DI);
    // // Where DI = Digital Input pin no (Often a number in the range 0-15)
    // // could return this:
    // // 'OK,12300'
    // //
    // // IF an error has occurred then the returned string could look like this:
    // // 'ERROR,UNKNOWN TERMINAL NO'
    // // Res := MOXA_DLL.GetOne(BoxRec.IP,BoxRec.Port,BoxRec.Password,"in_Terminal No.");
    //
    //
    // // ***************************************
    // // * Base function 2  * reads all ports
    // // ***************************************
    // // Purpose:
    // // This function will return values for all terminals on the specified box in a string.
    // // Values for all terminals are returned - even if they are not used.
    // // Example for 16 Digital inputs, where only the 2 first (DI0 and DI1) and the last (DI15) are used:
    // // 'OK,12300,65000,0,0,0,0,0,0,0,0,0,0,0,0,0,35000'
    //
    // out_Res := MOXA_DLL.GetBox(in_MOXABox.IP,in_MOXABox.Port,in_MOXABox.Password);
    //
    // // Note:
    // MOXA Box DICh# are indexed                     0-15 (16 values)
    // The Navision variable ResponseArray is indexed 1-16 (16 values)
    // 2014-08-22 TN: The portnumber is alwaus 502


    trigger OnRun()
    begin
    end;

    var
        DCMMoxaStatus: Record "PTE DCM Moxa Status";
        WCFCommunication: Codeunit "PVS CIM JMF WCF Communication";
        GLOBAL_DCM_RawResponseStr: Text;
        GLOBAL_DCM_ResponseStr: Code[16];
        GLOBAL_Ratio_Running: Decimal;
        GLOBAL_Ratio_Setup: Decimal;
        ErrorCountDown: Integer;
        GLOBAL_DCM_Counter: Integer;
        GLOBAL_LastMoxaEntryTime: Integer;
        Text001: label 'Unable to read from DCM, or bad response from DCM. Controller: %1';
        Text010: label 'Checking devices: #1##########################';
        Text101: label 'The device %1 has an unknown controller %2';
        Text102: label 'The controller %1 is not setup as "Digital Input"';
        Text103: label 'The Controller %1 has no URL';
        Text104: label 'Counter Channel on device %1. Value out of range (0-15)';
        Text105: label 'Switches - From Channel with value %1 is out of range (0-15)';
        Text106: label 'Switches - To Channel with value %1 is out of range (0-15)';
        Text107: label 'Switches - From Channel has to be before To Channel. Device %1.';
        Text108: label 'Mask Setup Missing';
        Text109: label 'Mask length mismatch. No of Channels according to setup: %1. Mask length: %2';
        Text111: label 'Bad Port Identification: %1 Should be ''502'' for MOXA E1210 ';

    procedure LoopDCMControllers()
    var
        CostCentreRec: Record "PVS Cost Center";
        MOXAMaskRec: Record "PTE DCM Input Mask";
        TempMOXAMask: Record "PTE DCM Input Mask" temporary;
        ShopFloorMCRec: Record "PVS Shop Floor Machine Counter";
        PVSCIMSetup: Record "PVS CIM Setup";
        ControllerRec: Record "PVS CIM Controller";
        DeviceRec: Record "PVS CIM Device";
        StartDT: DateTime;
        MoxaDuration: Duration;
        ResArray: array[16] of Integer;
        Match: Boolean;
        WCFOnline: Boolean;
    begin
        PVSCIMSetup.Get();

        if ErrorCountDown > 0 then
            ErrorCountDown -= 1;

        ControllerRec.SetRange("CIM System", ControllerRec."cim system"::"Digital Input");
        if ControllerRec.FindSet() then
            repeat
                DeviceRec.SetRange("Controller Code", ControllerRec.Code);
                DeviceRec.SetRange(Closed, false);
                if DeviceRec.FindSet() then begin
                    StartDT := CurrentDatetime();
                    WCFOnline := ReadDCM(ControllerRec, ResArray);
                    MoxaDuration := CurrentDatetime() - StartDT;
                    repeat
                        // device
                        CostCentreRec.SetRange("PVS CIM Device Code", DeviceRec.Code);
                        CostCentreRec.SetRange("Machine Counter Activated", true);
                        if CostCentreRec.FindSet() then
                            repeat
                                // costcenter

                                if WCFOnline then
                                    PrepareResponseStr(ControllerRec, DeviceRec, CostCentreRec, ResArray);
                                // **********
                                // * Update() the machine counter rec *
                                // **********

                                if ShopFloorMCRec.Get(CostCentreRec.Code) then
                                    if ShopFloorMCRec.Active then begin
                                        if WCFOnline then begin
                                            // Update() Counter
                                            ShopFloorMCRec.Counter := GLOBAL_DCM_Counter; // Ex: 1387
                                            ShopFloorMCRec."Last Counter Time" := CurrentDatetime();
                                            ShopFloorMCRec."Last Network Timing" := MoxaDuration;
                                            ShopFloorMCRec."Ratio Threshold" := GLOBAL_Ratio_Setup;
                                            ShopFloorMCRec."Current Speed" := GLOBAL_Ratio_Running;

                                            // Update() last workcode + maskentryno

                                            if DeviceRec."Enable Switches" then begin
                                                // Use wildcards
                                                TempMOXAMask.DeleteAll();
                                                TempMOXAMask."PTE DCM Input Mask" := GLOBAL_DCM_ResponseStr;
                                                TempMOXAMask.Insert();

                                                MOXAMaskRec.SetCurrentkey("PTE DCM Device Code", "PTE DCM Priority", "PTE DCM Input Mask");
                                                MOXAMaskRec.SetRange("PTE DCM Device Code", DeviceRec.Code);
                                                MOXAMaskRec.SetFilter("PTE DCM Cost Centre Code", '%1|%2', '', CostCentreRec.Code);
                                                Match := false;
                                                if MOXAMaskRec.FindSet() then
                                                    repeat
                                                        TempMOXAMask.SetFilter("PTE DCM Input Mask", ConvertStr(MOXAMaskRec."PTE DCM Input Mask", '*', '?'));
                                                        if not TempMOXAMask.IsEmpty() then begin
                                                            Match := true;
                                                            ShopFloorMCRec."Last Input Mask Work Code" := MOXAMaskRec."PTE DCM Work Code";
                                                            ShopFloorMCRec."Last Input Mask Entry" := MOXAMaskRec."PTE DCM Entry No.";
                                                        end;
                                                    until (MOXAMaskRec.Next() = 0) or Match;
                                            end;
                                        end;
                                        ShopFloorMCRec."WCF Service Offline" := not WCFOnline;

                                        // Save it...
                                        ShopFloorMCRec.Modify(true);
                                    end;

                            until CostCentreRec.Next() = 0;

                    until DeviceRec.Next() = 0;
                    if not WCFOnline then
                        RaiseError(StrSubstNo(Text001, ControllerRec.Code)); // Unable to read DCM, or bad response.
                end;
            until ControllerRec.Next() = 0;

    end;

    procedure ReadDCM(var in_controllerRec: Record "PVS CIM Controller"; var in_ResArray: array[16] of Integer): Boolean
    var
        DCMMoxaEntry: Record "PTE DCM Moxa Entry";
        CIMSetup: Record "PVS CIM Setup";
        ResultStr: Text[250];
        WorkStr: Text[250];
        I: Integer;
        PortInt: Integer;
        T: Integer;
    begin
        if CIMSetup.Get() then;
        Clear(in_ResArray);
        GLOBAL_DCM_RawResponseStr := '';

        if not Evaluate(PortInt, in_controllerRec.Port) then
            exit(false);

        // *********************************
        // * Read the MOXA box ex: 'OK,1384,1,0,1,0,0,0,0,0,0,0,0,0,0,0,0'
        // *********************************
        if CIMSetup."Disable Scheduler in External" then begin
            if not ReadMOXA(in_controllerRec."Target URL", PortInt, '', GLOBAL_DCM_RawResponseStr) then
                exit(false);
        end else begin
            DCMMoxaEntry.SetRange("PTE DCM CIM Controller Code", in_controllerRec.Code);
            if not DCMMoxaEntry.FindLast() then
                exit;
            GLOBAL_DCM_RawResponseStr := DCMMoxaEntry."PTE DCM Data String";
            GLOBAL_LastMoxaEntryTime := DT2Time(DCMMoxaEntry."PTE DCM DateTime (Added)") - 000000T;
            //GLOBAL_LastMoxaEntryTime := DCMMoxaEntry."Time Milliseconds";
        end;

        // *********************************
        // * Put the string into an array Ex: Res[1] = 1384, Res[2] = 1 etc
        // *********************************
        WorkStr := CopyStr(GLOBAL_DCM_RawResponseStr, 1, MaxStrLen(WorkStr));

        I := StrPos(WorkStr, ',');
        ResultStr := CopyStr(CopyStr(WorkStr, 1, I - 1), 1, MaxStrLen(ResultStr));
        if ResultStr <> 'OK' then
            exit(false);

        WorkStr := CopyStr(CopyStr(WorkStr, I + 1), 1, MaxStrLen(WorkStr));
        for T := 1 to 16 do begin  // 16 values left in the string
            I := StrPos(WorkStr, ',');
            if I > 20 then
                exit(false);
            if I > 0 then begin
                if not Evaluate(in_ResArray[T], CopyStr(WorkStr, 1, I - 1)) then
                    exit(false);
                WorkStr := CopyStr(CopyStr(WorkStr, I + 1), 1, MaxStrLen(WorkStr))
            end else begin
                if not Evaluate(in_ResArray[T], WorkStr) then
                    exit(false);
                WorkStr := '';
            end;
        end;

        exit(true);
    end;

    procedure PrepareResponseStr(var in_controllerRec: Record "PVS CIM Controller"; var in_deviceRec: Record "PVS CIM Device"; var in_CostCentreRec: Record "PVS Cost Center"; var in_ResArray: array[16] of Integer): Boolean
    var
        ResponseStr: Text;
        RunningValue: Code[1];
        ArrNo: Integer;
        CounterPosInResponseStr: Integer;
        SwitchNo: Integer;
        T: Integer;
        IsRunning: Boolean;
    begin
        // *********************************
        // * Identify the counter value and make it Globally available
        // *********************************

        GLOBAL_DCM_Counter := in_ResArray[in_deviceRec."Counter Channel" + 1];

        // ->
        // TEST ONLY
        // TestValue += 1;
        //  GLOBAL_DCM_Counter += TestValue;
        // <-

        GLOBAL_DCM_ResponseStr := '';

        if not in_deviceRec."Enable Switches" then begin
            GetIsRunning(in_CostCentreRec, GLOBAL_DCM_Counter);
            exit(true);
        end;

        // *********************************
        // * Assemble the result mask and make it globally available ex: '1101'
        // *********************************
        if in_deviceRec."Switches Channels" <> '' then
            // use comma string
            for T := 1 to in_deviceRec."Switches No. Of Channels" do begin
                Evaluate(SwitchNo, SelectStr(T, in_deviceRec."Switches Channels"));
                if SwitchNo = in_deviceRec."Counter Channel" then begin
                    if GetIsRunning(in_CostCentreRec, GLOBAL_DCM_Counter) then
                        ResponseStr += '1'
                    else
                        ResponseStr += '0';
                end else begin
                    ArrNo := SwitchNo + 1;
                    if in_ResArray[ArrNo] = 0 then
                        ResponseStr += '0'
                    else
                        if in_ResArray[ArrNo] = 1 then
                            ResponseStr += '1'
                        else begin
                            if ReadCounterAsSwitch(in_ResArray[ArrNo], SwitchNo, in_CostCentreRec) then
                                ResponseStr += '1'
                            else
                                ResponseStr += '0';
                        end;
                end;
            end
        else begin
            for T := in_deviceRec."Switches From Channel" to in_deviceRec."Switches To Channel" do
                if in_ResArray[T + 1] = 0 then
                    ResponseStr := ResponseStr + '0'
                else
                    if in_ResArray[T + 1] = 1 then
                        ResponseStr := ResponseStr + '1'
                    else begin
                        if ReadCounterAsSwitch(in_ResArray[T + 1], T, in_CostCentreRec) then
                            ResponseStr += '1'
                        else
                            ResponseStr += '0';
                    end;

            // Is counter INSIDE the response str? The counter will then be part of the response string, represented by a '1' or a '0'
            // If counter is running, place a '1', if it is not running then place a '0', in the response string
            if (in_deviceRec."Counter Channel" >= in_deviceRec."Switches From Channel") and (in_deviceRec."Counter Channel" <= in_deviceRec."Switches To Channel") then begin
                CounterPosInResponseStr := (in_deviceRec."Counter Channel" - in_deviceRec."Switches From Channel") + 1;

                IsRunning := GetIsRunning(in_CostCentreRec, GLOBAL_DCM_Counter);
                // herher
                if IsRunning then
                    RunningValue := '1'
                else
                    RunningValue := '0';

                ResponseStr := DelStr(ResponseStr, CounterPosInResponseStr, 1);
                ResponseStr := InsStr(ResponseStr, RunningValue, CounterPosInResponseStr);
            end;
        end;

        GLOBAL_DCM_ResponseStr := CopyStr(ResponseStr, 1, MaxStrlen(GLOBAL_DCM_ResponseStr));

        exit(true);
    end;

    procedure ReadCounterAsSwitch(in_Counter: integer; in_Channel: integer; var in_CostCenterRec: Record "PVS Cost Center"): Boolean
    var
        Switch_CostCenter: Record "PVS Cost Center";
    begin
        if in_Counter < 1 then
            exit(false);
        if in_Counter = 1 then
            exit(true);

        // use counter as switch
        Switch_CostCenter := in_CostCenterRec;
        Switch_CostCenter.Code := CopyStr(StrSubstNo('%1@%2', in_Channel, Switch_CostCenter.Code), 1, 20);
        exit(GetIsRunning(Switch_CostCenter, in_Counter));
    end;


    local procedure GetIsRunning(var in_CostCentreRec: Record "PVS Cost Center"; in_Counter: Integer): Boolean
    var
        RunningSpeed: Decimal;
        Treshold: Decimal;
        NOW_Time: Integer;
    begin
        // -- TempBuf.PK2_Code1 := CostCenter!
        // -- TempBuf.Integer1 := Time!
        // -- TempBuf.Integer2 := Qty!

        GLOBAL_Ratio_Running := 0;
        GLOBAL_Ratio_Setup := 0;

        NOW_Time := Time() - 000000T; // Convert to ms


        // Check for bad setup
        if (in_CostCentreRec."PVS Running Ratio Qty." = 0) or (in_CostCentreRec."PVS Running Ratio Seconds" = 0) then
            exit(false);

        Treshold := in_CostCentreRec."PVS Running Ratio Qty." / (in_CostCentreRec."PVS Running Ratio Seconds");

        GLOBAL_Ratio_Setup := Treshold;

        if DCMMoxaStatus.Get(in_CostCentreRec.Code) then begin


            //if last entry is older then 60 sec in the moxa entry table, then its stopped.
            if GLOBAL_LastMoxaEntryTime <> 0 then begin
                if NOW_Time - GLOBAL_LastMoxaEntryTime > 60 * 1000 then begin
                    GLOBAL_Ratio_Running := 0;
                    if (DCMMoxaStatus."PTE DCM Now Time" <> GLOBAL_LastMoxaEntryTime) or (DCMMoxaStatus."PTE DCM Counter" <> in_Counter) or DCMMoxaStatus."PTE DCM Running" then begin
                        DCMMoxaStatus."PTE DCM Now Time" := GLOBAL_LastMoxaEntryTime;
                        DCMMoxaStatus."PTE DCM Counter" := in_Counter;
                        DCMMoxaStatus."PTE DCM Running" := false; // Are we running?
                        DCMMoxaStatus.Modify();
                    end;
                    exit(false);
                end;
                NOW_Time := GLOBAL_LastMoxaEntryTime;   //use last REAL time instead
            end;

            if DCMMoxaStatus."PTE DCM Now Time" > NOW_Time then begin // Found one but we passed midnight
                DCMMoxaStatus."PTE DCM Now Time" := NOW_Time;
                DCMMoxaStatus."PTE DCM Counter" := in_Counter;
                DCMMoxaStatus.Modify();

                exit(DCMMoxaStatus."PTE DCM Running");  // Just return the previous value
            end else begin // Found one!
                if (NOW_Time - DCMMoxaStatus."PTE DCM Now Time") > 0 then begin
                    RunningSpeed := ((in_Counter - DCMMoxaStatus."PTE DCM Counter") / (NOW_Time - DCMMoxaStatus."PTE DCM Now Time")) * 1000;

                    GLOBAL_Ratio_Running := RunningSpeed * 3600;

                    DCMMoxaStatus."PTE DCM Now Time" := NOW_Time;
                    DCMMoxaStatus."PTE DCM Counter" := in_Counter;
                    DCMMoxaStatus."PTE DCM Running Speed" := GLOBAL_Ratio_Running;
                    DCMMoxaStatus."PTE DCM Running" := RunningSpeed >= Treshold; // Are we running?
                    DCMMoxaStatus.Modify();
                    exit(DCMMoxaStatus."PTE DCM Running");
                end else
                    exit(DCMMoxaStatus."PTE DCM Running");
            end;
        end else begin // First Time for that costcenter
            DCMMoxaStatus."PTE DCM Cost Center Code" := in_CostCentreRec.Code;
            DCMMoxaStatus."PTE DCM Now Time" := NOW_Time;
            DCMMoxaStatus."PTE DCM Counter" := in_Counter;
            DCMMoxaStatus.Insert();
            exit(false); // first time means it is not yet running yet.
        end;
    end;

    procedure ReadMOXA(in_IP: Text; in_Port: Integer; in_PW: Text; var out_Res: Text): Boolean
    begin
        exit(WCFCommunication.MAIN_MOXA_GetBox(in_IP, in_Port, in_PW, 0, out_Res));
    end;

    procedure RaiseError(in_ErrTxt: Text)
    begin
        // Write to eventlog
        if ErrorCountDown <= 0 then begin
            Message(in_ErrTxt);
            ErrorCountDown := 60 * 5; // Only one err pr 300 cycles please, to not flood the log
        end;
    end;

    procedure IsDCMDevice(in_DeviceRec: Record "PVS CIM Device"): Boolean
    var
        CIMControllerRec: Record "PVS CIM Controller";
        IsHandled: Boolean;
        IsDcm: Boolean;
    begin
        OnBeforeIsDCMDevice(in_DeviceRec, IsDcm, IsHandled);
        if IsHandled then
            exit(IsDcm);

        if not CIMControllerRec.Get(in_DeviceRec."Controller Code") then
            exit(false);

        if not (CIMControllerRec."CIM System" = CIMControllerRec."CIM System"::"Digital Input") then
            exit(false);

        exit(true);
    end;

    procedure CheckSetup_AllDCMDevice()
    var
        ControllerRec: Record "PVS CIM Controller";
        DeviceRec: Record "PVS CIM Device";
        d: Dialog;
    begin
        d.Open(Text010);

        ControllerRec.SetRange("CIM System", ControllerRec."cim system"::"Digital Input");
        if ControllerRec.FindSet() then begin
            repeat
                DeviceRec.SetRange(Closed, false);
                DeviceRec.SetRange("Controller Code", ControllerRec.Code);
                if DeviceRec.FindSet() then
                    repeat
                        d.Update(1, DeviceRec.Code + ' ' + DeviceRec.Name);
                        CheckSetup_OneDCMDevice(DeviceRec);
                    until DeviceRec.Next() = 0;

            until ControllerRec.Next() = 0;
            d.Update(1, 'Ok');
            Sleep(500);
        end;
        d.Close();
    end;

    procedure CheckSetup_OneDCMDevice(in_DeviceRec: Record "PVS CIM Device")
    var
        CIMMaskRec: Record "PTE DCM Input Mask";
        PVSCIMSetup: Record "PVS CIM Setup";
        CIMControllerRec: Record "PVS CIM Controller";
        CC: Integer;
        FC: Integer;
        IntVar: Integer;
        NC: Integer;
        TC: Integer;
    begin
        // // CLEAR(ErrorText);
        // PVSCIMSetup.Get();

        // CC := in_DeviceRec."Counter Channel";
        // FC := in_DeviceRec."Switches From Channel";
        // TC := in_DeviceRec."Switches To Channel";
        // NC := in_DeviceRec."Switches To Channel" - in_DeviceRec."Switches From Channel" + 1;

        // if not CIMControllerRec.Get(in_DeviceRec."Controller Code") then
        //     Error(Text101, in_DeviceRec.Code, in_DeviceRec."Controller Code");

        // if not (CIMControllerRec."CIM System" = CIMControllerRec."cim system"::"Digital Input") then
        //     Error(Text102, CIMControllerRec.Code);

        // if CIMControllerRec."Target URL" = '' then
        //     Error(Text103, CIMControllerRec.Code);

        // if (CC < 0) or (CC > 15) then
        //     Error(Text104, in_DeviceRec.Code);

        // in_DeviceRec.CalcFields("Has Masks");
        // if in_DeviceRec."Enable Switches" then begin
        //     if (FC < 0) or (FC > 15) then
        //         Error(Text105, FC);

        //     if (TC < 0) or (TC > 15) then
        //         Error(Text106, TC);

        //     if FC > TC then
        //         Error(Text107, in_DeviceRec.Code);

        //     if in_DeviceRec."Has Masks" then begin // Advanced mode

        //         CIMMaskRec.SetRange("Device Code", in_DeviceRec.Code);
        //         CIMMaskRec.FindSet(); // at least one rec must be present or "Has Masks" would be false
        //         repeat
        //             if StrLen(CIMMaskRec."Input Mask") <> NC then
        //                 Error(Text109, NC, CIMMaskRec."Input Mask");
        //         until CIMMaskRec.Next() = 0;

        //     end else
        //         Error(Text108);
        // end;

        // if not Evaluate(IntVar, CIMControllerRec.Port) then
        //     Error(Text111, CIMControllerRec.Port);

        // if not (IntVar = 502) then
        //     Error(Text111, CIMControllerRec.Port);
    end;

    procedure GetTestReadingFromDCMDevice(in_DeviceRec: Record "PVS CIM Device"; var out_DCMReading: Text)
    var
        ControllerRec: Record "PVS CIM Controller";
    begin
        CheckSetup_OneDCMDevice(in_DeviceRec);
        ControllerRec.Get(in_DeviceRec."Controller Code");
        GetTestReadingFromDCMControlle(ControllerRec, out_DCMReading);
    end;

    procedure GetTestReadingFromDCMControlle(in_ControllerRec: Record "PVS CIM Controller"; var out_DCMReading: Text)
    var
        PortInt: Integer;
    begin
        in_ControllerRec.TestField(Port);
        Evaluate(PortInt, in_ControllerRec.Port);
        ReadMOXA(in_ControllerRec."Target URL", PortInt, '', out_DCMReading);
    end;

    procedure GetVersion() ret_Response: Text
    begin
        WCFCommunication.MAIN_MOXA_GetVersion(ret_Response);
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeIsDCMDevice(in_DeviceRec: Record "PVS CIM Device"; var IsDcm: Boolean; var IsHandled: Boolean)
    begin
    end;
}
