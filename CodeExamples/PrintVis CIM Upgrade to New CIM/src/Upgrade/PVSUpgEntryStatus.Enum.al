enum 80681 "PVS Upg Entry Status"
{
    value(0; Success)
    {
        Caption = 'Success';
    }
    value(1; Partial)
    {
        Caption = 'Completed with skipped fields';
    }
    value(2; Skipped)
    {
        Caption = 'Skipped';
    }
    value(3; Failed)
    {
        Caption = 'Failed';
    }
    value(4; NotRun)
    {
        Caption = 'Not run';
    }
}
