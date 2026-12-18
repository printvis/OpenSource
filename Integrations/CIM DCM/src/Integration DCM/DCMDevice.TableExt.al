tableextension 80560 "PTE DCM Device" extends "PVS CIM Device"
{
    fields
    {
        field(80560; "PTE DCM Has Masks"; Boolean)
        {
            CalcFormula = exist("PTE DCM Input Mask" where("PTE DCM Device Code" = field(Code)));
            Caption = 'Has Masks';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    trigger OnDelete()
    var
        DCMMaskRec: Record "PTE DCM Input Mask";
        AttachedEntriesErr: Label 'This record cannot be deleted, as attached entries still exist in table %1';
    begin
        DCMMaskRec.SetRange("PTE DCM Device Code", Code);
        if DCMMaskRec.FindFirst() then
            Error(AttachedEntriesErr, DCMMaskRec.TableCaption());
    end;
}
