tableextension 80584 "PTE Esko Setup Ext" extends "PVS CIM Setup"
{
    fields
    {
        field(80580; "PTE Esko Integration Active"; Boolean)
        {
            Caption = 'Esko JDF Integration Active';
            DataClassification = CustomerContent;
        }
    }

    procedure "PTEEskoIsJDFIntegrationActive"(): Boolean
    begin
        exit("PTE Esko Integration Active");
    end;
}