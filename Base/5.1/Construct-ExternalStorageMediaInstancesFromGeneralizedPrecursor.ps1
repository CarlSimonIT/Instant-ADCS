#Requires -Version 5.1
#Requires -PSEdition Desktop


[CmdletBinding()]
param (
  #region | External Storage Media |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbImagesApps FriendlyName},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbImagesApps UniqueId Raw},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbImagesApps SerialNumber},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usb1 FriendlyName},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usb1 UniqueId Raw},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usb1 SerialNumber},
  #endregion

  #region | Location for ofautput content inside '.\output' directory of project root |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${New Windows PowerShell Base Folder PARTIAL Path}
  #endregion
)


#region | External Storage Media Drive Letters |
${External Storage Media Drive Letters Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\External Storage Media Drive Letters Precursor.ps1"
${External Storage Media Drive Letters} = ${External Storage Media Drive Letters Precursor} `
  -replace '%_usbImagesApps FriendlyName_%',${usbImagesApps FriendlyName} `
  -replace '%_usbImagesApps UniqueId Raw_%',${usbImagesApps UniqueId Raw} `
  -replace '%_usbImagesApps SerialNumber_%',${usbImagesApps SerialNumber} `
  -replace '%_usb1 FriendlyName_%',${usb1 FriendlyName} `
  -replace '%_usb1 UniqueId Raw_%',${usb1 UniqueId Raw} `
  -replace '%_usb1 SerialNumber_%',${usb1 SerialNumber}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\External Storage Media Drive Letters.ps1" -Value (${External Storage Media Drive Letters})
#endregion
