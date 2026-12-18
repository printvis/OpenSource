Tableextension 80581 "PTE Esko Cost Center Config" extends "PVS Cost Center Configuration"
{
    fields
    {
        field(80580; "PTE Esko Press Brand"; Enum "PTE Esko Press Brand")
        {
            CalcFormula = lookup("PVS Cost Center"."PTE Esko Press Brand" where(Code = field("Cost Center Code")));
            Caption = 'Esko Press Brand';
            Editable = false;
            FieldClass = FlowField;
        }
        field(80581; "PTE Esko Ink Set"; enum "PTE Esko Ink Set")
        {
            DataClassification = CustomerContent;
            Caption = 'Esko Ink Set';
        }
        field(80582; "PTE Esko Print Process"; Enum "PTE Esko Print Process")
        {
            CalcFormula = lookup("PVS Cost Center"."PTE Esko Print Process" where(Code = field("Cost Center Code")));
            Caption = 'Esko Print Process';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}