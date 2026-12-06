#Requires -Version 5.1
#Requires -PSEdition Desktop


[CmdletBinding()]
param (
  #region | External Storage Media |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbDeployOS FriendlyName},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbDeployOS UniqueId Raw},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbDeployOS SerialNumber},
  #endregion

  #region | Location for ofautput content inside '.\output' directory of project root |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${New Windows PowerShell Base Folder PARTIAL Path}
  #endregion
)

#region | External Bootable Media Drive Letters |
${External Bootable Media Drive Letters Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\External Bootable Media Drive Letters Precursor.ps1"
${External Bootable Media Drive Letters} = ${External Bootable Media Drive Letters Precursor} `
  -replace '%_usbDeployOS FriendlyName_%',${usbDeployOS FriendlyName} `
  -replace '%_usbDeployOS UniqueId Raw_%',${usbDeployOS UniqueId Raw} `
  -replace '%_usbDeployOS SerialNumber_%',${usbDeployOS SerialNumber}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\External Bootable Media Drive Letters.ps1" -Value (${External Bootable Media Drive Letters})
#endregion
