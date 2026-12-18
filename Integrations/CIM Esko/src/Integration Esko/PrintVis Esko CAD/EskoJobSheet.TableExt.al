Tableextension 80580 "PTE Esko Job Sheet" extends "PVS Job Sheet"
{
    fields
    {
        field(80580; "PTE Esko Mfg. Sheet No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Manufacturing No.';
            TableRelation = "PTE Esko Manufacturing"."PTE Esko Mfg. Sheet No.";

            trigger OnValidate()
            var
                ItemRec: Record Item;
                CadSheetRec: Record "PTE Esko Manufacturing";
                // CadSheetXrefRec: Record "PVS Esko Mfg/CAD Spec Xref";
                // JobItemRec: Record "PVS Job Item";
                // FilterMgt: Codeunit "PVS Table Filters";
                // Text002Lbl: label 'Job Item %1 with CAD Specification No. %2 does not exist on CAD Sheet %3';
                Text003Lbl: label 'CAD Sheet Size is larger then the currently selected Paper Item. Please first change / remove the Paper Item';
            begin
                if "PTE Esko Mfg. Sheet No." = '' then
                    exit;

                CadSheetRec.Get("PTE Esko Mfg. Sheet No.");
                //     if GuiAllowed() then begin
                //         FilterMgt.SELECT_JobItems2SheetID(JobItemRec, "Sheet ID", false);
                //         JobItemRec.SetFilter("CAD Spec. No.", '<>%1', '');
                //         if JobItemRec.FindSet() then begin
                //             CadSheetXrefRec.SetRange("Mfg Sheet No.", "PVS Mfg. Sheet No.");
                //             repeat
                //                 CadSheetXrefRec.SetRange("CAD No.", JobItemRec."CAD Spec. No.");
                //                 if CadSheetXrefRec.IsEmpty() then
                //                     Error(Text002, JobItemRec."Job Item No.", JobItemRec."CAD Spec. No.", "PVS Mfg. Sheet No.");
                //             until JobItemRec.Next() = 0;
                //         end;
                //     end;
                if ((CadSheetRec."PTE Esko Grain Direction" = CadSheetRec."PTE Esko Grain Direction"::Vertical) and ((CadSheetRec."PTE Esko Sheet Width" > "Full Sheet Format 1") or (CadSheetRec."PTE Esko Sheet Length" > "Full Sheet Format 2"))) or
                   ((CadSheetRec."PTE Esko Grain Direction" = CadSheetRec."PTE Esko Grain Direction"::Horizontal) and ((CadSheetRec."PTE Esko Sheet Length" > "Full Sheet Format 1") or (CadSheetRec."PTE Esko Sheet Width" > "Full Sheet Format 2")))
                then
                    if CadSheetRec."PTE Esko Paper Item No." <> '' then
                        Validate("Paper Item No.", CadSheetRec."PTE Esko Paper Item No.")
                    else begin
#if not CLEAN30 
#pragma warning disable AL0432

                        if "Paper Item No." = '' then
                            Validate("Paper Item No.", CadSheetRec."PTE Esko PrintVis Board No.");
#pragma warning restore AL0432
#endif
                        if not ItemRec.Get("Paper Item No.") then
                            Clear(ItemRec);
                        if ItemRec."PVS Format 1" * ItemRec."PVS Format 2" = 0 then begin
                            "Full Sheet Format 1" := CadSheetRec."PTE Esko Sheet Width";
                            Validate("Full Sheet Format 2", CadSheetRec."PTE Esko Sheet Length");
                        end else
                            Error(Text003Lbl);
                    end;

                // FilterMgt.SELECT_JobItems2SheetID(JobItemRec, "Sheet ID", false);
                // JobItemRec.SetFilter("CAD Spec. No.", '<>%1', '');
                // if JobItemRec.FindSet(true) then
                //     repeat
                //         JobItemRec.Set_GlobalCadSheetNo("PVS Mfg. Sheet No.");
                //         JobItemRec.Validate("CAD Spec. No.");
                //         JobItemRec.Modify();
                //     until JobItemRec.Next() = 0;
            end;
        }

    }
}
