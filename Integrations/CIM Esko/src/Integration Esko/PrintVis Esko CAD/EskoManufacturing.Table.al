Table 80580 "PTE Esko Manufacturing"
{
    Caption = 'Esko Manufacturing';

    fields
    {
        field(1; "PTE Esko Mfg. Sheet No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturing No.';
        }
        field(2; "PTE Esko Mfg. File Path"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Mfg File Path';
        }
        field(3; "PTE Esko Mfg. File Name"; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Mfg File Name';
        }
        field(10; "PTE Esko Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(20; "PTE Esko Imposition Picture"; Blob)
        {
            DataClassification = CustomerContent;
            Caption = 'Imposition Picture';
        }
        field(21; "PTE Esko Sheet Width"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sheet Width';
            DecimalPlaces = 6 : 6;
        }
        field(22; "PTE Esko Sheet Length"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Sheet Length';
            DecimalPlaces = 6 : 6;
        }
        field(23; "PTE Esko Artios Board Code"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Artios Board Code';
        }
        field(24; "PTE Esko Artios Printing Press"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Artios Printing Press';
        }
        field(25; "PTE Esko Artios Die Press"; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Artios Die Press';
        }
        field(26; "PTE Esko Grain Direction"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Grain Direction';
            OptionCaption = 'Vertical,Horizontal';
            OptionMembers = Vertical,Horizontal;
        }
#if not CLEAN31
        field(30; "PTE Esko PrintVis Board No."; Code[20])
        {
            CalcFormula = lookup("PVS Board Specifications"."No." where("Board Code" = field("PTE Esko Artios Board Code")));
            Caption = 'PrintVis Board No.';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteReason = 'Not used anymore';
#if CLEAN30
            ObsoleteState = Removed;
            ObsoleteTag = '30.0';
#else
            ObsoleteState = Pending;
            ObsoleteTag = '19.0';
#endif
        }
#endif
        // field(31; "No. Of CAD Specs"; Integer)
        // {
        //     CalcFormula = count ("PVS Esko Mfg/CAD Spec Xref" where("Mfg Sheet No." = field("Mfg. Sheet No.")));
        //     Caption = 'No. of CAD Specifications';
        //     Editable = false;
        //     FieldClass = FlowField;
        // }
        field(40; "PTE Esko Paper Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Paper Item No.';
            TableRelation = Item."No." where("PVS Item Type" = const(Paper));
        }
        field(41; "PTE Esko Plate Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Plate Item No.';
            TableRelation = Item."No." where("PVS Item Type" = const(Plates));
        }
        field(50; "PTE Esko Plate Width"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plate Width';
        }
        field(51; "PTE Esko Plate Length"; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Plate Length';
        }
    }

    keys
    {
        key(Key1; "PTE Esko Mfg. Sheet No.")
        {
            Clustered = true;
        }
        key(Key2; "PTE Esko Mfg. File Name")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
    begin
        Init_Mfg_Sheet_No_Series("PTE Esko Mfg. Sheet No.", 0D);
    end;

    local procedure Init_Mfg_Sheet_No_Series(var DocumentNo: Code[20]; Date_in: Date)
    var
        EskoSetup: Record "PTE Esko Setup";
        NoSeries: Codeunit "No. Series";
        NoSeriesCode: Code[20];
    begin
        if DocumentNo = '' then begin
            if not EskoSetup.Get() then
                Error('Can not find Esko Setup');

            EskoSetup.TestField("PTE Esko No. Series Mfg. Sheet");

            NoSeriesCode := EskoSetup."PTE Esko No. Series Mfg. Sheet";
            if NoSeries.AreRelated(EskoSetup."PTE Esko No. Series Mfg. Sheet", EskoSetup."PTE Esko No. Series Mfg. Sheet") then
                NoSeriesCode := EskoSetup."PTE Esko No. Series Mfg. Sheet";
            DocumentNo := NoSeries.GetNextNo(NoSeriesCode, Date_in);
        end;
    end;
}

