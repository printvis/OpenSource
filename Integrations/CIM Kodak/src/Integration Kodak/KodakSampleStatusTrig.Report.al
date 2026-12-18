Report 80600 "PTE Kodak Sample Status Trig."
{
    Caption = 'PrintVis Sample Case Kodak Status Trigger';
    ProcessingOnly = true;

    dataset
    {
        dataitem("PVS Case"; "PVS Case")
        {
            DataItemTableView = sorting(ID);


            trigger OnAfterGetRecord()
            var
                PVSCIMController: Record "PVS CIM Controller";
            begin
                // Filter for a specific Controller
                PVSCIMController.SetRange(Code, '<Add Filter Here>');

                if not PVSCIMController.FindSet() then
                    exit;

                // Call a specific custom Rule set to archive the job also in Kodak
                PVSKodakJDFSubscribers.Kodak_RaiseExternalEvent(PVSCIMController, 'EricsExample/ArchivePrintvis', '', '', '', '', '', '', '', '', "PVS Case"."Order No.");

                CurrReport.Break();
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        PVSKodakJDFSubscribers: Codeunit "PTE Kodak JDF Subscribers";
}

