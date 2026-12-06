#Requires -Version 5.1
#Requires -PSEdition Desktop

param (
  [Parameter(
    Mandatory = $true
  )]
  [ValidateScript(
    {
      #$_ -match "^(?!(anonymous|batch|builtin|dialup|domain|enterprise|interactive|internet|local|network|null|proxy|restricted|self|server|service|system|users|world|\d{1,15})$)[^,~:!@#$([System.Char]36)%^$([System.Char]39)\.\(\{\)\}_\s\\/]{1,15}$([System.Char]36)"
      $_ -match "^(?!(\d{1,15})$)[^,~:!@#$([System.Char]36)%^$([System.Char]39)\.\(\{\)\}_\s\\/]{1,15}$([System.Char]36)"
    }
  )]
  [System.String]
  ${NetBIOS Name of Root Domain in AD Forest},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    #'(^[-a-z0-9]$)|(^[-a-z0-9](a|b|c|d|e|f|g|h|i|j|k|l|m|n|o|p|q|r|s|t|u|v|w|x|y|z|(\.(?=[-a-z0-9]))|0|1|2|3|4|5|6|7|8|9|-){0,50}[-a-z0-9]$)'
    #'(^[-a-z0-9]$)|(^[-a-z0-9]([a-z]|(\.(?=[-a-z0-9]))|[0-9-]){0,50}[-a-z0-9]$)'
    '(^[-a-z0-9]$)|(^[-a-z0-9]([a-z0-9-]|(\.(?=[-a-z0-9]))){0,50}[-a-z0-9]$)'
  )]
  [System.String]
  ${Substring from DNS Namespace of Root Domain in AD Forest}
)

#region | Define the 'New Windows PowerShell Base Folder PARTIAL Path' variable |
$ProjectTitle = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\ProjectTitle.clixml"

$ParentPath = Resolve-Path -Path "$PSScriptRoot\.." | Select-Object -ExpandProperty 'Path'
$NewPath = Join-Path -Path $ParentPath -ChildPath "output\$ProjectTitle"
$NewFolderPath = [System.IO.DirectoryInfo]$NewPath

${New Windows PowerShell Base Folder Path} = Join-Path -Path "$NewFolderPath" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"
${New Windows PowerShell Base Folder PARTIAL Path} = Join-Path -Path "output\$ProjectTitle" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"
#endregion

#region | Set variable values and construct profile.ps1 for Windows PowerShell |
#region | Constants for Organization Naming that are not directly related to IT operations |
${Registered Owner}        = "Registered Owner"
${Organization Name}       = "Organization Name"
${Organization Legal Name} = "Organization Legal Name, LLC"
${Registered Organization} = "registered-organization.info"
#endregion
#region | Generate Windows PowerShell-compatible profile.ps1 file for Instant-ADCS | Copy supporting scripts into prep directory for usbDscInstructions |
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

$BaseNames = @(
  'usbDeployOS FriendlyName'
  'usbDeployOS UniqueId Raw'
  'usbDeployOS SerialNumber'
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
${usbDeployOS FriendlyName} = ${usbDeployOS FriendlyName} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbDeployOS UniqueId Raw} = ${usbDeployOS UniqueId Raw} -replace $([System.Char]39),'' -replace $([System.Char]34),''
${usbDeployOS SerialNumber} = ${usbDeployOS SerialNumber} -replace $([System.Char]39),'' -replace $([System.Char]34),''
#endregion

$InputHT = @{
  #region | External Storage Media |
  'usbImagesApps FriendlyName'     = ${usbImagesApps FriendlyName}
  'usbImagesApps UniqueId Raw'     = ${usbImagesApps UniqueId Raw}
  'usbImagesApps SerialNumber'     = ${usbImagesApps SerialNumber}
  'usbDscInstructions FriendlyName'     = ${usbDscInstructions FriendlyName}
  'usbDscInstructions UniqueId Raw'     = ${usbDscInstructions UniqueId Raw}
  'usbDscInstructions SerialNumber'     = ${usbDscInstructions SerialNumber}
  'usbDeployOS FriendlyName' = ${usbDeployOS FriendlyName}
  'usbDeployOS UniqueId Raw' = ${usbDeployOS UniqueId Raw}
  'usbDeployOS SerialNumber' = ${usbDeployOS SerialNumber}
  #endregion

  #region | Updated user-scope %path% variable |
  <#
    ScriptStoragePaths = $(
      "$env:Build_X\Base\5.1"
      $(Resolve-Path -Path "$env:Build_X\..\A0" | Select-Object -ExpandProperty 'Path')
    )
  #>
  #endregion

  #region | AD Forest and Domain Naming |
  'NetBIOS Name of Root Domain in AD Forest' = ${NetBIOS Name of Root Domain in AD Forest}
  'DNS Name of Root Domain in AD Forest'     = 'ad.' + ${Substring from DNS Namespace of Root Domain in AD Forest} + '.INTERNAL'
  'AD Site Name'                             = '-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-_-'
  'AD Site A Name'                           = 'usa-illinois-chicago-devlab-03'
  'AD Site B Name'                           = 'gbr-en-wmid-birmingham-devlab-07'
  'AD Site C Name'                           = 'can-bc-vancouver-devlab-18'
  #endregion

  #region | File-based DNS Naming |
  'Zone Title 00_Non-AD DNS' = 'red.thunder'
  'Zone Title 01_Non-AD DNS' = 'lasko.fan'
  #endregion

  #region | Labels for Active Directory Security Tiers |
  'Upn Suffix Gamma' = 'architect-core.INTERNAL'
  LabelGamma         = 'Tier 0'
  'Upn Suffix Theta' = 'servers-mgmt.INTERNAL'
  LabelTheta         = 'Tier 3'
  'Upn Suffix Kappa' = 'support-staff.INTERNAL'
  LabelKappa         = 'Tier 6'
  'Upn Suffix Omega' = $((${Organization Name} -replace '[^a-z0-9-]','-').ToLower() + '.INTERNAL')
  LabelOmega         = 'Tier 9'
  #endregion

  #region | Constants for Organization Naming that are not directly related to IT operations |
  'Registered Owner'        = ${Registered Owner}
  'Organization Name'       = ${Organization Name}
  'Organization Legal Name' = ${Organization Legal Name}
  'Registered Organization' = ${Registered Organization}
  #endregion

  #region | Node Mgmt NetIPInterface CNAMEs |
  # REMEMBER TO UPDATE 
  ## ---> ".\Base\5.1\Class Definitions\Quick Management Cname Conversions.ps1"
  # AND
  ## ---> ".\Start\Variable Setup in Windows PowerShell and Export to CliXml.ps1"
  # AND
  ## ---> the 'CanonicalName_Set_##' within ".\Start\5.1\Static\RelativeID and CanonicalName Sets.ps1"
  # WHEN ADDING A NEW DSC CONFIGURATION TARGET

  <# IMPORTANT |
    The Key for each Key-Value pair in this 'Node Mgmt NetIPInterface CNAMEs' 
    section MUST end in ' Mgmt Cname'. Other areas in Instant-ADCS rely on that pattern. 
  #>

  #region | DSC WebServer (aka the pull server) + DSC Authoring Station (aka the push server) |
  'DSC Authoring Station Mgmt Cname' = 'original-unclu-HvH'
  'DSC WebServer Mgmt Cname'         = 'configs-mgmt-bagel'
  #endregion

  #region | Domain Controllers |
  'AD Forest Creator Mgmt Cname' = 'dcZero-mgmt-avocado'
  'Replica DC 00 Mgmt Cname'     = 'read-write-DC-mgmt-crouton'
  'Replica DC 01 Mgmt Cname'     = 'Replica-DomainCtrl-mgmt-donut'
  'Read-Only DC 00 Mgmt Cname'   = 'RODC-mgmt-eggroll'
  'Read-Only DC 01 Mgmt Cname'   = 'read-only-DC-mgmt-fries'
  #endregion

  #region | DHCP Servers |
  'DHCP Server 00 Mgmt Cname' = 'mgmt-dhcp-banana'
  'DHCP Server 01 Mgmt Cname' = 'dhcp-chowder-mgmt'
  #endregion

  #region | Public Key Infrastructure |
  'Root CA Server Mgmt Cname' = 'pkiZero-mgmt'
  #region | Policy CA1 and associated subordinate CAs |
  'Policy CA1 Server Mgmt Cname' = 'pki-Gold-mgmt'
  'Leaf CA1 Server Mgmt Cname'   = 'Human-ID-mgmt'
  'Leaf CA2 Server Mgmt Cname'   = 'Endpoint-Computers-mgmt'
  'Leaf CA3 Server Mgmt Cname'   = 'Network-Devices-pki-mgmt'
  #endregion
  #region | Policy CA2 and associated subordinate CAs |
  'Policy CA2 Server Mgmt Cname'     = 'pki-Silver-mgmt'
  'End-Entity CA1 Server Mgmt Cname' = 'pki-User-Account-Validator'
  'End-Entity CA2 Server Mgmt Cname' = 'pki-Machine-Restriction-Enforcement'
  #endregion
  #region | Web Servers providing support services to the PKI |
  'Web PKI Support Mgmt Cname'      = 'pki-support-mgmt'
  'Web PKI CRLDP Server Mgmt Cname' = 'pki-support-CDP-mgmt'
  'Web PKI OSCP Server Mgmt Cname'  = 'pki-support-OSCP-mgmt'
  'Web PKI CAWE Server Mgmt Cname'  = 'pki-support-CAWE-mgmt'
  'Web PKI NDES Server Mgmt Cname'  = 'pki-support-NDES-mgmt'
  #endregion
  #endregion
  
  #region | File-based DNS Servers |
  'DNS Server 00 Mgmt Cname' = 'dns-machine-entry'
  'DNS Server 01 Mgmt Cname' = 'zone-hosting-mgmt-ingress'
  #endregion

  # REMEMBER TO UPDATE 
  ## ---> ".\Base\5.1\Class Definitions\Quick Management Cname Conversions.ps1"
  # AND
  ## ---> ".\Start\Variable Setup in Windows PowerShell and Export to CliXml.ps1"
  # AND
  ## ---> the 'CanonicalName_Set_##' within ".\Start\5.1\Static\RelativeID and CanonicalName Sets.ps1"
  # WHEN ADDING A NEW DSC CONFIGURATION TARGET
  #endregion

  #region | Volume Letters on VM Instances |
  <#
    $adVol  = 'I:'
    $pkiVol = 'M:'
  #>
  #endregion

  #region | Storage Resiliency Reference |
  <#
    ${Physical Disk Size-Helium}    = '%_Physical Disk Size-Helium_%'
    ${Physical Disk Size-Neon}      = '%_Physical Disk Size-Neon_%'
    ${Physical Disk Size-Argon}     = '%_Physical Disk Size-Argon_%'
    ${Physical Disk Size-Krypton}   = '%_Physical Disk Size-Krypton_%'
    ${Physical Disk Size-Xenon}     = '%_Physical Disk Size-Xenon_%'
    ${Physical Disk Size-Radon}     = '%_Physical Disk Size-Radon_%'
    ${Physical Disk Size-Oganesson} = '%_Physical Disk Size-Oganesson_%'
  #>
  #endregion

  #region | Certification Authority CommonNames |
  'Root CA Name'        = 'axi0m'
  'Policy CA1 Name'     = 'Phobos Assurance S01'
  'Leaf CA1 Name'       = 'Users Validator G1'
  'Leaf CA2 Name'       = 'Devices Validator G1'
  'Leaf CA3 Name'       = 'Network Validator G1'
  'Policy CA2 Name'     = 'Deimos Trust S01'
  'End-Entity CA1 Name' = 'Sagittarius A* Global Edition Generation 1 Version 00'
  'End-Entity CA2 Name' = "Ascii$([System.Char]92) $([System.Char]47)utf7$([System.Char]58)-$([System.Char]42)ANSI$([System.Char]63) z$([System.Char]34)$([System.Char]60)$([System.Char]62)$([System.Char]124) Truncation$([System.Char]63)"
  #endregion

  #region | PKI Misc |
  'Root CA Validity Period'       = 64
  'Root CA Validity Period Units' = 'Days'
  #endregion

  #region | Location for output content inside '.\output' directory of project root |
  'New Windows PowerShell Base Folder PARTIAL Path' = ${New Windows PowerShell Base Folder PARTIAL Path}  
  #endregion
}

Push-Location -Path "$PSScriptRoot\..\Base\5.1"
.\Construct-WindowsPowerShellProfileDotPs1FileForAllUsersAllHosts.ps1 @InputHT
Pop-Location
#endregion
#endregion

