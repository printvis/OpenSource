table 80560 "PTE DCM Input Mask"
{
    Caption = 'DCM Input Mask';

    fields
    {
        field(10; "PTE DCM Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(20; "PTE DCM Device Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Device Code';
            TableRelation = "PVS CIM Device";
        }
        field(30; "PTE DCM Cost Centre Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Center Code';
            TableRelation = "PVS Cost Center";
        }
        field(40; "PTE DCM Input Mask"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Input Mask';
            CharAllowed = '01**??';

            trigger OnValidate()
            begin
                DecodeInputMask(1);
            end;
        }
        field(50; "PTE DCM Work Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Work Code';
            TableRelation = "PVS Work Code";
        }
        field(60; "PTE DCM Input Mask (User)"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Input Mask (Human Readable)';
            CharAllowed = '01??**,,..  ';

            trigger OnValidate()
            begin
                DecodeInputMask(2);
            end;
        }
        field(70; "PTE DCM Include Counter"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Include Counter';
        }
        field(80; "PTE DCM Device Status"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Device Status';
            OptionCaption = 'Idle,Running';
            OptionMembers = Idle,Running;
        }
        field(90; "PTE DCM Priority"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Priority';
        }
        field(1000; "PTE DCM Created By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created By';
        }
        field(1001; "PTE DCM Created Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Date';
        }
        field(1002; "PTE DCM Created Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Created Time';
        }
        field(1005; "PTE DCM Modified By"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Modified By';
        }
        field(1006; "PTE DCM Modified Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Modified Date';
        }
        field(1007; "PTE DCM Modified Time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Modified Time';
        }
    }

    keys
    {
        key(Key1; "PTE DCM Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "PTE DCM Device Code")
        {
        }
        key(Key3; "PTE DCM Cost Centre Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        MaskRec: Record "PTE DCM Input Mask";
        DeviceRec: Record "PVS CIM Device";
    begin
        TestField("PTE DCM Device Code");

        if MaskRec.FindLast() then;
        "PTE DCM Entry No." := MaskRec."PTE DCM Entry No." + 1;

        "PTE DCM Created By" := CopyStr(UserId(), 1, MaxStrLen("PTE DCM Created By"));
        "PTE DCM Created Date" := Today();
        "PTE DCM Created Time" := Time();

        if "PTE DCM Input Mask" = '' then begin
            DeviceRec.Get("PTE DCM Device Code");
            "PTE DCM Input Mask" := CopyStr(PadStr('0', DeviceRec."Switches No. Of Channels", '0'), 1, MaxStrLen("PTE DCM Input Mask"));
            DecodeInputMask(1);
        end;
    end;

    trigger OnModify()
    begin
        "PTE DCM Modified By" := CopyStr(UserId(), 1, MaxStrLen("PTE DCM Modified By"));
        "PTE DCM Modified Date" := Today();
        "PTE DCM Modified Time" := Time();

        Modify();
        UpdateDevice();
    end;

    procedure DecodeInputMask(in_type: Integer)
    var
        DeviceRec: Record "PVS CIM Device";
        FirstChar: Text[1];
        Str: Text[30];
        Text001: label 'Illegal value: %1. Valid values are 0 and 1.';
    begin
        case in_type of
            1:
                begin
                    Str := CopyStr("PTE DCM Input Mask", 1, MaxStrLen(Str));
                    "PTE DCM Input Mask (User)" := '';

                    while StrLen(Str) > 0 do begin
                        FirstChar := CopyStr(Str, 1, 1);
                        if not (FirstChar in ['0', '1', '?', '*']) then
                            Error(Text001, FirstChar);
                        "PTE DCM Input Mask (User)" += FirstChar + '.';
                        Str := CopyStr(CopyStr(Str, 2), 1, MaxStrLen(Str));
                    end;
                    "PTE DCM Input Mask (User)" := DelStr("PTE DCM Input Mask (User)", StrLen("PTE DCM Input Mask (User)"));
                end;
            2:
                begin
                    "PTE DCM Input Mask (User)" := ConvertStr("PTE DCM Input Mask (User)", ',', '.');


                    Str := CopyStr("PTE DCM Input Mask (User)", 1, MaxStrLen(Str));
                    "PTE DCM Input Mask" := '';

                    while StrLen(Str) > 0 do begin
                        FirstChar := CopyStr(Str, 1, 1);
                        if FirstChar in ['0', '1', '?', '*'] then
                            "PTE DCM Input Mask" += FirstChar;
                        Str := CopyStr(CopyStr(Str, 2), 1, MaxStrLen(Str));
                    end;
                end;
        end;

        DeviceRec.Get("PTE DCM Device Code");
        if StrLen("PTE DCM Input Mask") <> DeviceRec."Switches No. Of Channels" then
            Error('%1 = %2', DeviceRec.FieldCaption("Switches No. Of Channels"), Format(DeviceRec."Switches No. Of Channels"));
    end;

    local procedure UpdateDevice()
    var
        CostCenterRec: Record "PVS Cost Center";
        WorkCodeRec: Record "PVS Work Code";
        TempDCMWasteCode: Record "PVS Extra Work Codes" temporary;
        InputMaskRec: Record "PTE DCM Input Mask";
        ShopFloorXref: Record "PVS Shop Floor Metro/App X-Ref";
        ok: Boolean;
    begin
        CostCenterRec.SetRange("PVS CIM Device Code", "PTE DCM Device Code");
        if CostCenterRec.FindSet() then
            repeat
                TempDCMWasteCode.DeleteAll();
                InputMaskRec.SetRange("PTE DCM Device Code", "PTE DCM Device Code");
                InputMaskRec.SetFilter("PTE DCM Cost Centre Code", '%1|%2', '', CostCenterRec.Code);
                if InputMaskRec.FindSet() then
                    repeat
                        if WorkCodeRec.Get(InputMaskRec."PTE DCM Work Code") then
                            if WorkCodeRec."Extra Work Code" <> '' then begin
                                TempDCMWasteCode.Init();
                                TempDCMWasteCode.Code := WorkCodeRec."Extra Work Code";
                                if TempDCMWasteCode.Insert() then;
                            end;
                    until InputMaskRec.Next() = 0;

                ShopFloorXref.SetRange(Code, CostCenterRec.Code);
                ShopFloorXref.SetRange(Type, ShopFloorXref.Type::Waste);
                if ShopFloorXref.FindSet(true) then
                    repeat
                        if TempDCMWasteCode.Get(ShopFloorXref."Reference Code") then
                            ok := ShopFloorXref."Waste From DCM"
                        else
                            ok := not ShopFloorXref."Waste From DCM";
                        if not ok then begin
                            ShopFloorXref."Waste From DCM" := not ShopFloorXref."Waste From DCM";
                            ShopFloorXref.Modify();
                        end;
                    until ShopFloorXref.Next() = 0;
            until CostCenterRec.Next() = 0;
    end;
}

