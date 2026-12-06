#Requires -Version 5.1
#Requires -PSEdition Desktop


#region | Define the 'New Windows PowerShell Base Folder PARTIAL Path' variable |
$ProjectTitle = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\ProjectTitle.clixml"

$ParentPath = Resolve-Path -Path "$PSScriptRoot\.." | Select-Object -ExpandProperty 'Path'
$NewPath = Join-Path -Path $ParentPath -ChildPath "output\$ProjectTitle"
$NewFolderPath = [System.IO.DirectoryInfo]$NewPath

${New Windows PowerShell Base Folder Path} = Join-Path -Path "$NewFolderPath" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"
${New Windows PowerShell Base Folder PARTIAL Path} = Join-Path -Path "output\$ProjectTitle" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"
#endregion

#region | Import strings for uniquely identifying external media and prompt user if corresponding .clixml hasn't yet been generated |
$BaseNames = @(
  'usbImagesApps FriendlyName'
  'usbImagesApps UniqueId Raw'
  'usbImagesApps SerialNumber'
  'usbDscInstructions FriendlyName'
  'usbDscInstructions UniqueId Raw'
  'usbDscInstructions SerialNumber'
)
foreach ($BaseName in $BaseNames) {
  $IsPresent = Test-Path -Path "$PSScriptRoot\..\..\.CommonItems\$BaseName.clixml"
  if (-not $IsPresent) {
    . powershell.exe -NoProfile -File "$PSScriptRoot\..\A0\Single Use\Obtain $BaseName.ps1"
  }

  $_Var_Name = $BaseName
  try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
  Set-Variable -Name $_Var_Name -Value (
    Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\$BaseName.clixml"
  )
}
#endregion

#region | Sanitize the user's input by eliminating single & double quotation marks |
${usbImagesApps FriendlyName} = ${usbImagesApps FriendlyName} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbImagesApps UniqueId Raw} = ${usbImagesApps UniqueId Raw} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbImagesApps SerialNumber} = ${usbImagesApps SerialNumber} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbDscInstructions FriendlyName} = ${usbDscInstructions FriendlyName} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbDscInstructions UniqueId Raw} = ${usbDscInstructions UniqueId Raw} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbDscInstructions SerialNumber} = ${usbDscInstructions SerialNumber} -replace $([System.Char]39),'' -replace $([System.Char]34),''
#endregion


$HT = @{
  #region | External Storage Media |
  'usbImagesApps FriendlyName'                               = ${usbImagesApps FriendlyName}
  'usbImagesApps UniqueId Raw'                               = ${usbImagesApps UniqueId Raw}
  'usbImagesApps SerialNumber'                               = ${usbImagesApps SerialNumber}
  'usbDscInstructions FriendlyName'                               = ${usbDscInstructions FriendlyName}
  'usbDscInstructions UniqueId Raw'                               = ${usbDscInstructions UniqueId Raw}
  'usbDscInstructions SerialNumber'                               = ${usbDscInstructions SerialNumber}
  'New Windows PowerShell Base Folder PARTIAL Path' = ${New Windows PowerShell Base Folder PARTIAL Path}
  #endregion
}

Push-Location -Path "$PSScriptRoot\..\Base\5.1"
.\Construct-ExternalStorageMediaInstancesFromGeneralizedPrecursor.ps1 @HT
Pop-Location


