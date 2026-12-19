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
  ${usbDscInstructions FriendlyName},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbDscInstructions UniqueId Raw},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${usbDscInstructions SerialNumber},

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

  #region | PATH Environment Variable | Updated user-scope %path% variable |
  [Parameter(
    Mandatory = $false
  )]
  [System.String[]]
  $ScriptStoragePaths = $(
    "$env:Build_X\Base\5.1"
    $(Resolve-Path -Path "$PSScriptRoot\..\..\A0" | Select-Object -ExpandProperty 'Path')
  ),
  #endregion

  #region | AD Forest and Domain Naming |
  [Parameter(
    Mandatory = $true
  )]
  [ValidateScript(
    {$_ -match "^(?!(anonymous|batch|builtin|dialup|domain|enterprise|interactive|internet|local|network|null|proxy|restricted|self|server|service|system|users|world|\d{1,15})$)[^,~:!@#$([System.Char]36)%^$([System.Char]39)\.\(\{\)\}_\s\\/]{1,15}$([System.Char]36)"}
  )]
  [System.String]
  ${NetBIOS Name of Root Domain in AD Forest},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^ad\.([-a-z0-9])|([-a-z0-9](a|b|c|d|e|f|g|h|i|j|k|l|m|n|o|p|q|r|s|t|u|v|w|x|y|z|(\.(?=[-a-z0-9]))|0|1|2|3|4|5|6|7|8|9|-){0,50}[-a-z0-9])\.INTERNAL$'
  )]
  [System.String]
  ${DNS Name of Root Domain in AD Forest},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,256}$'
  )]
  [System.String]
  ${AD Site Name},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,256}$'
  )]
  [System.String]
  ${AD Site A Name},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,256}$'
  )]
  [System.String]
  ${AD Site B Name},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,256}$'
  )]
  [System.String]
  ${AD Site C Name},
  #endregion

  #region | File-based DNS Naming |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Zone Title 00_Non-AD DNS},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Zone Title 01_Non-AD DNS},
  #endregion

  #region | Labels for Active Directory Security Tiers |
  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^Tier [0-9A-F]$'
  )]
  [System.String]
  $LabelGamma = 'Tier 0',

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[0-9a-z-\.]{2,63}$'
  )]
  [System.String]
  ${Upn Suffix Gamma},

  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^Tier [0-9A-F]$'
  )]
  [System.String]
  $LabelTheta = 'Tier 3',

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[0-9a-z-\.]{2,63}$'
  )]
  [System.String]
  ${Upn Suffix Theta},

  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^Tier [0-9A-F]$'
  )]
  [System.String]
  $LabelKappa = 'Tier 6',

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[0-9a-z-\.]{2,63}$'
  )]
  [System.String]
  ${Upn Suffix Kappa},


  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^Tier [0-9A-F]$'
  )]
  [System.String]
  $LabelOmega = 'Tier 9',

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[0-9a-z-\.]{2,63}$'
  )]
  [System.String]
  ${Upn Suffix Omega},
  #endregion

  #region | Constants for Organization Naming that are not directly related to IT operations |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Registered Owner},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Organization Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Organization Legal Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Registered Organization},
  #endregion
  
  #region | Node Mgmt NetIPInterface CNAMEs |
  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DSC Authoring Station Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DSC WebServer Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${AD Forest Creator Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Replica DC 00 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Replica DC 01 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Read-Only DC 00 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Read-Only DC 01 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DHCP Server 00 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DHCP Server 01 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Root CA Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Policy CA1 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Leaf CA1 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Leaf CA2 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Leaf CA3 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Policy CA2 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${End-Entity CA1 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${End-Entity CA2 Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Web PKI Support Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Web PKI CRLDP Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Web PKI OSCP Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Web PKI CAWE Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${Web PKI NDES Server Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DNS Server 00 Mgmt Cname},

  [Parameter(
    Mandatory = $true
  )]
  [ValidatePattern(
    '^[a-z0-9_-]{1,40}$'
  )]
  [System.String]
  ${DNS Server 01 Mgmt Cname},
  #endregion

  #region | Volume Letters on VM Instances |
  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^[A-Z]\:$'
  )]
  [System.String]
  $adVol = 'I:',

  [Parameter(
    Mandatory = $false
  )]
  [ValidatePattern(
    '^[A-Z]\:$'
  )]
  [System.String]
  $pkiVol = 'M:',
  #endregion

  #region | Storage Resiliency Reference |
  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Helium} = 256GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Neon} = 1024GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Argon} = 512GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Krypton} = 512GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Xenon} = 512GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Radon} = 512GB,

  [Parameter(
    Mandatory = $false
  )]
  [System.Int64]
  ${Physical Disk Size-Oganesson} = 512GB,
  #endregion

  #region | Certification Authority CommonNames |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Root CA Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Policy CA1 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Leaf CA1 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Leaf CA2 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Leaf CA3 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Policy CA2 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${End-Entity CA1 Name},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${End-Entity CA2 Name},
  #endregion

  #region | PKI Misc |
  [Parameter(
    Mandatory = $true
  )]
  [System.Int32]
  ${Root CA Validity Period},

  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${Root CA Validity Period Units},

  [Parameter(
    Mandatory = $false
  )]
  [System.String]
  ${SubjectDN-Country-2 Char} = $(
    $CliXmlPath = "$PSScriptRoot\..\..\..\.CommonItems\SubjectDN-Country-2 Char.clixml"
    if (Test-Path -Path $CliXmlPath) {
      Import-CliXml -Path $CliXmlPath
    }
  ),

  [Parameter(
    Mandatory = $false
  )]
  [System.String]
  ${Global CNG CHA} = $(
    [System.Security.Cryptography.HashAlgorithmName]::SHA256 | Select-Object -ExpandProperty 'Name'
  ),
  #endregion

  #region | Location for output content inside '.\output' directory of project root |
  [Parameter(
    Mandatory = $true
  )]
  [System.String]
  ${New Windows PowerShell Base Folder PARTIAL Path}
  #endregion
)

#region | Instances from generalized precursors |
#region | External Storage + Bootable Media Drive Letters |
${External Storage + Bootable Media Drive Letters Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\External Storage + Bootable Media Drive Letters Precursor.ps1"
${External Storage + Bootable Media Drive Letters} = ${External Storage + Bootable Media Drive Letters Precursor} `
  -replace '%_usbImagesApps FriendlyName_%',${usbImagesApps FriendlyName} `
  -replace '%_usbImagesApps UniqueId Raw_%',${usbImagesApps UniqueId Raw} `
  -replace '%_usbImagesApps SerialNumber_%',${usbImagesApps SerialNumber} `
  -replace '%_usbDscInstructions FriendlyName_%',${usbDscInstructions FriendlyName} `
  -replace '%_usbDscInstructions UniqueId Raw_%',${usbDscInstructions UniqueId Raw} `
  -replace '%_usbDscInstructions SerialNumber_%',${usbDscInstructions SerialNumber} `
  -replace '%_usbDeployOS FriendlyName_%',${usbDeployOS FriendlyName} `
  -replace '%_usbDeployOS UniqueId Raw_%',${usbDeployOS UniqueId Raw} `
  -replace '%_usbDeployOS SerialNumber_%',${usbDeployOS SerialNumber}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\External Storage + Bootable Media Drive Letters.ps1" -Value (${External Storage + Bootable Media Drive Letters})
#endregion

#region | PATH Environment Variable | Updated user-scope %path% variable |
${ScriptStoragePaths Single String Raw} = $ScriptStoragePaths | Out-String
${PATH Environment Variable Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\PATH Environment Variable Precursor.ps1"
${PATH Environment Variable} = ${PATH Environment Variable Precursor} `
  -replace '%_ScriptStoragePaths Single String Raw_%',${ScriptStoragePaths Single String Raw}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\PATH Environment Variable.ps1" -Value (${PATH Environment Variable})
#endregion

#region | AD Forest and Domain Naming |
${AD Forest and Domain Naming Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\AD Forest and Domain Naming Precursor.ps1"
${AD Forest and Domain Naming} = ${AD Forest and Domain Naming Precursor} `
  -replace '%_NetBIOS Name of Root Domain in AD Forest_%',${NetBIOS Name of Root Domain in AD Forest} `
  -replace '%_DNS Name of Root Domain in AD Forest_%',${DNS Name of Root Domain in AD Forest} `
  -replace '%_AD Site Name_%',${AD Site Name} `
  -replace '%_AD Site A Name_%',${AD Site A Name} `
  -replace '%_AD Site B Name_%',${AD Site B Name} `
  -replace '%_AD Site C Name_%',${AD Site C Name}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\AD Forest and Domain Naming.ps1" -Value (${AD Forest and Domain Naming})
#endregion

#region | File-based DNS Naming |
${File-based DNS Naming Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\File-based DNS Naming Precursor.ps1"
${File-based DNS Naming} = ${File-based DNS Naming Precursor} `
  -replace '%_Zone Title 00_Non-AD DNS_%',${Zone Title 00_Non-AD DNS} `
  -replace '%_Zone Title 01_Non-AD DNS_%',${Zone Title 01_Non-AD DNS}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\File-based DNS Naming.ps1" -Value (${File-based DNS Naming})
#endregion

#region | Labels for Active Directory Security Tiers |
${Labels for Active Directory Security Tiers Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Labels for Active Directory Security Tiers Precursor.ps1"
${Labels for Active Directory Security Tiers} = ${Labels for Active Directory Security Tiers Precursor} `
  -replace '%_Upn Suffix Gamma_%',${Upn Suffix Gamma} `
  -replace '%_Upn Suffix Theta_%',${Upn Suffix Theta} `
  -replace '%_Upn Suffix Kappa_%',${Upn Suffix Kappa} `
  -replace '%_Upn Suffix Omega_%',${Upn Suffix Omega} `
  -replace '%_LabelGamma_%',$LabelGamma `
  -replace '%_LabelTheta_%',$LabelTheta `
  -replace '%_LabelKappa_%',$LabelKappa `
  -replace '%_LabelOmega_%',$LabelOmega
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Labels for Active Directory Security Tiers.ps1" -Value (${Labels for Active Directory Security Tiers})

#endregion

#region | Constants for Organization Naming that are not directly related to IT operations |
${Constants for Organization Naming that are not directly related to IT operations Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Constants for Organization Naming that are not directly related to IT operations Precursor.ps1"
${Constants for Organization Naming that are not directly related to IT operations} = ${Constants for Organization Naming that are not directly related to IT operations Precursor} `
  -replace '%_Registered Owner_%',${Registered Owner} `
  -replace '%_Organization Name_%',${Organization Name} `
  -replace '%_Organization Legal Name_%',${Organization Legal Name} `
  -replace '%_Registered Organization_%',${Registered Organization}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Constants for Organization Naming that are not directly related to IT operations.ps1" -Value (${Constants for Organization Naming that are not directly related to IT operations})
#endregion

#region | Node Mgmt NetIPInterface CNAMEs |
# REMEMBER TO UPDATE 
## ---> ".\Base\5.1\Class Definitions\Quick Management Cname Conversions.ps1"
# AND
## ---> ".\Start\Variable Setup in Windows PowerShell and Export to CliXml.ps1"
# AND
## ---> the 'CanonicalName_Set_##' within ".\Start\5.1\Static\RelativeID and CanonicalName Sets.ps1"
# WHEN ADDING A NEW DSC CONFIGURATION TARGET
${Node Mgmt NetIPInterface CNAMEs Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Node Mgmt NetIPInterface CNAMEs Precursor.ps1"
${Node Mgmt NetIPInterface CNAMEs} = ${Node Mgmt NetIPInterface CNAMEs Precursor} `
  -replace '%_DSC Authoring Station Mgmt Cname_%',${DSC Authoring Station Mgmt Cname} `
  -replace '%_DSC WebServer Mgmt Cname_%',${DSC WebServer Mgmt Cname} `
  -replace '%_AD Forest Creator Mgmt Cname_%',${AD Forest Creator Mgmt Cname} `
  -replace '%_Replica DC 00 Mgmt Cname_%',${Replica DC 00 Mgmt Cname} `
  -replace '%_Replica DC 01 Mgmt Cname_%',${Replica DC 01 Mgmt Cname} `
  -replace '%_Read-Only DC 00 Mgmt Cname_%',${Read-Only DC 00 Mgmt Cname} `
  -replace '%_Read-Only DC 01 Mgmt Cname_%',${Read-Only DC 01 Mgmt Cname} `
  -replace '%_DHCP Server 00 Mgmt Cname_%',${DHCP Server 00 Mgmt Cname} `
  -replace '%_DHCP Server 01 Mgmt Cname_%',${DHCP Server 01 Mgmt Cname} `
  -replace '%_Root CA Server Mgmt Cname_%',${Root CA Server Mgmt Cname} `
  -replace '%_Policy CA1 Server Mgmt Cname_%',${Policy CA1 Server Mgmt Cname} `
  -replace '%_Leaf CA1 Server Mgmt Cname_%',${Leaf CA1 Server Mgmt Cname} `
  -replace '%_Leaf CA2 Server Mgmt Cname_%',${Leaf CA2 Server Mgmt Cname} `
  -replace '%_Leaf CA3 Server Mgmt Cname_%',${Leaf CA3 Server Mgmt Cname} `
  -replace '%_Policy CA2 Server Mgmt Cname_%',${Policy CA2 Server Mgmt Cname} `
  -replace '%_End-Entity CA1 Server Mgmt Cname_%',${End-Entity CA1 Server Mgmt Cname} `
  -replace '%_End-Entity CA2 Server Mgmt Cname_%',${End-Entity CA2 Server Mgmt Cname} `
  -replace '%_Web PKI Support Mgmt Cname_%',${Web PKI Support Mgmt Cname} `
  -replace '%_Web PKI CRLDP Server Mgmt Cname_%',${Web PKI CRLDP Server Mgmt Cname} `
  -replace '%_Web PKI OSCP Server Mgmt Cname_%',${Web PKI OSCP Server Mgmt Cname} `
  -replace '%_Web PKI CAWE Server Mgmt Cname_%',${Web PKI CAWE Server Mgmt Cname} `
  -replace '%_Web PKI NDES Server Mgmt Cname_%',${Web PKI NDES Server Mgmt Cname} `
  -replace '%_DNS Server 00 Mgmt Cname_%',${DNS Server 00 Mgmt Cname} `
  -replace '%_DNS Server 01 Mgmt Cname_%',${DNS Server 01 Mgmt Cname}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Node Mgmt NetIPInterface CNAMEs.ps1" -Value (${Node Mgmt NetIPInterface CNAMEs})
# REMEMBER TO UPDATE 
## ---> ".\Base\5.1\Class Definitions\Quick Management Cname Conversions.ps1"
# AND
## ---> ".\Start\Variable Setup in Windows PowerShell and Export to CliXml.ps1"
# AND
## ---> the 'CanonicalName_Set_##' within ".\Start\5.1\Static\RelativeID and CanonicalName Sets.ps1"
# WHEN ADDING A NEW DSC CONFIGURATION TARGET
#endregion

#region | Volume Letters on VM Instances |
${Volume Letters on VM Instances Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Volume Letters on VM Instances Precursor.ps1"
${Volume Letters on VM Instances} = ${Volume Letters on VM Instances Precursor} `
  -replace '%_adVol_%',$adVol `
  -replace '%_pkiVol_%',$pkiVol
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Volume Letters on VM Instances.ps1" -Value (${Volume Letters on VM Instances})
#endregion

#region | Storage Resiliency Reference |
${Storage Resiliency Reference Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Storage Resiliency Reference Precursor.ps1"
${Storage Resiliency Reference} = ${Storage Resiliency Reference Precursor} `
  -replace '%_Physical Disk Size-Helium_%',${Physical Disk Size-Helium} `
  -replace '%_Physical Disk Size-Neon_%',${Physical Disk Size-Neon} `
  -replace '%_Physical Disk Size-Argon_%',${Physical Disk Size-Argon} `
  -replace '%_Physical Disk Size-Krypton_%',${Physical Disk Size-Krypton} `
  -replace '%_Physical Disk Size-Xenon_%',${Physical Disk Size-Xenon} `
  -replace '%_Physical Disk Size-Radon_%',${Physical Disk Size-Radon} `
  -replace '%_Physical Disk Size-Oganesson_%',${Physical Disk Size-Oganesson}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Storage Resiliency Reference.ps1" -Value (${Storage Resiliency Reference})
#endregion

#region | Certification Authority CommonNames |
${Certification Authority CommonNames Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\Certification Authority CommonNames Precursor.ps1"
${Certification Authority CommonNames} = ${Certification Authority CommonNames Precursor} `
  -replace '%_Root CA Name_%',        ${Root CA Name}        `
  -replace '%_Policy CA1 Name_%',     ${Policy CA1 Name}     `
  -replace '%_Leaf CA1 Name_%',       ${Leaf CA1 Name}       `
  -replace '%_Leaf CA2 Name_%',       ${Leaf CA2 Name}       `
  -replace '%_Leaf CA3 Name_%',       ${Leaf CA3 Name}       `
  -replace '%_Policy CA2 Name_%',     ${Policy CA2 Name}     `
  -replace '%_End-Entity CA1 Name_%', ${End-Entity CA1 Name} `
  -replace '%_End-Entity CA2 Name_%', ${End-Entity CA2 Name}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Certification Authority CommonNames.ps1" -Value (${Certification Authority CommonNames})
#endregion

#region | PKI Misc |
${Root CA Renewal Period} = [System.Int32](${Root CA Validity Period} / 8)
${Root CA Renewal Period Units} = ${Root CA Validity Period Units}
${PKI Misc Precursor} = Get-Content -Path "$PSScriptRoot\Precursors\PKI Misc Precursor.ps1"
${PKI Misc} = ${PKI Misc Precursor} `
  -replace '%_Root CA Validity Period_%',       ${Root CA Validity Period}       `
  -replace '%_Root CA Validity Period Units_%', ${Root CA Validity Period Units} `
  -replace '%_Root CA Renewal Period_%',        ${Root CA Renewal Period}        `
  -replace '%_Root CA Renewal Period Units_%',  ${Root CA Renewal Period Units}  `
  -replace '%_SubjectDN-Country-2 Char_%',      ${SubjectDN-Country-2 Char}      `
  -replace '%_Global CNG CHA_%',                ${Global CNG CHA}
Set-Content -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\PKI Misc.ps1" -Value (${PKI Misc})
#endregion

#endregion

${Constructed Profile} = -join $(
  Get-Content -Raw -Path "$PSScriptRoot\Static\requires and StrictMode.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\External Storage + Bootable Media Drive Letters.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Computer Info Lite.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Define explorer.exe Owner variable.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\PATH Environment Variable.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Other Env Vars not defined by DSC.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\AD Forest and Domain Naming.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\File-based DNS Naming.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Labels for Active Directory Security Tiers.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Constants for Organization Naming that are not directly related to IT operations.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Node Mgmt NetIPInterface CNAMEs.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Volume Letters on VM Instances.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Type Accelerator Instance.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Storage Resiliency Reference.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Windows ADK (Assessment and Deployment Kit) Versions and ProductIDs.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Lightweight Functions.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Variables of Importance.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\Quick Management Cname Conversions.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\User Principal Name-to-SAM Account Name.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\Adapter Hardware Type.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Regular Expression Patterns.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Windows PowerShell in Action (3rd Ed.) Selections.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Variables of Less Importance.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\Windows Server Image Index.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Registry Provider Paths.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\Certification Authority CommonNames.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}\PKI Misc.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Location - Culture - Geography.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\RelativeID and CanonicalName Sets.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Module Imports.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Class Definitions\Chronological Instance Titles.ps1"


  Get-Content -Raw -Path "$PSScriptRoot\Static\Exercise Control Over Command Resolution.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\PowerShell Cookbook (4th Ed.) Selections.ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\prompt(s).ps1"
  Get-Content -Raw -Path "$PSScriptRoot\Static\Final Set-Location.ps1"
)

#region | Copy supporting scripts into Base directory of usbDscInstructions prep directory for Windows PowerShell |
Copy-Item -Path "$PSScriptRoot\Class Definitions" -Destination "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}" -Recurse
Get-ChildItem -Path "$PSScriptRoot\Static" -File | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}"}
#endregion

#region | Generate finished profile.ps1 file in Base directory of usbDscInstructions prep directory for Windows PowerShell |
${Constructed profile.ps1 File Path} = Join-Path -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}" -ChildPath 'profile.ps1'
Set-Content -Path ${Constructed profile.ps1 File Path} -Value (${Constructed Profile})
#endregion

#region | Construct '.\ProfileAlt.ps1' which is an attempt to mimic profile.ps1 but by defining content through dot-sourcing scripts |
${ProfileAlt.ps1 Here-String} = $(
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\requires and StrictMode.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\External Storage + Bootable Media Drive Letters.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Computer Info Lite.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Define explorer.exe Owner variable.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\PATH Environment Variable.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Other Env Vars not defined by DSC.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\AD Forest and Domain Naming.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\File-based DNS Naming.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Labels for Active Directory Security Tiers.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Constants for Organization Naming that are not directly related to IT operations.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Node Mgmt NetIPInterface CNAMEs.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Volume Letters on VM Instances.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Type Accelerator Instance.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Storage Resiliency Reference.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Windows ADK (Assessment and Deployment Kit) Versions and ProductIDs.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Lightweight Functions.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Variables of Importance.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\Quick Management Cname Conversions.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\User Principal Name-to-SAM Account Name.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\Adapter Hardware Type.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Regular Expression Patterns.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Windows PowerShell in Action (3rd Ed.) Selections.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Variables of Less Importance.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\Windows Server Image Index.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Registry Provider Paths.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Certification Authority CommonNames.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\PKI Misc.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Location - Culture - Geography.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\RelativeID and CanonicalName Sets.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Module Imports.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Class Definitions\Chronological Instance Titles.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Exercise Control Over Command Resolution.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\PowerShell Cookbook (4th Ed.) Selections.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\prompt(s).ps1$([System.Char]34)`n"
  ". $([System.Char]34)`$PSScriptRoot\ProfileAlt\Final Set-Location.ps1$([System.Char]34)`n"
) -join ''
{ # ConvertTo-HereStringPrecursor |
  . "$PSScriptRoot\ProfileAlt\requires and StrictMode.ps1"
  . "$PSScriptRoot\ProfileAlt\External Storage + Bootable Media Drive Letters.ps1"
  . "$PSScriptRoot\ProfileAlt\Computer Info Lite.ps1"
  . "$PSScriptRoot\ProfileAlt\Define explorer.exe Owner variable.ps1"
  . "$PSScriptRoot\ProfileAlt\PATH Environment Variable.ps1"
  . "$PSScriptRoot\ProfileAlt\Other Env Vars not defined by DSC.ps1"
  . "$PSScriptRoot\ProfileAlt\AD Forest and Domain Naming.ps1"
  . "$PSScriptRoot\ProfileAlt\File-based DNS Naming.ps1"
  . "$PSScriptRoot\ProfileAlt\Labels for Active Directory Security Tiers.ps1"
  . "$PSScriptRoot\ProfileAlt\Constants for Organization Naming that are not directly related to IT operations.ps1"
  . "$PSScriptRoot\ProfileAlt\Node Mgmt NetIPInterface CNAMEs.ps1"
  . "$PSScriptRoot\ProfileAlt\Volume Letters on VM Instances.ps1"
  . "$PSScriptRoot\ProfileAlt\Type Accelerator Instance.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1"
  . "$PSScriptRoot\ProfileAlt\Storage Resiliency Reference.ps1"
  . "$PSScriptRoot\ProfileAlt\Windows ADK (Assessment and Deployment Kit) Versions and ProductIDs.ps1"
  . "$PSScriptRoot\ProfileAlt\Lightweight Functions.ps1"
  . "$PSScriptRoot\ProfileAlt\Variables of Importance.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\Quick Management Cname Conversions.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\User Principal Name-to-SAM Account Name.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\Adapter Hardware Type.ps1"
  . "$PSScriptRoot\ProfileAlt\Regular Expression Patterns.ps1"
  . "$PSScriptRoot\ProfileAlt\Windows PowerShell in Action (3rd Ed.) Selections.ps1"
  . "$PSScriptRoot\ProfileAlt\Variables of Less Importance.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\Windows Server Image Index.ps1"
  . "$PSScriptRoot\ProfileAlt\Registry Provider Paths.ps1"
  . "$PSScriptRoot\ProfileAlt\Certification Authority CommonNames.ps1"
  . "$PSScriptRoot\ProfileAlt\PKI Misc.ps1"
  . "$PSScriptRoot\ProfileAlt\Location - Culture - Geography.ps1"
  . "$PSScriptRoot\ProfileAlt\RelativeID and CanonicalName Sets.ps1"
  . "$PSScriptRoot\ProfileAlt\Module Imports.ps1"
  . "$PSScriptRoot\ProfileAlt\Class Definitions\Chronological Instance Titles.ps1"
  . "$PSScriptRoot\ProfileAlt\Exercise Control Over Command Resolution.ps1"
  . "$PSScriptRoot\ProfileAlt\PowerShell Cookbook (4th Ed.) Selections.ps1"
  . "$PSScriptRoot\ProfileAlt\prompt(s).ps1"
  . "$PSScriptRoot\ProfileAlt\Final Set-Location.ps1"
} | Out-Null
${ProfileAlt.ps1 File Path} = Join-Path -Path "$PSScriptRoot\..\..\${New Windows PowerShell Base Folder PARTIAL Path}" -ChildPath 'ProfileAlt.ps1'
Set-Content -Path ${ProfileAlt.ps1 File Path} -Value (${ProfileAlt.ps1 Here-String})
#endregion