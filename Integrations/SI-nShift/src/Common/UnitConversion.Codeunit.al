namespace PrintVis.OpenSource.NShift.Common;

codeunit 80533 "SINS Unit Conversion"
{
    Access = Internal;

    var
        PVSOption: Codeunit "PVS Option";

    procedure ToKg(in_Weight: Decimal): Decimal
    begin
        if this.PVSOption.IsImperial() then
            exit(in_Weight * 0.45359237);
        exit(in_Weight);
    end;

    procedure ToCm(in_Length: Decimal): Decimal
    begin
        if this.PVSOption.IsImperial() then
            exit(in_Length * 2.54);
        exit(in_Length);
    end;
}
