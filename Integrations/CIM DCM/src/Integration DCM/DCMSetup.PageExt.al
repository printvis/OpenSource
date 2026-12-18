pageextension 80562 "PTE DCM Setup" extends "PVS CIM Setup"
{
    actions
    {
        addlast(DCM)
        {
            action(DeviceInputMask)
            {
                ApplicationArea = All;
                Caption = 'Device Input Mask';
                Image = MapSetup;
                RunObject = Page "PTE DCM Device Input Mask";
                ToolTip = 'Device Input Mask';
            }
        }
    }
}
