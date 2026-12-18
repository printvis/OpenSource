# PrintVis CIM Integration DCM

This app provides DCM integration functionality for PrintVis through PrintVis CIM.

## Prerequisite

The new **PrintVis CIM** app is currently in Preview. Contact your PrintVis Partner to get access to it.

## Installation

### From scratch

1. Install **PrintVis CIM** from Microsoft AppSource.
2. Install **PrintVis CIM Integration DCM**.

### From an existing system with older PrintVis CIM

If you already use an older version of PrintVis CIM or PrintVis CIM PTE, follow the [PrintVis CIM Upgrade guide](<../../CodeExamples/PrintVis CIM Upgrade to New CIM/README.md>) to migrate to the new PrintVis CIM AppSource app.

The device `Has Masks` FlowField is now `PTE DCM Has Masks` (field 80560), owned by the DCM integration. Update dependent extensions that reference the previous field.
