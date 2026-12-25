#Requires -Version 5.1 -PSEdition Desktop -RunAsAdministrator

# powershell.exe -NoProfile -WindowStyle "Normal" -Command "`$ProjectTitle = Import-Clixml -Path $([System.Char]34)$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml$([System.Char]34); Set-Location -Path $env:DSC_CFG_ROOT\`$ProjectTitle; Get-Content -Raw -Path '.\01 Eoarchean.ps1' | Invoke-Expression"

#region | Classes/Functions/Variables defined before launching a chronological unit |
Set-Location -Path \
$ProjectTitle = Import-Clixml -Path "$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml";
${.s} = "$env:DSC_CFG_ROOT\$ProjectTitle\Dot-Sourced Structural Data"

. "$PSHOME\Lightweight Functions.ps1"
. "$PSHOME\Variables of Importance.ps1"
. "$PSHOME\Node Mgmt NetIPInterface CNAMEs.ps1"
. "$PSHOME\Type Accelerator Instance.ps1"
. "$PSHOME\Class Definitions\Windows Server Image Index.ps1"
. "$PSHOME\Class Definitions\Quick Management Cname Conversions.ps1"
. "$PSHOME\Regular Expression Patterns.ps1"
. "$PSHOME\PKI Misc.ps1"
. "$PSHOME\Labels for Active Directory Security Tiers.ps1"
. "$PSHOME\Location - Culture - Geography.ps1"
. "$PSHOME\Constants for Organization Naming that are not directly related to IT operations.ps1"
. "$PSHOME\Certification Authority CommonNames.ps1"
. "$PSHOME\AD Forest and Domain Naming.ps1"
. "$PSHOME\File-based DNS Naming.ps1"
. "$PSHOME\RelativeID and CanonicalName Sets.ps1"
. "$PSHOME\Class Definitions\Adapter Hardware Type.ps1"
# $ConfigurationData frequently references the 
# 'Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface'
# namespace, which is provided by the 'NetTCPIP' module. 
# For this reason, the 'NetTCPIP' module is manually imported. 
$PSModuleInfo = Import-Module 'NetTCPIP' -PassThru -Force
. "$PSHOME\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1"
. "$PSHOME\Volume Letters on VM Instances.ps1"
. "$PSHOME\Class Definitions\User Principal Name-to-SAM Account Name.ps1"
. "$PSHOME\Class Definitions\Chronological Instance Titles.ps1"
$__DirectoryForDscConfigs = Import-Clixml -Path "$env:DSC_CFG_ROOT\CliXmls\__DirectoryForDscConfigs.clixml";
ipmo "$env:DSC_CFG_ROOT\$ProjectTitle\A0\HereStringConversionModule.psm1"

$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)

#${Global CNG CHA} = [System.Security.Cryptography.HashAlgorithmName]::SHA256 | Select-Object -ExpandProperty 'Name'
#${Global CNG CHA} = [System.Security.Cryptography.HashAlgorithmName]::SHA512 | Select-Object -ExpandProperty 'Name'
${Classical Root CA Name} = ${Root CA Name}

# Imported to enable classes provided by PSPKI module
Import-Module -Name 'PSPKI' -Cmdlet 'New-SelfSignedCertificateEx' -RequiredVersion '4.4.1'

${Latest Variables File} = Get-ChildItem -Path "$env:DSC_CFG_ROOT\CliXmls\Variables *.clixml" | Sort-Object -Property 'LastWriteTime' -Descending | Select-Object -First 1
${Latest Variables} = Import-CliXml -Path ${Latest Variables File}.FullName
#endregion
#region | Set Dot-Sourced DSC Resource Instance File as Read/Write and Delete |
$Paths = $(
  "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
  "${.s}\Security Logging PowerShell 5.1-Overkill.ps1"
  "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
  "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
  "${.s}\Environment Variable Definitions.ps1"
  "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
  "${.s}\One-time Write of VM Switch UUID.ps1"
  "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
  "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
  "${.s}\File-based Predefined non-Random Variables.ps1"
  "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
  "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
  "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
  "${.s}\Power Plan on instances of Desktop Experience.ps1"
  "${.s}\Time Zone via DSC + System Time via GPO.ps1"
  "${.s}\Execution Policy-Multiple Scopes.ps1"
  "${.s}\Ransomware Deployment Protocol (RDP).ps1"
  "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
  "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
  "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
  "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
  #"${.s}\Immutable IPv4 Reservations.ps1"
  "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
  "${.s}\Formulate Default Gateway Components.ps1"
  "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
  "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
  "${.s}\Non-System .vhdx File-System Objects.ps1"
  "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
  "${.s}\Accumulated System VHDX Cascades.ps1"
  #"${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1"
  "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
  "${.s}\Virtual Switch Clade 00.ps1"
  "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
  "${.s}\Reboot after ComputerName Update.ps1"
  "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
  "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
  "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
  "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
  "${.s}\Hyper-V VM + Components (Version 1).ps1"
  "${.s}\Hyper-V VM + Components (Version 2).ps1"
  "${.s}\Hyper-V VM + Components (Version 3).ps1"
  "${.s}\Hyper-V VM + Components (Version Q).ps1"

  "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
  "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
  "${.s}\WinPE 2026-09-Archive Extraction.ps1"
  "${.s}\WinPE 2026-09-Offline Installation.ps1"
)
$Paths | ForEach-Object -Process {if (Test-Path -Path $_) {Set-FileAsWriteReadAndDelete -Path $_}}
#endregion
#region | Trackers |
$InstanceIndex = '01'; $InstanceChrono = 'Eoarchean'; #$InstanceDesc = 'x'
#$InstanceName = 'x_' + $InstanceIndex + '_' + $InstanceChrono + '__' + $($InstanceDesc -replace '[^\w\.-]','_') # $($InstanceDesc -replace '\W','_') 
$InstanceName = 'x_' + $InstanceIndex + '_' + $InstanceChrono
$InstanceFolderName = $InstanceIndex + ' ' + $InstanceChrono # + ' ' + $InstanceDesc
${DSC ReRun ID} = [System.String]::Format('{0:yyyy}-{0:MMdd}-{0:HH}{0:mm}-{0:ss}',[System.DateTime]::Now)

$Configuration_Document_Instance_Name = $InstanceName + '.' + ${DSC ReRun ID}
#$LCM_InstanceName = 'LCM_' + $InstanceIndex + '_' + $InstanceChrono + '__' + $($InstanceDesc -replace '[^\w\.-]','_') # $($InstanceDesc -replace '\W','_') 
$LCM_InstanceName = 'LCM_' + $InstanceIndex + '_' + $InstanceChrono
$LCM_Configuration_Document_Instance_Name = "LCM_" + $Configuration_Document_Instance_Name

$path = "$env:MOFs\$InstanceFolderName"; 
try {$OutputFolder = Get-Item -Path $path -ErrorAction 'Stop'} catch {$OutputFolder = New-Item -Path $path -ItemType 'Directory' -Force}
#endregion
#region | $ConfigurationData |
Write-Host -Object "Launching `${Define ConfigurationData Variable} scriptblock..." -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
${Begin ConfigurationData Confirmation} = [System.DateTime]::Now
${Begin ConfigurationData Prep} = [System.DateTime]::Now
$parentFolder = [System.IO.DirectoryInfo](Resolve-Path -Path "${.s}\.." | Select-Object -ExpandProperty 'Path')
${Define ConfigurationData Variable Here-String Precursor File Path} = "$parentFolder\Define ConfigurationData Variable Here-String File-System Object.ps1"
${Define ConfigurationData Variable Here-String Precursor} = Get-Content -Path ${Define ConfigurationData Variable Here-String Precursor File Path} -Raw
${Define ConfigurationData Variable Here-String} = ${Define ConfigurationData Variable Here-String Precursor} -replace '%_Configuration_Document_Instance_Name_%',$Configuration_Document_Instance_Name
${Define ConfigurationData Variable} = [ScriptBlock]::Create(${Define ConfigurationData Variable Here-String})
$rfc = $(rFc); $Cycle0Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle0End = [System.DateTime]::Now; $ts = $Cycle0End - $Cycle0Start; Write-Host -Object "c0 $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $rfc
$rfc = $(rFc); $Cycle1Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle1End = [System.DateTime]::Now; $ts = $Cycle1End - $Cycle1Start; Write-Host -Object "c1 $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $rfc
# What specifically is requiring a 3rd run? The 'Hyper-V Virtual Network Adapter Definitions'!
$rfc = $(rFc); $Cycle2Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle2End = [System.DateTime]::Now; $ts = $Cycle2End - $Cycle2Start; Write-Host -Object "c2 $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $rfc
${Finish ConfigurationData Prep} = [System.DateTime]::Now
$ts = ${Finish ConfigurationData Prep} - ${Begin ConfigurationData Prep}
Write-Host -Object "  Time to define `$ConfigurationData ---> $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
#endregion
#region | LCM |
${time_begin LCM} = [System.DateTime]::Now
#region | "Local Configuration Manager-Settings MetaResource with System account.ps1" |
$path = "${.s}\IL-System\Local Configuration Manager-Settings MetaResource with System account.ps1"
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
#endregion
#region | "Local Configuration Manager-SignatureValidation MetaResource with System account.ps1" |
$path = "${.s}\IL-System\Local Configuration Manager-SignatureValidation MetaResource with System account.ps1"
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
#endregion
[System.Management.Automation.DscLocalConfigurationManagerAttribute()] Configuration $LCM_InstanceName {
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    . "${.s}\IL-System\Local Configuration Manager-Settings MetaResource with System account.ps1"
    . "${.s}\IL-System\Local Configuration Manager-SignatureValidation MetaResource with System account.ps1"
  }
}
$lcmHT = @{
  InstanceName      = $LCM_InstanceName
  OutputPath        = "$OutputFolder"
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
Invoke-Expression -Verbose:$true -Command "$LCM_InstanceName @lcmHT"
Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $lcmHT['OutputPath'] -Force
${time_end LCM} = [System.DateTime]::Now
$ts = ${time_end LCM} - ${time_begin LCM}; Write-Host -Object "  LCM $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | PreConfigurations |
#region | "Security Logging PowerShell 5.1-Strict.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Security Logging PowerShell 5.1-Base Instances with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Security Logging PowerShell 5.1-Overkill.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '#Delete_To_Implement_Excessive_Windows_PowerShell_Security_Logging#',''
$path = "${.s}\Security Logging PowerShell 5.1-Overkill.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Enable BuiltIn Administrator on instances of Desktop Experience.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Enable BuiltIn Administrator on instances of Desktop Experience with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Environment Variable Definitions.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Environment Variable Definitions with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Environment Variable Definitions.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Directory Tree inside DSC_CFG_ROOT.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Directory Tree inside DSC_CFG_ROOT with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Preboots Directory Set on DSC Authoring Station.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Preboots Directory Set on DSC Authoring Station with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "One-time Write of VM Switch UUID.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\One-time Write of VM Switch UUID with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\One-time Write of VM Switch UUID.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames% with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "File-based Predefined non-Random Variables.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\File-based Predefined non-Random Variables with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\File-based Predefined non-Random Variables.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings with System account.ps1"
${Here-String} = ${Here-String Precursor} -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
# Don't implement this 'Credential' attribute for the xService resource 
# Incompatible with the 'BuiltInAccount' attribute. 
# ${Here-String} = ${Here-String Precursor} -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' -replace '\s#Credential',' Credential'
$path = "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "NVMe Native Support on Server 2025-Enable.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\NVMe Native Support on Server 2025-Enable with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "UAC (User Account Control) on instances of Desktop Experience.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\UAC (User Account Control) on instances of Desktop Experience with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Power Plan on instances of Desktop Experience.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Power Plan on instances of Desktop Experience with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Power Plan on instances of Desktop Experience.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Time Zone via DSC + System Time via GPO.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Time Zone via DSC + System Time via GPO with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Time Zone via DSC + System Time via GPO.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Execution Policy-Multiple Scopes.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Execution Policy-Multiple Scopes with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Execution Policy-Multiple Scopes.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Ransomware Deployment Protocol (RDP).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Ransomware Deployment Protocol (RDP) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Ransomware Deployment Protocol (RDP).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "IE Enhanced Security Configuration on instances of Desktop Experience.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\IE Enhanced Security Configuration on instances of Desktop Experience with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Catalog of pre-PKI X.509v3 Certificates.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Catalog of pre-PKI X.509v3 Certificates with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "MAC Address Set v3 on Unclustered Hyper-V Host.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\MAC Address Set v3 on Unclustered Hyper-V Host with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "One-time Write of VLAN Title and New Random VLAN ID.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\One-time Write of VLAN Title and New Random VLAN ID with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Immutable IPv4 Reservations.ps1" |
<#
  ${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Immutable IPv4 Reservations with System account.ps1"
  ${Here-String} = ${Here-String Precursor} `
    -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
    -replace '\s#Credential',' Credential'
  $path = "${.s}\Immutable IPv4 Reservations.ps1"
  Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
  Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
  Remove-Variable -Name 'Here-String Precursor','Here-String'
#>
#endregion
#region | "Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2 with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Firewall-Allow Inbound HTTPS-secured WinRM.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Firewall-Allow Inbound HTTPS-secured WinRM with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Permissions Entries of WMI Namespaces on Remote Machines.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Permissions Entries of WMI Namespaces on Remote Machines with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Non-System .vhdx File-System Objects.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Non-System .vhdx File-System Objects with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Non-System .vhdx File-System Objects.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Windows Features, Roles, and Role Services-! Blank DependsOn.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Windows Features, Roles, and Role Services-! Blank DependsOn with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion

#region | "Accumulated System VHDX Cascades.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Accumulated System VHDX Cascades with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Accumulated System VHDX Cascades.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" |
<#
  ${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root with System account.ps1"
  ${Here-String} = ${Here-String Precursor} `
    -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
    -replace '\s#Credential',' Credential'
  $path = "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1"
  Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
  Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
  Remove-Variable -Name 'Here-String Precursor','Here-String'
#>
#endregion
#region | "Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Network Refined v2 with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '#%_NO_Unspecified_MediaType_%','' `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Virtual Switch Clade 00.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Virtual Switch Clade 00 with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Virtual Switch Clade 00.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Reboot after ComputerName Update.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Reboot after ComputerName Update with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Reboot after ComputerName Update.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\WinRM Part 2-HTTPS-Protected PowerShell Remoting with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Network Refined v2-Abstraction-based Network Adapters ONLY.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Network Refined v2 with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '#%_Unspecified_MediaType_ONLY_%','' `
  -replace "$([System.Char]39)Dns Client Global Setting$([System.Char]39)","$([System.Char]39)_Dns Client Global Setting$([System.Char]39)" `
  -replace "$([System.Char]39)Hosts File Entry Collection$([System.Char]39)","$([System.Char]39)_Hosts File Entry Collection$([System.Char]39)" `
  -replace "$([System.Char]39)Windows Internet Name Service$([System.Char]39)","$([System.Char]39)_Windows Internet Name Service$([System.Char]39)" `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Hypervisor Config without Live Migration on UnClustered Hyper-V Host with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential'
$path = "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion

#region | "Hyper-V VM + Components (Version 1).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Hyper-V VM + Components (Version 1) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Hyper-V VM + Components (Version 1).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Hyper-V VM + Components (Version 2).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Hyper-V VM + Components (Version 2) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Hyper-V VM + Components (Version 2).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Hyper-V VM + Components (Version 3).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Hyper-V VM + Components (Version 3) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Hyper-V VM + Components (Version 3).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Hyper-V VM + Components (Version Q).ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Hyper-V VM + Components (Version Q) with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Hyper-V VM + Components (Version Q).ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion


#region | "Windows ADK 2026-09-Archive Extraction.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Windows ADK 2026-09-Archive Extraction with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "Windows ADK 2026-09-Offline Installation.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Windows ADK 2026-09-Offline Installation with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "WinPE 2026-09-Archive Extraction.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\WinPE 2026-09-Archive Extraction with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\WinPE 2026-09-Archive Extraction.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "WinPE 2026-09-Offline Installation.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\WinPE 2026-09-Offline Installation with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\WinPE 2026-09-Offline Installation.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion


#endregion


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion


#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#
#region | Write unattend.xml/autounattend.xml file to Preboots Directory |
${Node Configuration Hashtables} = $ConfigurationData.AllNodes.Where({$_.SubEmpire -eq 'Windows Server'})
foreach (${Node Configuration Hashtable} in ${Node Configuration Hashtables}) {
  #region | Node-Specific Variables | Temporary File | XML Writer Settings |
  ${Config Target Mgmt Cname} = ${Node Configuration Hashtable}.NodeMgmtCname

  $UserName = [QuickMgmtCnameConversion]::Un(${Config Target Mgmt Cname})
  $DisplayName = [QuickMgmtCnameConversion]::UnDisp(${Config Target Mgmt Cname})
  $Description = [QuickMgmtCnameConversion]::UnDesc(${Config Target Mgmt Cname})
  $EncodedPw = [QuickMgmtCnameConversion]::Pw(${Config Target Mgmt Cname})

  ${Windows Server Image Index-XML} = ${Node Configuration Hashtable}.'Windows Server Image Index'
  #   ${offlineImage Xml Element OS Edition Code} = switch (${Windows Server Image Index-XML}) {
  #     '1' {'SERVERSTANDARDCORE'}
  #     '2' {'SERVERSTANDARD'}
  #     '3' {'SERVERDATACENTERCORE'}
  #     '4' {'SERVERDATACENTER'}
  #   }
  ${offlineImage Xml Element OS Edition Code} = [System.Int32]${Windows Server Image Index-XML}
  ${offlineImage cpi source} = "wim:c:/users/$(($UserName -replace ' ',$([System.Char]37 + ('{0:x}' -f [System.Int32][System.Char]' '))).ToLower())/install.wim$([System.Char]35)Windows Server 2025 ${offlineImage Xml Element OS Edition Code}"

  $wcmNamespaceUrl = 'http://schemas.microsoft.com/WMIConfig/2002/State'

  # Temporary File
  $tempfile = New-TemporaryFile
  $XmlFile = Rename-Item -Path "$tempfile" -NewName $($tempfile.BaseName + '.xml') -PassThru

  # XML Writer Settings
  $XmlWriterSettings = [System.Xml.XmlWriterSettings]::New()
  $XmlWriterSettings.Indent = $true
  $XmlWriter = [System.Xml.XmlWriter]::Create($XmlFile.FullName,$XmlWriterSettings)
  #endregion

  #region | Storage Spaces Virtual Disks (SSVDs) are defined in part by node-specific .clixml files |
  if ( # a VM running Windows Server |
    ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
      $_.Life          -eq $true       -and `
      $_.SuperEmpire   -eq 'Microsoft' -and `
      $_.Empire        -eq 'VM'        -and `
      $_.SubEmpire     -eq 'Windows Server'
    }).NodeMgmtCname
  ) {
    ${OS-level non-system disks} = ${Node Configuration Hashtable}.'OS-level non-system disks'
    # Rename current 'OS-level non-system disks.clixml' file, if present |
    if (Test-Path -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\OS-level non-system disks.clixml") {
      Rename-Item -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\OS-level non-system disks.clixml" -NewName "OS-level non-system disks $(Call-DateVar).clixml"
    }
    # save .clixml file to local file system
    Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\OS-level non-system disks.clixml" -InputObject (${OS-level non-system disks})

    ${OS-level non-system disks in SSVD} = ${OS-level non-system disks} | Where-Object -FilterScript {$_.'Storage Resiliency Reference' -eq [StorageResiliencyReference]::SSVD}
    ${SSVD UniqueID .txt File Paths} = ${OS-level non-system disks in SSVD}.'Text File with UniqueId'.DestinationPath
    if ($null -ne ${SSVD UniqueID .txt File Paths}) {
      ${SSVD UniqueIDs} = Get-Content -Path ${SSVD UniqueID .txt File Paths}
      # Rename current 'SSVD UniqueIDs.clixml' file, if present |
      if (Test-Path -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\SSVD UniqueIDs.clixml") {
        Rename-Item -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\SSVD UniqueIDs.clixml" -NewName "SSVD UniqueIDs $(Call-DateVar).clixml"
      }
      # save .clixml file to local file system
      Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\SSVD UniqueIDs.clixml" -InputObject (${SSVD UniqueIDs})

      ${Abstract Structures of Storage Spaces Virtual Disks} = ${Node Configuration Hashtable}.'Abstract Structures of Storage Spaces Virtual Disks'
      # Rename current 'Abstract Structures of Storage Spaces Virtual Disks.clixml' file, if present |
      if (Test-Path -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml") {
        Rename-Item -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml" -NewName "Abstract Structures of Storage Spaces Virtual Disks $(Call-DateVar).clixml"
      }
      # save .clixml file to local file system
      Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml" -InputObject (${Abstract Structures of Storage Spaces Virtual Disks})
    }
  }
  #endregion
  
  #region | XML Writer |
  $XmlWriter.WriteStartDocument()
    $XmlWriter.WriteStartElement('unattend','urn:schemas-microsoft-com:unattend')

    #region | Environment Data Filtering Structure Reference |
    if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host |
      ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
        $_.Life          -eq $true            -and `
        $_.SuperEmpire   -eq 'Microsoft'      -and `
        $_.Empire        -eq 'PM'             -and `
        $_.SubEmpire     -eq 'Windows Server' -and `
        $_.SuperDominion -match '^Yes '       -and `
        $_.Dominion      -eq 'Hyper-V'        -and `
        $_.Kingdom       -eq 'Non-HA'         -and `
        $_.Species       -eq 'Primordial Hyper-V Host'
      }).NodeMgmtCname
    ) {}
    if ( # any VM running Windows Server |
      ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
        $_.Life          -eq $true            -and `
        $_.SuperEmpire   -eq 'Microsoft'      -and `
        $_.Empire        -eq 'VM'             -and `
        $_.SubEmpire     -eq 'Windows Server'
      }).NodeMgmtCname
    ) {}
    if ( # Server Core |
      ! (-not (${Windows Server Image Index-XML} % 2))
    ) {}
    if ( # Desktop Experience |
      -not (${Windows Server Image Index-XML} % 2)
    ) {}
    if ( # VM instance of Windows Server running Desktop Experience |
      (
        ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
          $_.Life          -eq $true            -and `
          $_.SuperEmpire   -eq 'Microsoft'      -and `
          $_.Empire        -eq 'VM'             -and `
          $_.SubEmpire     -eq 'Windows Server'
        }).NodeMgmtCname
      ) -and (
        -not (${Windows Server Image Index-XML} % 2)
      )
    ) {}
    if ( # Bare-metal instance of Windows Server running Desktop Experience |
      (
        ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
          $_.Life          -eq $true            -and `
          $_.SuperEmpire   -eq 'Microsoft'      -and `
          $_.Empire        -eq 'PM'             -and `
          $_.SubEmpire     -eq 'Windows Server'
        }).NodeMgmtCname
      ) -and (
        -not (${Windows Server Image Index-XML} % 2)
      )
    ) {}
    if ( # computer is influenced by DSC |
      ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
        $_.Life -eq $true
      }).NodeMgmtCname
    ) {}
    if ( # Bare-metal instance of Windows Server running Desktop Experience |
      (
        ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
          $_.Life          -eq $true            -and `
          $_.SuperEmpire   -eq 'Microsoft'      -and `
          $_.Empire        -eq 'PM'             -and `
          $_.SubEmpire     -eq 'Windows Server'
        }).NodeMgmtCname
      ) -and (
        -not (${Windows Server Image Index-XML} % 2)
      )
    ) {}
    #endregion

    #region | settings |
      #region | settings | pass = generalize |
      <# Delete This Eventually |
        if ( # any VM running Windows Server |
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $true            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('settings')
            $XmlWriter.WriteAttributeString('pass','generalize')

            #region | settings | pass = generalize | component | name = Microsoft-Windows-Shell-Setup |
            $XmlWriter.WriteStartElement('component')
              $XmlWriter.WriteAttributeString('name','Microsoft-Windows-Shell-Setup')
              $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
              $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
              $XmlWriter.WriteAttributeString('language','neutral')
              $XmlWriter.WriteAttributeString('versionScope','nonSxS')
              $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
              $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
              $XmlWriter.WriteElementString('DoNotCleanTaskBar',"false")
            $XmlWriter.WriteEndElement()
            #endregion

          $XmlWriter.WriteEndElement()
        }
      #>
      #endregion

      #region | settings | pass = specialize |
        $XmlWriter.WriteStartElement('settings')
          $XmlWriter.WriteAttributeString('pass','specialize')

          #region | settings | pass = specialize | component | name = Microsoft-Windows-Deployment |
          $XmlWriter.WriteStartElement('component')
            $XmlWriter.WriteAttributeString('name','Microsoft-Windows-Deployment')
            $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
            $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
            $XmlWriter.WriteAttributeString('language','neutral')
            $XmlWriter.WriteAttributeString('versionScope','nonSxS')
            $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
            $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
            $XmlWriter.WriteStartElement('RunSynchronous')

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"pause, and run the exec policy + ExtractScripts scripts.")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "pause;"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"set machine-wide execution policy.")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "Set-ExecutionPolicy "
                    "-ExecutionPolicy $([System.Char]39)RemoteSigned$([System.Char]39) "
                    "-Scope $([System.Char]39)LocalMachine$([System.Char]39) "
                    "-Verbose "
                    "-Force"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"pause, and run the exec policy + ExtractScripts scripts.")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "pause;"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Define unattend xml featuring child element titled Extensions. ExtractScript, a child of Extensions, is a here-string that gets converted to ScBk and then executed.")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "`$xml=[xml]::new(); "
                    "`$xml.Load('C:\Windows\Panther\unattend.xml'); "
                    "`$sb = [ScriptBlock]::Create(`$xml.unattend.Extensions.ExtractScript); "
                    "Invoke-Command -ArgumentList `$xml -ScriptBlock `$sb"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              <#
              #>

              if ( # any VM running Windows Server |
                ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                  $_.Life          -eq $false            -and `
                  $_.SuperEmpire   -eq 'Microsoft'      -and `
                  $_.Empire        -eq 'VM'             -and `
                  $_.SubEmpire     -eq 'Windows Server'
                }).NodeMgmtCname
              ) {
                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 1'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 2'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 3'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 4'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 5'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 6'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 7'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 8'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 9'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 10'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 11'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()

                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 12'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()
              }

              if ( # any VM running Windows Server |
                ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                  $_.Life          -eq $false            -and `
                  $_.SuperEmpire   -eq 'Microsoft'      -and `
                  $_.Empire        -eq 'VM'             -and `
                  $_.SubEmpire     -eq 'Windows Server'
                }).NodeMgmtCname
              ) {
                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"pause 10 seconds")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Write-Host -Object 'ten second pause. Index = 1'; Start-Sleep 10"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()
              }

              if ( # any VM running Windows Server |
                ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                  $_.Life          -eq $false            -and `
                  $_.SuperEmpire   -eq 'Microsoft'      -and `
                  $_.Empire        -eq 'VM'             -and `
                  $_.SubEmpire     -eq 'Windows Server'
                }).NodeMgmtCname
              ) {
                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"lets see if StorageSpaces1 works.")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Get-Content "
                      "-Raw "
                      "-Path "
                      "$([System.Char]39)C:\Windows\Setup\Scripts\StorageSpaces1.ps1$([System.Char]39) "
                      "| "
                      "Invoke-Expression "
                      "-Verbose"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()
              }

              if ( # any VM running Windows Server |
                ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                  $_.Life          -eq $false            -and `
                  $_.SuperEmpire   -eq 'Microsoft'      -and `
                  $_.Empire        -eq 'VM'             -and `
                  $_.SubEmpire     -eq 'Windows Server'
                }).NodeMgmtCname
              ) {
                $XmlWriter.WriteStartElement('RunSynchronousCommand')
                  $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                  $XmlWriter.WriteElementString('Description',"machine-scope env vars")
                  $XmlWriter.WriteElementString('Path',$(
                    -join @(
                      "powershell.exe "
                      "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                      "-NoProfile "
                      "-Command "
                      $([System.Char]34)
                      "Get-Content "
                      "-Raw "
                      "-Path "
                      "$([System.Char]39)C:\Windows\Setup\Scripts\Environment Variables at System-Level.ps1$([System.Char]39) "
                      "| "
                      "Invoke-Expression "
                      "-Verbose"
                      $([System.Char]34)
                    )
                  ))
                $XmlWriter.WriteEndElement()
              }

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Scriptblocks within Specialize.ps1 are executed in 'NT Authority\System' context.")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "Get-Content "
                    "-Raw "
                    "-Path "
                    "$([System.Char]39)C:\Windows\Setup\Scripts\Specialize.ps1$([System.Char]39) "
                    "| "
                    "Invoke-Expression "
                    "-Verbose"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Mount the 'C:\Users\Default\NTUSER.DAT' database to load the HKU\DefaultUser hive")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "reg.exe "
                    "load "
                    "$([System.Char]34)HKU\DefaultUser$([System.Char]34) "
                    "$([System.Char]34)C:\Users\Default\NTUSER.DAT$([System.Char]34)"
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Execute DefaultUser.ps1")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-NoProfile "
                    "-Command "
                    $([System.Char]34)
                    "Get-Content "
                    "-Raw "
                    "-Path "
                    "$([System.Char]39)C:\Windows\Setup\Scripts\DefaultUser.ps1$([System.Char]39) "
                    "| "
                    "Invoke-Expression "
                    "-Verbose"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Unload the HKU\DefaultUser hive...?")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "reg.exe "
                    "unload "
                    "$([System.Char]34)HKU\DefaultUser$([System.Char]34)"
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('RunSynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Disable built-in Administrator account")
                $XmlWriter.WriteElementString('Path',$(
                  -join @(
                    "cmd.exe "
                    "/c "
                    "net.exe "
                    "user "
                    "Administrator "
                    "/active:no"
                  )
                ))
              $XmlWriter.WriteEndElement()

            $XmlWriter.WriteEndElement()
          $XmlWriter.WriteEndElement()
          #endregion

          #region | settings | pass = specialize | component | name = Microsoft-Windows-ServerManager-SvrMgrNc |
          if ( # Desktop Experience |
            -not (${Windows Server Image Index-XML} % 2)
          ) {
            $XmlWriter.WriteStartElement('component')
              $XmlWriter.WriteAttributeString('name','Microsoft-Windows-ServerManager-SvrMgrNc')
              $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
              $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
              $XmlWriter.WriteAttributeString('language','neutral')
              $XmlWriter.WriteAttributeString('versionScope','nonSxS')
              $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
              $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
              $XmlWriter.WriteElementString('DoNotOpenServerManagerAtLogon','true')
            $XmlWriter.WriteEndElement()
          }
          #endregion

          #region | settings | pass = specialize | component | name = Microsoft-Windows-Shell-Setup |
          $XmlWriter.WriteStartElement('component')
            $XmlWriter.WriteAttributeString('name','Microsoft-Windows-Shell-Setup')
            $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
            $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
            $XmlWriter.WriteAttributeString('language','neutral')
            $XmlWriter.WriteAttributeString('versionScope','nonSxS')
            $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
            $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
            $XmlWriter.WriteElementString('RegisteredOrganization',${Registered Organization})
            $XmlWriter.WriteElementString('RegisteredOwner',${Registered Owner})
            if ( # Desktop Experience |
              -not (${Windows Server Image Index-XML} % 2)
            ) {$XmlWriter.WriteElementString('DoNotCleanTaskBar','false')}
            $XmlWriter.WriteElementString('TimeZone',$([System.String](Get-TimeZone | Select-Object -ExpandProperty 'StandardName')))
            if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'PM'             -and `
                $_.SubEmpire     -eq 'Windows Server' -and `
                $_.SuperDominion -match '^Yes '       -and `
                $_.Dominion      -eq 'Hyper-V'        -and `
                $_.Kingdom       -eq 'Non-HA'         -and `
                $_.Species       -eq 'Primordial Hyper-V Host'
              }).NodeMgmtCname
            ) {$XmlWriter.WriteElementString('OEMName','Dell')}
            if ( # any VM running Windows Server |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'VM'             -and `
                $_.SubEmpire     -eq 'Windows Server'
              }).NodeMgmtCname
            ) {$XmlWriter.WriteElementString('OEMName','Hyper-V VM')}

          $XmlWriter.WriteEndElement()
          #endregion

          #region | settings | pass = specialize | component | name = Microsoft-Windows-IE-InternetExplorer |
          if ( # Desktop Experience |
            -not (${Windows Server Image Index-XML} % 2)
          ) {
            $XmlWriter.WriteStartElement('component')
              $XmlWriter.WriteAttributeString('name','Microsoft-Windows-IE-InternetExplorer')
              $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
              $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
              $XmlWriter.WriteAttributeString('language','neutral')
              $XmlWriter.WriteAttributeString('versionScope','nonSxS')
              $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
              $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
              $XmlWriter.WriteElementString('Home_Page','about:blank')
              $XmlWriter.WriteElementString('DisableFirstRunWizard','true')
              $XmlWriter.WriteElementString('DisableOOBAccelerators','true')
              $XmlWriter.WriteElementString('DisableDevTools','true')
              $XmlWriter.WriteElementString('LocalIntranetSites',$(
                $Value = (${Registered Organization}).ToLower()
                "http://*.$Value;https://*.$Value"
              ))
              $XmlWriter.WriteElementString('TrustedSites',$(
                $Value = (${Registered Organization}).ToLower()
                "https://*.$Value"
              ))
            $XmlWriter.WriteEndElement()
          }
          #endregion

          #region | settings | pass = specialize | component | name = Microsoft-Windows-International-Core |
          $XmlWriter.WriteStartElement('component')
            $XmlWriter.WriteAttributeString('name','Microsoft-Windows-International-Core')
            $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
            $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
            $XmlWriter.WriteAttributeString('language','neutral')
            $XmlWriter.WriteAttributeString('versionScope','nonSxS')
            $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
            $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
            $XmlWriter.WriteElementString('InputLocale',${InputLocale})
            $XmlWriter.WriteElementString('SystemLocale',${SystemLocale})
            $XmlWriter.WriteElementString('UILanguage',${UILanguage})
            $XmlWriter.WriteElementString('UserLocale',${UserLocale})
          $XmlWriter.WriteEndElement()
          #endregion

        $XmlWriter.WriteEndElement()
      #endregion

      #region | settings | pass = oobeSystem |
      $XmlWriter.WriteStartElement('settings')
        $XmlWriter.WriteAttributeString('pass','oobeSystem')

        #region | settings | pass = oobeSystem | component | name = Microsoft-Windows-International-Core |
        $XmlWriter.WriteStartElement('component')
          $XmlWriter.WriteAttributeString('name','Microsoft-Windows-International-Core')
          $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
          $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
          $XmlWriter.WriteAttributeString('language','neutral')
          $XmlWriter.WriteAttributeString('versionScope','nonSxS')
          $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
          $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')
          $XmlWriter.WriteElementString('InputLocale',${InputLocale})
          $XmlWriter.WriteElementString('SystemLocale',${SystemLocale})
          $XmlWriter.WriteElementString('UILanguage',${UILanguage})
          $XmlWriter.WriteElementString('UserLocale',${UserLocale})
        $XmlWriter.WriteEndElement()

        <# Do we need this if appearing earlier in specialize? 
        #>
        #endregion

        #region | settings | pass = oobeSystem | component | name = Microsoft-Windows-Shell-Setup |
        $XmlWriter.WriteStartElement('component')
          $XmlWriter.WriteAttributeString('name','Microsoft-Windows-Shell-Setup')
          $XmlWriter.WriteAttributeString('processorArchitecture','amd64')
          $XmlWriter.WriteAttributeString('publicKeyToken','31bf3856ad364e35')
          $XmlWriter.WriteAttributeString('language','neutral')
          $XmlWriter.WriteAttributeString('versionScope','nonSxS')
          $XmlWriter.WriteAttributeString('xmlns','wcm', $null,'http://schemas.microsoft.com/WMIConfig/2002/State')
          $XmlWriter.WriteAttributeString('xmlns','xsi', $null,'http://www.w3.org/2001/XMLSchema-instance')

          #region | FirstLogonCommands |
          $XmlWriter.WriteStartElement('FirstLogonCommands')

            #region | Run FirstLogon.ps1 Script |
            $XmlWriter.WriteStartElement('SynchronousCommand')
              $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
              $XmlWriter.WriteElementString('Description',"First logon commands inside FirstLogon.ps1 file.")
              $XmlWriter.WriteElementString('RequiresUserInput',"false")
              $XmlWriter.WriteElementString('CommandLine',$(
                -join @(
                  "powershell.exe "
                  "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                  "-Command "
                  $([System.Char]34)
                  "Get-Content "
                  "-Raw "
                  "-Path "
                  "$([System.Char]39)C:\Windows\Setup\Scripts\FirstLogon.ps1$([System.Char]39) "
                  "| "
                  "Invoke-Expression "
                  "-Verbose"
                  $([System.Char]34)
                )
              ))
            $XmlWriter.WriteEndElement()
            #endregion

            #region | 00 Hadean.ps1 |
            if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host | Burn through 6 rounds of the Hadean pre-document encryption configuration |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'PM'             -and `
                $_.SubEmpire     -eq 'Windows Server' -and `
                $_.SuperDominion -match '^Yes '       -and `
                $_.Dominion      -eq 'Hyper-V'        -and `
                $_.Kingdom       -eq 'Non-HA'         -and `
                $_.Species       -eq 'Primordial Hyper-V Host'
              }).NodeMgmtCname
            ) {
              #region | 6 rounds of '00 Hadean.ps1' |
              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #1 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #2 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #3 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #4 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #5 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #6 of '.\00 Hadean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\00 Hadean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()
              #endregion
            }
            #endregion

            #region | 01 Eoarchean.ps1 |
            if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'PM'             -and `
                $_.SubEmpire     -eq 'Windows Server' -and `
                $_.SuperDominion -match '^Yes '       -and `
                $_.Dominion      -eq 'Hyper-V'        -and `
                $_.Kingdom       -eq 'Non-HA'         -and `
                $_.Species       -eq 'Primordial Hyper-V Host'
              }).NodeMgmtCname
            ) {
              #region | 6 rounds of '01 Eoarchean.ps1' |
              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #1 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #2 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #3 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #4 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #5 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #6 of '.\01 Eoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\01 Eoarchean.ps1$([System.Char]39) | Invoke-Expression"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()
              #endregion
            }
            #endregion

            #region | 02 Paleoarchean.ps1 |
            if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host | Burn through 1 round of the Paleoarchean configuration that writes autounattend.xml/unattend.xml and synthesizes the bootstrap MetaConfig.mof + Pending.mof files for VMs |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'PM'             -and `
                $_.SubEmpire     -eq 'Windows Server' -and `
                $_.SuperDominion -match '^Yes '       -and `
                $_.Dominion      -eq 'Hyper-V'        -and `
                $_.Kingdom       -eq 'Non-HA'         -and `
                $_.Species       -eq 'Primordial Hyper-V Host'
              }).NodeMgmtCname
            ) {
              #region | 1 round of '02 Paleoarchean.ps1' |
              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Round #1 of '.\02 Paleoarchean.ps1'")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Set-Location -Path `$env:DSC_CFG_ROOT\$ProjectTitle; Get-Content -Raw -Path $([System.Char]39).\02 Paleoarchean.ps1$([System.Char]39) | Invoke-Expression -Verbose"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()
              #endregion
            }
            #endregion

            if ( # a VIRTUAL MACHINE instance of WINDOWS SERVER running DESKTOP EXPERIENCE |
              (
                ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                  $_.Life          -eq $true            -and `
                  $_.SuperEmpire   -eq 'Microsoft'      -and `
                  $_.Empire        -eq 'VM'             -and `
                  $_.SubEmpire     -eq 'Windows Server'
                }).NodeMgmtCname
              ) -and (
                -not (${Windows Server Image Index-XML} % 2)
              )
            ) {
              $XmlWriter.WriteStartElement('SynchronousCommand')
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('Description',"Burn through a UserOnce.ps1 just to make sure the commands completed.")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-NoProfile "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "iex "
                    "-Verbose "
                    "-Command "
                    "$([System.Char]39)Get-Content -Raw -Path C:\Windows\Setup\Scripts\UserOnce.ps1$([System.Char]39) "
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()
            }

            if ( # any VM running Windows Server |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'VM'             -and `
                $_.SubEmpire     -eq 'Windows Server'
              }).NodeMgmtCname
            ) {}

            if ( # any VM running Windows Server | Bootstrap MOF-Run 0/1/2/3 |
              ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
                $_.Life          -eq $true            -and `
                $_.SuperEmpire   -eq 'Microsoft'      -and `
                $_.Empire        -eq 'VM'             -and `
                $_.SubEmpire     -eq 'Windows Server'
              }).NodeMgmtCname
            ) {
              $XmlWriter.WriteStartElement('SynchronousCommand'); $XmlWriter.WriteElementString('Description',"Bootstrap MOF-Run 0")
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Start-DscConfiguration -UseExisting -Force -Verbose -Wait; Start-Sleep 5"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand'); $XmlWriter.WriteElementString('Description',"Bootstrap MOF-Run 1")
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Start-DscConfiguration -UseExisting -Force -Verbose -Wait; Start-Sleep 5"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand'); $XmlWriter.WriteElementString('Description',"Bootstrap MOF-Run 2")
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Start-DscConfiguration -UseExisting -Force -Verbose -Wait; Start-Sleep 5"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()

              $XmlWriter.WriteStartElement('SynchronousCommand'); $XmlWriter.WriteElementString('Description',"Bootstrap MOF-Run 3")
                $XmlWriter.WriteElementString('Order',"%_Order_Index_%")
                $XmlWriter.WriteElementString('RequiresUserInput',"false")
                $XmlWriter.WriteElementString('CommandLine',$(
                  -join @(
                    "powershell.exe "
                    "-WindowStyle $([System.Char]34)Normal$([System.Char]34) "
                    "-Command "
                    $([System.Char]34)
                    "Start-DscConfiguration -UseExisting -Force -Verbose -Wait; Start-Sleep 5"
                    $([System.Char]34)
                  )
                ))
              $XmlWriter.WriteEndElement()
            }
          $XmlWriter.WriteEndElement()
          #endregion

          #region | UserAccounts |
          $XmlWriter.WriteStartElement('UserAccounts')
            $XmlWriter.WriteStartElement('LocalAccounts')
              $XmlWriter.WriteStartElement('LocalAccount')
                $XmlWriter.WriteElementString('Name',$UserName)
                $XmlWriter.WriteElementString('Group','Administrators')
                $XmlWriter.WriteElementString('Description',$Description)
                $XmlWriter.WriteElementString('DisplayName',$DisplayName)
                $XmlWriter.WriteStartElement('Password')
                  $XmlWriter.WriteElementString('Value',$EncodedPw)
                  $XmlWriter.WriteElementString('PlainText',"false")
                $XmlWriter.WriteEndElement()
              $XmlWriter.WriteEndElement()
            $XmlWriter.WriteEndElement()
          $XmlWriter.WriteEndElement()
          #endregion

          #region | AutoLogon |
          if ( # DSC Authoring Station / Primordial UnClustered Hyper-V Host | LogonCount = 10 |
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'PM'             -and `
              $_.SubEmpire     -eq 'Windows Server' -and `
              $_.SuperDominion -match '^Yes '       -and `
              $_.Dominion      -eq 'Hyper-V'        -and `
              $_.Kingdom       -eq 'Non-HA'         -and `
              $_.Species       -eq 'Primordial Hyper-V Host'
            }).NodeMgmtCname
          ) {
            $XmlWriter.WriteStartElement('AutoLogon')
              $XmlWriter.WriteElementString('Username',$UserName)
              $XmlWriter.WriteElementString('Enabled',"true")
              $XmlWriter.WriteElementString('LogonCount',"10")
              $XmlWriter.WriteStartElement('Password')
                $XmlWriter.WriteElementString('Value',$EncodedPw)
                $XmlWriter.WriteElementString('PlainText',"false")
              $XmlWriter.WriteEndElement()
            $XmlWriter.WriteEndElement()
          }
          if ( # any VM running Windows Server | LogonCount = 8 |
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) {
            $XmlWriter.WriteStartElement('AutoLogon')
              $XmlWriter.WriteElementString('Username',$UserName)
              $XmlWriter.WriteElementString('Enabled',"true")
              $XmlWriter.WriteElementString('LogonCount','8')
              $XmlWriter.WriteStartElement('Password')
                $XmlWriter.WriteElementString('Value',$EncodedPw)
                $XmlWriter.WriteElementString('PlainText',"false")
              $XmlWriter.WriteEndElement()
            $XmlWriter.WriteEndElement()
          }
          #endregion

          #region | OOBE |
          $XmlWriter.WriteStartElement('OOBE')
            $XmlWriter.WriteElementString('HideEULAPage','true')
            $XmlWriter.WriteElementString('HideWirelessSetupInOOBE','true')
            $XmlWriter.WriteElementString('HideOnlineAccountScreens','true')
          $XmlWriter.WriteEndElement()
          #endregion

        $XmlWriter.WriteEndElement()
        #endregion
      $XmlWriter.WriteEndElement()
      #endregion
    #endregion

    #region | Extensions |
    $XmlWriter.WriteStartElement('Extensions','https://schneegans.de/windows/unattend-generator/')
      #region | ExtractScript here-string for PowerShell scriptblock |
      ${ExtractScript Here-String} = $( 
        #region |  |

        #region |  |
        "`n"
        "`t`t`tparam ([System.Xml.XmlDocument]`$XmlDocument)`n"
        "`t`t`t`n"
        "`t`t`t# Write to filesystem the contents of each `$XmlDocument.unattend.Extensions.File element: `n"
        "`t`t`tforeach (`$file in `$XmlDocument.unattend.Extensions.File) {`n"
        "`t`t`t  `$path = [System.Environment]::ExpandEnvironmentVariables(`n"
        "`t`t`t    `$file.GetAttribute($([System.Char]39)path$([System.Char]39))`n"
        "`t`t`t  )`n"
        "`t`t`t  mkdir -Path (`$path | Split-Path -Parent) -ErrorAction $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  `$content = `$file.InnerText.Trim()`n"
        "`t`t`t  if (`$file.GetAttribute($([System.Char]39)transformation$([System.Char]39)) -ieq $([System.Char]39)Base64$([System.Char]39)) {`n"
        "`t`t`t    [System.IO.File]::WriteAllBytes(`$path, [System.Convert]::FromBase64String(`$content))`n"
        "`t`t`t  } else {`n"
        "`t`t`t    `$encoding = switch ([System.IO.Path]::GetExtension(`$path)) {`n"
        "`t`t`t      {`$_ -in $([System.Char]39).ps1$([System.Char]39),$([System.Char]39).xml$([System.Char]39)}       {[System.Text.Encoding]::UTF8}`n"
        "`t`t`t      {`$_ -in $([System.Char]39).reg$([System.Char]39),$([System.Char]39).vbs$([System.Char]39),$([System.Char]39).js$([System.Char]39)} {[System.Text.UnicodeEncoding]::New(`$false,`$true)}`n"
        "`t`t`t      default                      {[System.Text.Encoding]::Default}`n"
        "`t`t`t    }`n"
        "`t`t`t    [System.IO.File]::WriteAllBytes(`$path,(`$encoding.GetPreamble() + `$encoding.GetBytes(`$content)))`n"
        "`t`t`t  }`n"
        "`t`t`t}`n`t`t"
        "`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8
          param ([System.Xml.XmlDocument]$XmlDocument)

          # Write to filesystem the contents of each $XmlDocument.unattend.Extensions.File element: 
          foreach ($file in $XmlDocument.unattend.Extensions.File) {
            $path = [System.Environment]::ExpandEnvironmentVariables(
              $file.GetAttribute('path')
            )
            mkdir -Path ($path | Split-Path -Parent) -ErrorAction 'SilentlyContinue'
            $content = $file.InnerText.Trim()
            if ($file.GetAttribute('transformation') -ieq 'Base64') {
              [System.IO.File]::WriteAllBytes($path, [System.Convert]::FromBase64String($content))
            } else {
              $encoding = switch ([System.IO.Path]::GetExtension($path)) {
                {$_ -in '.ps1','.xml'}       {[System.Text.Encoding]::UTF8}
                {$_ -in '.reg','.vbs','.js'} {[System.Text.UnicodeEncoding]::New($false,$true)}
                default                      {[System.Text.Encoding]::Default}
              }
              [System.IO.File]::WriteAllBytes($path,($encoding.GetPreamble() + $encoding.GetBytes($content)))
            }
          }
        } | Out-Null
      ) -join ''

      $XmlWriter.WriteElementString('ExtractScript',${ExtractScript Here-String})
      #endregion

      #region | StorageSpaces1.ps1 |
      if ( # any VM running Windows Server | 
        ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
          $_.Life          -eq $false            -and `
          $_.SuperEmpire   -eq 'Microsoft'      -and `
          $_.Empire        -eq 'VM'             -and `
          $_.SubEmpire     -eq 'Windows Server'
        }).NodeMgmtCname
      ) {
        ${Storage Pool Names} = ${Node Configuration Hashtable}.'Abstract Structures of Storage Spaces Virtual Disks'.'StoragePoolFriendlyName' | Sort-Object | Get-Unique
        ${Abstract Structures of Storage Spaces Virtual Disks} = ${Node Configuration Hashtable}.'Abstract Structures of Storage Spaces Virtual Disks'
        if ($null -ne ${Abstract Structures of Storage Spaces Virtual Disks}) {
          ${File StorageSpaces1.ps1 Here-String} = $(
            #region |  |

            #region |  |
            "`n"
            "`t`t`t& {`n"
            "`t`t`t  #. $([System.Char]34)`$PSHOME\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1$([System.Char]34)`n"
            "`t`t`t  #`${OS-level non-system disks} = Import-CliXml -Path $([System.Char]39)C:\Windows\Setup\Scripts\CliXmls\OS-level non-system disks.clixml$([System.Char]39)`n"
            "`t`t`t  #`${OS-level non-system disks} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\OS-level non-system disks.clixml$([System.Char]34)`n"
            "`t`t`t  #`${OS-level non-system disks in SSVD} = `${OS-level non-system disks} | Where-Object -FilterScript {`$_.$([System.Char]39)Storage Resiliency Reference$([System.Char]39) -eq [StorageResiliencyReference]::SSVD}`n"
            "`t`t`t  #`${SSVD UniqueID .txt File Paths} = `${OS-level non-system disks in SSVD}.$([System.Char]39)Text File with UniqueId$([System.Char]39).DestinationPath`n"
            "`t`t`t  #`${SSVD UniqueIDs} = Get-Content -Path `${SSVD UniqueID .txt File Paths}`n"
            "`t`t`t  `${SSVD UniqueIDs} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\SSVD UniqueIDs.clixml$([System.Char]34)`n"
            "`t`t`t`n"
            "`t`t`t  `${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {`n"
            "`t`t`t    `${SSVD UniqueIDs} -contains `$_.UniqueId -and $([System.Char]96)`n"
            "`t`t`t    `$_.CanPool        -eq       `$true`n"
            "`t`t`t  }`n"
            "`t`t`t  if (`${Physical Disks for Pooling} -eq `$null) {`n"
            "`t`t`t    break`n"
            "`t`t`t  }`n"
            "`t`t`t  `$InputHT = @{`n"
            "`t`t`t    FriendlyName                 = $([System.Char]39)Storage Pool$([System.Char]39)`n"
            "`t`t`t    StorageSubSystemUniqueId     = `$((Get-StorageSubSystem).UniqueId)`n"
            "`t`t`t    PhysicalDisks                = `${Physical Disks for Pooling}`n"
            "`t`t`t    ProvisioningTypeDefault      = $([System.Char]39)Thin$([System.Char]39)`n"
            "`t`t`t    ResiliencySettingNameDefault = $([System.Char]39)Parity$([System.Char]39)`n"
            "`t`t`t    Verbose                      = `$true`n"
            "`t`t`t  }`n"
            "`t`t`t  `${Storage Pool} = New-StoragePool @InputHT`n"
            "`t`t`t`n"
            "`t`t`t  #`${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path $([System.Char]39)C:\Windows\Setup\Scripts\Abstract Structures of Storage Spaces Virtual Disks.clixml$([System.Char]39)`n"
            "`t`t`t  `${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml$([System.Char]34)`n"
            "`t`t`t  foreach (`${Abstract Structure of Storage Spaces Virtual Disk} in `${Abstract Structures of Storage Spaces Virtual Disks}) {`n"
            "`t`t`t    `$InputHT = @{`n"
            "`t`t`t      FriendlyName            = `${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName`n"
            "`t`t`t      ResiliencySettingName   = `${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName`n"
            "`t`t`t      StoragePoolFriendlyName = `${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName`n"
            "`t`t`t      ProvisioningType        = `${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType`n"
            "`t`t`t      Size                    = `${Abstract Structure of Storage Spaces Virtual Disk}.Size`n"
            "`t`t`t      Verbose                 = `$true`n"
            "`t`t`t    }`n"
            "`t`t`t    `${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT`n"
            "`t`t`t    Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsOffline `$false -Verbose`n"
            "`t`t`t    Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle $([System.Char]39)GPT$([System.Char]39) -Verbose`n"
            "`t`t`t    Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly `$false -Verbose`n"
            "`t`t`t    `${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose`n"
            "`t`t`t    `${New File System Label} = `${Abstract Structure of Storage Spaces Virtual Disk}.$([System.Char]39)Volume Label$([System.Char]39)`n"
            "`t`t`t    `${Volume Virtual Disk CIM Instance} = `${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel `${New File System Label} -Verbose`n"
            "`t`t`t`n"
            "`t`t`t    `${Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} -Verbose`n"
            "`t`t`t    Export-CliXml -Path $([System.Char]34)`$env:WinDir\..\`${New File System Label} Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Disk CIM Instance}) -Verbose`n"
            "`t`t`t    `${Partition Disk CIM Instance} = Get-Partition -DiskNumber `${Disk CIM Instance}.DiskNumber | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)} -Verbose`n"
            "`t`t`t    Export-CliXml -Path $([System.Char]34)`$env:WinDir\..\`${New File System Label} Partition `${New File System Label} Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Partition Disk CIM Instance}) -Verbose`n"
            "`t`t`t  }`n"
            "`t`t`t}`n`t`t"
            #endregion

            #endregion
            { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 12 -InternalTabsQuantity 3
              & {
                #. "$PSHOME\Class Definitions\Storage Spaces-Pooled Storage and Virtual Physical Disks.ps1"
                #${OS-level non-system disks} = Import-CliXml -Path 'C:\Windows\Setup\Scripts\CliXmls\OS-level non-system disks.clixml'
                #${OS-level non-system disks} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\OS-level non-system disks.clixml"
                #${OS-level non-system disks in SSVD} = ${OS-level non-system disks} | Where-Object -FilterScript {$_.'Storage Resiliency Reference' -eq [StorageResiliencyReference]::SSVD}
                #${SSVD UniqueID .txt File Paths} = ${OS-level non-system disks in SSVD}.'Text File with UniqueId'.DestinationPath
                #${SSVD UniqueIDs} = Get-Content -Path ${SSVD UniqueID .txt File Paths}
                ${SSVD UniqueIDs} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\SSVD UniqueIDs.clixml"

                ${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {
                  ${SSVD UniqueIDs} -contains $_.UniqueId -and `
                  $_.CanPool        -eq       $true
                }
                if (${Physical Disks for Pooling} -eq $null) {
                  break
                }
                $InputHT = @{
                  FriendlyName                 = 'Storage Pool'
                  StorageSubSystemUniqueId     = $((Get-StorageSubSystem).UniqueId)
                  PhysicalDisks                = ${Physical Disks for Pooling}
                  ProvisioningTypeDefault      = 'Thin'
                  ResiliencySettingNameDefault = 'Parity'
                  Verbose                      = $true
                }
                ${Storage Pool} = New-StoragePool @InputHT

                #${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path 'C:\Windows\Setup\Scripts\Abstract Structures of Storage Spaces Virtual Disks.clixml'
                ${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml"
                foreach (${Abstract Structure of Storage Spaces Virtual Disk} in ${Abstract Structures of Storage Spaces Virtual Disks}) {
                  $InputHT = @{
                    FriendlyName            = ${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName
                    ResiliencySettingName   = ${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName
                    StoragePoolFriendlyName = ${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName
                    ProvisioningType        = ${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType
                    Size                    = ${Abstract Structure of Storage Spaces Virtual Disk}.Size
                    Verbose                 = $true
                  }
                  ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
                  Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
                  Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
                  Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose
                  ${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose
                  ${New File System Label} = ${Abstract Structure of Storage Spaces Virtual Disk}.'Volume Label'
                  ${Volume Virtual Disk CIM Instance} = ${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel ${New File System Label} -Verbose

                  ${Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} -Verbose
                  Export-CliXml -Path "$env:WinDir\..\${New File System Label} Disk CIM Instance.clixml" -InputObject (${Disk CIM Instance}) -Verbose
                  ${Partition Disk CIM Instance} = Get-Partition -DiskNumber ${Disk CIM Instance}.DiskNumber | Where-Object -FilterScript {$_.Type -eq 'Basic'} -Verbose
                  Export-CliXml -Path "$env:WinDir\..\${New File System Label} Partition ${New File System Label} Disk CIM Instance.clixml" -InputObject (${Partition Disk CIM Instance}) -Verbose
                }
              }
            } | Out-Null
          ) -join ''

            $XmlWriter.WriteStartElement('File')
              $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\StorageSpaces1.ps1')
              $XmlWriter.WriteString(${File StorageSpaces1.ps1 Here-String})
            $XmlWriter.WriteEndElement()
        }
      }
      #endregion



      #region | Specialize.ps1 Here-String | Executed by NT Authority\System, before user accounts are created |
      #region | "StorageSpaces2.ps1" Here-String and XML Element |
      ${File StorageSpaces2.ps1 Here-String} = $(
        #region |  |

        #region |  |

        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${SSVD UniqueIDs} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\SSVD UniqueIDs.clixml"
            ${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {
              ${SSVD UniqueIDs} -contains $_.UniqueId -and `
              $_.CanPool        -eq       $true
            }
            if (${Physical Disks for Pooling} -eq $null) {
              break
            }
            $InputHT = @{
              FriendlyName                 = 'Storage Pool'
              StorageSubSystemUniqueId     = $((Get-StorageSubSystem).UniqueId)
              PhysicalDisks                = ${Physical Disks for Pooling}
              ProvisioningTypeDefault      = 'Thin'
              ResiliencySettingNameDefault = 'Parity'
              Verbose                      = $true
            }
            ${Storage Pool} = New-StoragePool @InputHT

            ${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml"
            foreach (${Abstract Structure of Storage Spaces Virtual Disk} in ${Abstract Structures of Storage Spaces Virtual Disks}) {
              
              $InputHT = @{
                FriendlyName            = ${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName
                ResiliencySettingName   = ${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName
                StoragePoolFriendlyName = ${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName
                ProvisioningType        = ${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType
                Size                    = ${Abstract Structure of Storage Spaces Virtual Disk}.Size
                Verbose                 = $true
              }
              ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose
              ${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose
              ${New File System Label} = ${Abstract Structure of Storage Spaces Virtual Disk}.'Volume Label'
              ${Volume Virtual Disk CIM Instance} = ${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel ${New File System Label} -Verbose

              ${Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} -Verbose
              #Export-CliXml -Path "$env:WinDir\..\${New File System Label} Disk CIM Instance.clixml" -InputObject (${Disk CIM Instance}) -Verbose
              Export-CliXml -Path "$env:SystemDrive\${New File System Label} Disk CIM Instance.clixml" -InputObject (${Disk CIM Instance}) -Verbose
              ${Partition Disk CIM Instance} = Get-Partition -DiskNumber ${Disk CIM Instance}.DiskNumber | Where-Object -FilterScript {$_.Type -eq 'Basic'} -Verbose
              #Export-CliXml -Path "$env:WinDir\..\${New File System Label} Partition ${New File System Label} Disk CIM Instance.clixml" -InputObject (${Partition Disk CIM Instance}) -Verbose
              Export-CliXml -Path "$env:SystemDrive\${New File System Label} Partition ${New File System Label} Disk CIM Instance.clixml" -InputObject (${Partition Disk CIM Instance}) -Verbose
            }
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\StorageSpaces2.ps1')
            $XmlWriter.WriteString(${File StorageSpaces2.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      #region | "Storage Spaces-New Storage Pool.ps1" Here-String and XML Element |
      ${File Storage Spaces-New Storage Pool.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${SSVD UniqueIDs} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\SSVD UniqueIDs.clixml$([System.Char]34)`n"
        "`t`t`t  `${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {`n"
        "`t`t`t    `${SSVD UniqueIDs} -contains `$_.UniqueId -and $([System.Char]96)`n"
        "`t`t`t    `$_.CanPool        -eq       `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  if (`${Physical Disks for Pooling} -eq `$null) {`n"
        "`t`t`t    break`n"
        "`t`t`t  }`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    FriendlyName                 = $([System.Char]39)Storage Pool$([System.Char]39)`n"
        "`t`t`t    StorageSubSystemUniqueId     = `$((Get-StorageSubSystem).UniqueId)`n"
        "`t`t`t    PhysicalDisks                = `${Physical Disks for Pooling}`n"
        "`t`t`t    ProvisioningTypeDefault      = $([System.Char]39)Thin$([System.Char]39)`n"
        "`t`t`t    ResiliencySettingNameDefault = $([System.Char]39)Parity$([System.Char]39)`n"
        "`t`t`t    Verbose                      = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  `${Storage Pool} = New-StoragePool @InputHT`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${SSVD UniqueIDs} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\SSVD UniqueIDs.clixml"
            ${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {
              ${SSVD UniqueIDs} -contains $_.UniqueId -and `
              $_.CanPool        -eq       $true
            }
            if (${Physical Disks for Pooling} -eq $null) {
              break
            }
            $InputHT = @{
              FriendlyName                 = 'Storage Pool'
              StorageSubSystemUniqueId     = $((Get-StorageSubSystem).UniqueId)
              PhysicalDisks                = ${Physical Disks for Pooling}
              ProvisioningTypeDefault      = 'Thin'
              ResiliencySettingNameDefault = 'Parity'
              Verbose                      = $true
            }
            ${Storage Pool} = New-StoragePool @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Storage Spaces-New Storage Pool.ps1')
            $XmlWriter.WriteString(${File Storage Spaces-New Storage Pool.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      #region | "Storage Spaces-New Virtual Disks.ps1" Here-String and XML Element |
      ${File Storage Spaces-New Virtual Disks.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml$([System.Char]34)`n"
        "`t`t`t  foreach (`${Abstract Structure of Storage Spaces Virtual Disk} in `${Abstract Structures of Storage Spaces Virtual Disks}) {`n"
        "`t`t`t    `$InputHT = @{`n"
        "`t`t`t      FriendlyName            = `${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName`n"
        "`t`t`t      ResiliencySettingName   = `${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName`n"
        "`t`t`t      StoragePoolFriendlyName = `${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName`n"
        "`t`t`t      ProvisioningType        = `${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType`n"
        "`t`t`t      Size                    = `${Abstract Structure of Storage Spaces Virtual Disk}.Size`n"
        "`t`t`t      Verbose                 = `$true`n"
        "`t`t`t    }`n"
        "`t`t`t    `${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT`n"
        "`t`t`t  }`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml"
            foreach (${Abstract Structure of Storage Spaces Virtual Disk} in ${Abstract Structures of Storage Spaces Virtual Disks}) {
              $InputHT = @{
                FriendlyName            = ${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName
                ResiliencySettingName   = ${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName
                StoragePoolFriendlyName = ${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName
                ProvisioningType        = ${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType
                Size                    = ${Abstract Structure of Storage Spaces Virtual Disk}.Size
                Verbose                 = $true
              }
              ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
            }
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Storage Spaces-New Virtual Disks.ps1')
            $XmlWriter.WriteString(${File Storage Spaces-New Virtual Disks.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      #region | "Storage Spaces-Partition and Format Virtual Disks.ps1" Here-String and XML Element |
      ${File Storage Spaces-Partition and Format Virtual Disks.ps1 Here-String} = $(
        #region |  |

        #region |  |

        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${Abstract Structures of Storage Spaces Virtual Disks} = Import-CliXml -Path "$env:SystemDrive\$__DirectoryForDscConfigs\CliXmls\Abstract Structures of Storage Spaces Virtual Disks.clixml"
            foreach (${Abstract Structure of Storage Spaces Virtual Disk} in ${Abstract Structures of Storage Spaces Virtual Disks}) {
              $InputHT = @{
                FriendlyName            = ${Abstract Structure of Storage Spaces Virtual Disk}.FriendlyName
                ResiliencySettingName   = ${Abstract Structure of Storage Spaces Virtual Disk}.ResiliencySettingName
                StoragePoolFriendlyName = ${Abstract Structure of Storage Spaces Virtual Disk}.StoragePoolFriendlyName
                ProvisioningType        = ${Abstract Structure of Storage Spaces Virtual Disk}.ProvisioningType
                Size                    = ${Abstract Structure of Storage Spaces Virtual Disk}.Size
                Verbose                 = $true
              }
              ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
              Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose
              ${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose
              ${New File System Label} = ${Abstract Structure of Storage Spaces Virtual Disk}.'Volume Label'
              ${Volume Virtual Disk CIM Instance} = ${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel ${New File System Label} -Verbose

              ${Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} -Verbose
              #Export-CliXml -Path "$env:WinDir\..\${New File System Label} Disk CIM Instance.clixml" -InputObject (${Disk CIM Instance}) -Verbose
              Export-CliXml -Path "$env:SystemDrive\${New File System Label} Disk CIM Instance.clixml" -InputObject (${Disk CIM Instance}) -Verbose
              ${Partition Disk CIM Instance} = Get-Partition -DiskNumber ${Disk CIM Instance}.DiskNumber | Where-Object -FilterScript {$_.Type -eq 'Basic'} -Verbose
              #Export-CliXml -Path "$env:WinDir\..\${New File System Label} Partition ${New File System Label} Disk CIM Instance.clixml" -InputObject (${Partition Disk CIM Instance}) -Verbose
              Export-CliXml -Path "$env:SystemDrive\${New File System Label} Partition ${New File System Label} Disk CIM Instance.clixml" -InputObject (${Partition Disk CIM Instance}) -Verbose
            }
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Storage Spaces-Partition and Format Virtual Disks.ps1')
            $XmlWriter.WriteString(${File Storage Spaces-Partition and Format Virtual Disks.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion


      #region | "Environment Variables at System-Level.ps1" |
      ${File Environment Variables at System-Level.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${DSC Alpha Volume Drive Letter} = [System.String](Get-Volume -FileSystemLabel $([System.Char]39)DSC Alpha$([System.Char]39) -Verbose | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t  `${HKLM Sess Mgr Env} = $([System.Char]39)HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment$([System.Char]39)`n"
        "`t`t`t  `$HT = @{`n"
        "`t`t`t    $([System.Char]39)DSC_CFG_ROOT$([System.Char]39)        =    $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)SystemModules$([System.Char]39)       =    $([System.Char]34)`$env:WinDir\System32\WindowsPowerShell\v1.0\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)SysMods$([System.Char]39)             =    $([System.Char]34)`$env:WinDir\System32\WindowsPowerShell\v1.0\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)SMs$([System.Char]39)                 =    $([System.Char]34)`$env:WinDir\System32\WindowsPowerShell\v1.0\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)ProgramModules$([System.Char]39)      =    $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)ProgMods$([System.Char]39)            =    $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)PMs$([System.Char]39)                 =    $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)MOFs$([System.Char]39)                =    $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Managed Object Format Files$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)Statics$([System.Char]39)             =    $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Statics$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)ResMod$([System.Char]39)              =    $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\DSC Resource Modules$([System.Char]34)`n"
        "`t`t`t    $([System.Char]39)Pre-PKI CertFSOs$([System.Char]39)    =    $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Pre-PKI Certificate File-System Objects$([System.Char]34)`n"
        "`t`t`t  }`n"
        "`t`t`t  `$DictionaryEntrySet = `$HT.GetEnumerator() | Write-Output`n"
        "`t`t`t  foreach (`$DictionaryEntry in `$DictionaryEntrySet) {`n"
        "`t`t`t    try {`n"
        "`t`t`t      `${Already-Established Item Property} = Get-ItemProperty -Path `${HKLM Sess Mgr Env} -Name `$DictionaryEntry.Name -ErrorAction $([System.Char]39)Stop$([System.Char]39) -Verbose`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      `${Newly-Defined Item Property} = New-ItemProperty -Path `${HKLM Sess Mgr Env} -Name `$DictionaryEntry.Name -Value `$DictionaryEntry.Value -Verbose`n"
        "`t`t`t    }`n"
        "`t`t`t  }`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${DSC Alpha Volume Drive Letter} = [System.String](Get-Volume -FileSystemLabel 'DSC Alpha' -Verbose | Select-Object -ExpandProperty 'DriveLetter') + ':'
            ${HKLM Sess Mgr Env} = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'
            $HT = @{
              'DSC_CFG_ROOT'        =    "${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs"
              'SystemModules'       =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'SysMods'             =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'SMs'                 =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'ProgramModules'      =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'ProgMods'            =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'PMs'                 =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'MOFs'                =    "${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Managed Object Format Files"
              'Statics'             =    "${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Statics"
              'ResMod'              =    "${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\DSC Resource Modules"
              'Pre-PKI CertFSOs'    =    "${DSC Alpha Volume Drive Letter}\$__DirectoryForDscConfigs\Pre-PKI Certificate File-System Objects"
            }
            $DictionaryEntrySet = $HT.GetEnumerator() | Write-Output
            foreach ($DictionaryEntry in $DictionaryEntrySet) {
              try {
                ${Already-Established Item Property} = Get-ItemProperty -Path ${HKLM Sess Mgr Env} -Name $DictionaryEntry.Name -ErrorAction 'Stop' -Verbose
              } catch {
                ${Newly-Defined Item Property} = New-ItemProperty -Path ${HKLM Sess Mgr Env} -Name $DictionaryEntry.Name -Value $DictionaryEntry.Value -Verbose
              }
            }
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Environment Variables at System-Level.ps1')
            $XmlWriter.WriteString(${File Environment Variables at System-Level.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      #region | "Copy Operations from SystemDrive to DSC Alpha.ps1" Here-String and XML Element |

      #endregion

      #region | "Copy Operations from SystemDrive to DSC Alpha.ps1" Here-String and XML Element |
      ${File Copy Operations from SystemDrive to DSC Alpha.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${DSC Alpha Volume Drive Letter} = [System.String](Get-Volume -FileSystemLabel $([System.Char]39)DSC Alpha$([System.Char]39) -Verbose | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t  #Move-Item -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -Destination $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$([System.Char]34) -Verbose`n"
        "`t`t`t  #Copy-Item -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -Destination $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$([System.Char]34) -Verbose`n"
        "`t`t`t  `n"
        "`t`t`t  #   `${Drives Info} = [System.IO.DriveInfo]::GetDrives()`n"
        "`t`t`t  #   `${Root Directories} = `${Drives Info}.Name | Where-Object -FilterScript {`$_ -ne $([System.Char]34)`$env:SystemDrive\$([System.Char]34)}`n"
        "`t`t`t  #   foreach (`${Root Directory} in `${Root Directories}) {`n"
        "`t`t`t  #     Get-ChildItem -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -Directory | ForEach-Object -Process {`n"
        "`t`t`t  #       #Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$([System.Char]34) -Verbose:`$true -Recurse`n"
        "`t`t`t  #       #Copy-Item -Path `$_.FullName -Destination `${Root Directory} -Verbose:`$true -Recurse`n"
        "`t`t`t  #       `$path = $([System.Char]34)`${Root Directory}\$__DirectoryForDscConfigs$([System.Char]34); `n"
        "`t`t`t  #       `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
        "`t`t`t  #       Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true -Recurse`n"
        "`t`t`t  #     }`n"
        "`t`t`t  #   }`n"
        "`t`t`t`n"
        "`t`t`t  Copy-Item -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -Destination $([System.Char]34)`${DSC Alpha Volume Drive Letter}\$([System.Char]34) -Verbose -Recurse -Force`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${DSC Alpha Volume Drive Letter} = [System.String](Get-Volume -FileSystemLabel 'DSC Alpha' -Verbose | Select-Object -ExpandProperty 'DriveLetter') + ':'

            #Move-Item -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -Destination "${DSC Alpha Volume Drive Letter}\" -Verbose
            #Copy-Item -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -Destination "${DSC Alpha Volume Drive Letter}\" -Verbose
            
            #   ${Drives Info} = [System.IO.DriveInfo]::GetDrives()
            #   ${Root Directories} = ${Drives Info}.Name | Where-Object -FilterScript {$_ -ne "$env:SystemDrive\"}
            #   foreach (${Root Directory} in ${Root Directories}) {
            #     Get-ChildItem -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -Directory | ForEach-Object -Process {
            #       #Copy-Item -Path $_.FullName -Destination "${DSC Alpha Volume Drive Letter}\" -Verbose:$true -Recurse
            #       #Copy-Item -Path $_.FullName -Destination ${Root Directory} -Verbose:$true -Recurse
            #       $path = "${Root Directory}\$__DirectoryForDscConfigs"; 
            #       $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
            #       Copy-Item -Path $_.FullName -Destination "$folder" -Verbose:$true -Recurse
            #     }
            #   }

            Copy-Item -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -Destination "${DSC Alpha Volume Drive Letter}\" -Verbose -Recurse -Force
          }
        } | Out-Null
      ) -join ''

        if ( # any VM running Windows Server | 
          ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
            $_.Life          -eq $false            -and `
            $_.SuperEmpire   -eq 'Microsoft'      -and `
            $_.Empire        -eq 'VM'             -and `
            $_.SubEmpire     -eq 'Windows Server'
          }).NodeMgmtCname
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Copy Operations from SystemDrive to DSC Alpha.ps1')
            $XmlWriter.WriteString(${File Copy Operations from SystemDrive to DSC Alpha.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      #region | "Pause Windows Update-Command within Scheduled Task.ps1" Here-String | Pause Windows Update until AFTER WSUS construction |
      ${File Pause Windows Update-Command within Scheduled Task.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$Formatter = {`n"
        "`t`t`t  `$Args[0].ToString( $([System.Char]34)yyyy$([System.Char]39)-$([System.Char]39)MM$([System.Char]39)-$([System.Char]39)dd$([System.Char]39)T$([System.Char]39)HH$([System.Char]39):$([System.Char]39)mm$([System.Char]39):$([System.Char]39)ssK$([System.Char]34) )`n"
        "`t`t`t}`n"
        "`t`t`t`$Now = [DateTime]::UtcNow`n"
        "`t`t`t`$Start = & `$Formatter `$Now`n"
        "`t`t`t`$End = & `$Formatter `$Now.AddDays( 7 )`n"
        "`t`t`t`$params = @{`n"
        "`t`t`t  LiteralPath = $([System.Char]39)Registry::HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings$([System.Char]39)`n"
        "`t`t`t  Type        = $([System.Char]39)String$([System.Char]39)`n"
        "`t`t`t  Force       = `$true`n"
        "`t`t`t}`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseFeatureUpdatesStartTime$([System.Char]39) -Value `$Start`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseFeatureUpdatesEndTime$([System.Char]39) -Value `$End`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseQualityUpdatesStartTime$([System.Char]39) -Value `$Start`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseQualityUpdatesEndTime$([System.Char]39) -Value `$End`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseUpdatesStartTime$([System.Char]39) -Value `$Start`n"
        "`t`t`tSet-ItemProperty @params -Name $([System.Char]39)PauseUpdatesExpiryTime$([System.Char]39) -Value `$End`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          $Formatter = {
            $Args[0].ToString( "yyyy'-'MM'-'dd'T'HH':'mm':'ssK" )
          }
          $Now = [DateTime]::UtcNow
          $Start = & $Formatter $Now
          $End = & $Formatter $Now.AddDays( 7 )
          $params = @{
            LiteralPath = 'Registry::HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings'
            Type        = 'String'
            Force       = $true
          }
          Set-ItemProperty @params -Name 'PauseFeatureUpdatesStartTime' -Value $Start
          Set-ItemProperty @params -Name 'PauseFeatureUpdatesEndTime' -Value $End
          Set-ItemProperty @params -Name 'PauseQualityUpdatesStartTime' -Value $Start
          Set-ItemProperty @params -Name 'PauseQualityUpdatesEndTime' -Value $End
          Set-ItemProperty @params -Name 'PauseUpdatesStartTime' -Value $Start
          Set-ItemProperty @params -Name 'PauseUpdatesExpiryTime' -Value $End
          # Register-ScheduledTask -TaskName 'PauseWindowsUpdate' -Xml $( Get-Content -LiteralPath 'C:\Windows\Setup\Scripts\PauseWindowsUpdate.xml' -Raw );
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Pause Windows Update-Command within Scheduled Task.ps1')
          $XmlWriter.WriteString(${File Pause Windows Update-Command within Scheduled Task.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "PauseWindowsUpdate.xml" XML Element | Pause Windows Update until AFTER WSUS construction |
      ${file PauseWindowsUpdate.xml} = New-TemporaryFile
      ${XmlFile PauseWindowsUpdate.xml} = Rename-Item -Path "${file PauseWindowsUpdate.xml}" -NewName $(${file PauseWindowsUpdate.xml}.BaseName + '.xml') -PassThru
      Get-Item -Path ${XmlFile PauseWindowsUpdate.xml}.FullName | Remove-Item
      ${XmlWriterSettings PauseWindowsUpdate.xml} = [System.Xml.XmlWriterSettings]::New()
      ${XmlWriterSettings PauseWindowsUpdate.xml}.OmitXmlDeclaration = $true
      ${XmlWriterSettings PauseWindowsUpdate.xml}.NewLineOnAttributes = $false
      ${XmlWriterSettings PauseWindowsUpdate.xml}.Indent = $true
      ${XmlWriter PauseWindowsUpdate.xml} = [System.Xml.XmlWriter]::Create(${XmlFile PauseWindowsUpdate.xml}.FullName,${XmlWriterSettings PauseWindowsUpdate.xml})

      ${XmlWriter PauseWindowsUpdate.xml}.WriteStartDocument()
        ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Task','http://schemas.microsoft.com/windows/2004/02/mit/task')
          ${XmlWriter PauseWindowsUpdate.xml}.WriteAttributeString('Version','1.2')

            ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Triggers')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('BootTrigger')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Repetition')
                  ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Interval','P1D')
                  ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('StopAtDurationEnd','false')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
                ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Enabled','true')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
            ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()

            ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Principals')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Principal')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteAttributeString('id','Author')
                  ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('UserId','S-1-5-19')
                  ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('RunLevel','LeastPrivilege')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
            ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()

            ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Settings')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('MultipleInstancesPolicy','IgnoreNew')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('DisallowStartIfOnBatteries','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('StopIfGoingOnBatteries','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('AllowHardTerminate','true')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('StartWhenAvailable','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('RunOnlyIfNetworkAvailable','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('IdleSettings')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('StopOnIdleEnd','true')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('RestartOnIdle','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('AllowStartOnDemand','true')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Enabled','true')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Hidden','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('RunOnlyIfIdle','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('WakeToRun','false')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('ExecutionTimeLimit','PT72H')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Priority','7')
            ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()

            ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Actions')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteAttributeString('Context','Author')
              ${XmlWriter PauseWindowsUpdate.xml}.WriteStartElement('Exec')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Command','C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
                ${XmlWriter PauseWindowsUpdate.xml}.WriteElementString('Arguments',"-Command $([System.Char]34)gc -raw -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\Pause Windows Update-Command within Scheduled Task.ps1$([System.Char]39) | iex -Verbose$([System.Char]34)")
              ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
            ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
        ${XmlWriter PauseWindowsUpdate.xml}.WriteEndElement()
      ${XmlWriter PauseWindowsUpdate.xml}.WriteEndDocument()
      ${XmlWriter PauseWindowsUpdate.xml}.Close()
      Get-Variable -Name 'XmlWriter PauseWindowsUpdate.xml' | Remove-Variable
      #Get-Variable -Name 'XmlWriterSettings PauseWindowsUpdate.xml' | Remove-Variable

      ${File PauseWindowsUpdate.xml Here-String} = $(
        $([System.Char]10)
        (
          Get-Content -Path ${XmlFile PauseWindowsUpdate.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
        ) -join $([System.Char]10)
        $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\PauseWindowsUpdate.xml')
          $XmlWriter.WriteString(${File PauseWindowsUpdate.xml Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Windows Update-PAUSE.ps1" XML Element | Pause Windows Update until AFTER WSUS construction |
      ${File Windows Update-PAUSE.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`tRegister-ScheduledTask -TaskName $([System.Char]39)PauseWindowsUpdate$([System.Char]39) -Xml `$( Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\PauseWindowsUpdate.xml$([System.Char]39) -Raw );`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          Register-ScheduledTask -TaskName 'PauseWindowsUpdate' -Xml $( Get-Content -LiteralPath 'C:\Windows\Setup\Scripts\PauseWindowsUpdate.xml' -Raw );
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Windows Update-PAUSE.ps1')
          $XmlWriter.WriteString(${File Windows Update-PAUSE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "MoveActiveHours.xml" XML Element | Pause Windows Update until AFTER WSUS construction |
      #endregion
      #region | "No non-GPO audit policy settings.ps1" Here-String and XML Element |
      ${File No non-GPO audit policy settings.ps1 Here-String} = $(
        "`n"
        "`t`t`t# Explicitly DISABLE the $([System.Char]34)Force audit policy subcategory settings to override audit policy category settings$([System.Char]34) policy setting |`n"
        "`t`t`t# This project applies policy settings specific to audit policy through Group Policy Objects.`n"
        "`t`t`t# Reference: $([System.Char]39)https://learn.microsoft.com/en-us/troubleshoot/windows-server/windows-security/security-auditing-settings-not-applied-when-deploy-domain-based-policy#symptoms$([System.Char]39)`n"
        "`t`t`t`$HT = @{`n"
        "`t`t`t  Path  = $([System.Char]39)HKLM:\SYSTEM\CurrentControlSet\Control\Lsa$([System.Char]39)`n"
        "`t`t`t  Name  = $([System.Char]39)SCENoApplyLegacyAuditPolicy$([System.Char]39)`n"
        "`t`t`t  Value = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`tSet-ItemProperty @HT`n"
        "`t`t"
        {
          # Explicitly DISABLE the "Force audit policy subcategory settings to override audit policy category settings" policy setting |
          # This project applies policy settings specific to audit policy through Group Policy Objects.
          # Reference: 'https://learn.microsoft.com/en-us/troubleshoot/windows-server/windows-security/security-auditing-settings-not-applied-when-deploy-domain-based-policy#symptoms'
          $HT = @{
            Path  = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
            Name  = 'SCENoApplyLegacyAuditPolicy'
            Value = '0'
          }
          Set-ItemProperty @HT
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\No non-GPO audit policy settings.ps1')
          $XmlWriter.WriteString(${File No non-GPO audit policy settings.ps1 Here-String})
        $XmlWriter.WriteEndElement()

      #endregion
      #region | "WSMan Envelope Size.ps1" Here-String and XML Element | DSC fails if the WSMan protocol isn't configured to transmit content in a sufficiently large 'envelope' |
      ${File WSMan Envelope Size.ps1 Here-String} = $(
        "`n"
        "`t`t`tSet-Item -Path $([System.Char]39)WSMan:\localhost\MaxEnvelopeSizeKb$([System.Char]39) -Value $([System.Char]39)327680$([System.Char]39) -Force`n"
        "`t`t"
        {
          Set-Item -Path 'WSMan:\localhost\MaxEnvelopeSizeKb' -Value '327680' -Force
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\WSMan Envelope Size.ps1')
          $XmlWriter.WriteString(${File WSMan Envelope Size.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Environment Variables-System Scope.ps1" Here-String and XML Element |
      ${File Environment Variables-System Scope.ps1 Here-String} = $(
        #region |  |

        #region |  |

        #endregion

        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          & {
            ${DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml"
            ${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
            ${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml")
            ${DSC Alpha Volume Letter} = [System.String]${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + ':'

            #${HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Disk CIM Instance.clixml"
            #${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml"
            #${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml")
            #${HvH Volume Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'

            #${04f1in3 path} = "$env:SystemDrive\$__DirectoryForDscConfigs\Instant-ADCS"
            ${HKLM Sess Mgr Env} = 'HKLM:\SYSTEM\CurrentControlSet\Control\Session Manager\Environment'
            $HT = @{
              'DSC_CFG_ROOT'        =    "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs"
              #'04f1in3'             =    ${04f1in3 path}
              'SystemModules'       =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'SysMods'             =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'SMs'                 =    "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
              'ProgramModules'      =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'ProgMods'            =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'PMs'                 =    "$env:ProgramFiles\WindowsPowerShell\Modules"
              'MOFs'                =    "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Managed Object Format Files"
              'Statics'             =    "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Statics"
              'ResMod'              =    "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\DSC Resource Modules"
              'Pre-PKI CertFSOs'    =    "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Pre-PKI Certificate File-System Objects"
              'VHD Folder Path'     =    "${HvH Volume Letter}\ProgramData\Microsoft\Windows\Virtual Hard Disks"
              'VM Folder Path'      =    "${HvH Volume Letter}\ProgramData\Microsoft\Windows\Hyper-V"
            }
            $DictionaryEntrySet = $HT.GetEnumerator() | Write-Output
            foreach ($DictionaryEntry in $DictionaryEntrySet) {
              try {
                Get-ItemProperty -Path ${HKLM Sess Mgr Env} -Name $DictionaryEntry.Name -ErrorAction 'Stop' | Out-Null
              } catch {
                New-ItemProperty -Path ${HKLM Sess Mgr Env} -Name $DictionaryEntry.Name -Value $DictionaryEntry.Value | Out-Null
              }
            }
          }
        } | Out-Null
      ) -join ''

        #  $XmlWriter.WriteStartElement('File')
        #    $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Environment Variables-System Scope.ps1')
        #    $XmlWriter.WriteString(${File Environment Variables-System Scope.ps1 Here-String})
        #  $XmlWriter.WriteEndElement()
      #endregion
      #region | "DSC Structural-Environmental Data Copy Operation.ps1" Here-String and XML Element |
      ${File DSC Structural-Environmental Data Copy Operation.ps1 Here-String} = $(
        "`n"
        "`t`t`t# Copy files of DSC structural and environmental data from external storage to local drive`n"
        "`t`t`t`$folder = try {`n"
        "`t`t`t  Get-Item -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs$([System.Char]34) -ItemType $([System.Char]39)Directory$([System.Char]39) -Force`n"
        "`t`t`t}`n"
        "`t`t`tCopy-Item -Path $([System.Char]34)`$usbDscInstructions\Instant-ADCS$([System.Char]34) -Destination `$folder.FullName -Recurse`n"
        "`t`t"
        {
          # Copy files of DSC structural and environmental data from external storage to local drive
          $folder = try {
            Get-Item -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -ErrorAction 'Stop'
          } catch {
            New-Item -Path "$env:SystemDrive\$__DirectoryForDscConfigs" -ItemType 'Directory' -Force
          }
          Copy-Item -Path "$usbDscInstructions\Instant-ADCS" -Destination $folder.FullName -Recurse
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\DSC Structural-Environmental Data Copy Operation.ps1')
          $XmlWriter.WriteString(${File DSC Structural-Environmental Data Copy Operation.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Module Extraction-Installation.ps1" Here-String and XML Element |
      ${File Module Extraction-Installation.ps1 Here-String} = $(
        #region |  |
        
        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  `${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  #`${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34))`n"
        "`t`t`t  `${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition `${DSC Alpha Partition DSC Alpha Disk CIM Instance}`n"
        "`t`t`t  `${DSC Alpha Volume Letter} = [System.String]`${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t  # Extract all Windows PowerShell non-DSC Resource modules`n"
        "`t`t`t  Get-ChildItem -Path $([System.Char]34)`${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\Modules\5.1$([System.Char]34) -Filter $([System.Char]34)*.zip$([System.Char]34) -PipelineVariable $([System.Char]39)file$([System.Char]39) -Recurse | Where-Object -FilterScript {`n"
        "`t`t`t    (`$file.BaseName -ne $([System.Char]39)PSPKI$([System.Char]39)) -and (`$file.BaseName -ne $([System.Char]39)xDscDiagnostics$([System.Char]39))`n"
        "`t`t`t  } | ForEach-Object -Process {`n"
        "`t`t`t    Expand-Archive -Path `$file.FullName -DestinationPath $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34) -Verbose -Force`n"
        "`t`t`t  }`n"
        "`t`t`t  # Get-ChildItem -Path $([System.Char]34)`$env:SystemDrive\$__DirectoryForDscConfigs\Installs\Modules\5.1$([System.Char]34) -Filter $([System.Char]34)*.zip$([System.Char]34) -PipelineVariable $([System.Char]39)file$([System.Char]39) -Recurse | ForEach-Object -Process {`n"
        "`t`t`t  #   Expand-Archive -Path `$file.FullName -DestinationPath $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34) -Verbose -Force`n"
        "`t`t`t  # }`n"
        "`t`t`t  # Extract all DSC Resource modules`n"
        "`t`t`t  Get-ChildItem -Path $([System.Char]34)`${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\DSC Resource Modules$([System.Char]34) -Filter $([System.Char]34)*.zip$([System.Char]34) -PipelineVariable $([System.Char]39)file$([System.Char]39) -Recurse | Where-Object -FilterScript {`n"
        "`t`t`t    `$file.BaseName -ne $([System.Char]39)AdHocInstantAdcsDsc$([System.Char]39)`n"
        "`t`t`t  } | ForEach-Object -Process {`n"
        "`t`t`t    Expand-Archive -Path `$file.FullName -DestinationPath $([System.Char]34)`$env:ProgramFiles\WindowsPowerShell\Modules$([System.Char]34) -Verbose -Force`n"
        "`t`t`t  }`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            ${DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml"
            ${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
            #${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml")
            ${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition ${DSC Alpha Partition DSC Alpha Disk CIM Instance}
            ${DSC Alpha Volume Letter} = [System.String]${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + ':'

            # Extract all Windows PowerShell non-DSC Resource modules
            Get-ChildItem -Path "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\Modules\5.1" -Filter "*.zip" -PipelineVariable 'file' -Recurse | Where-Object -FilterScript {
              ($file.BaseName -ne 'PSPKI') -and ($file.BaseName -ne 'xDscDiagnostics')
            } | ForEach-Object -Process {
              Expand-Archive -Path $file.FullName -DestinationPath "$env:ProgramFiles\WindowsPowerShell\Modules" -Verbose -Force
            }
            # Get-ChildItem -Path "$env:SystemDrive\$__DirectoryForDscConfigs\Installs\Modules\5.1" -Filter "*.zip" -PipelineVariable 'file' -Recurse | ForEach-Object -Process {
            #   Expand-Archive -Path $file.FullName -DestinationPath "$env:ProgramFiles\WindowsPowerShell\Modules" -Verbose -Force
            # }
            # Extract all DSC Resource modules
            Get-ChildItem -Path "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\DSC Resource Modules" -Filter "*.zip" -PipelineVariable 'file' -Recurse | Where-Object -FilterScript {
              $file.BaseName -ne 'AdHocInstantAdcsDsc'
            } | ForEach-Object -Process {
              Expand-Archive -Path $file.FullName -DestinationPath "$env:ProgramFiles\WindowsPowerShell\Modules" -Verbose -Force
            }
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Module Extraction-Installation.ps1')
          $XmlWriter.WriteString(${File Module Extraction-Installation.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Password Length-Unlimited.ps1" Here-String and XML Element |
      ${File Password Length-Unlimited.ps1 Here-String} = $(
        "`n"
        "`t`t`tnet.exe accounts /maxpwage:UNLIMITED`n"
        "`t`t"
        {
          net.exe accounts /maxpwage:UNLIMITED
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Password Length-Unlimited.ps1')
          $XmlWriter.WriteString(${File Password Length-Unlimited.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Long File-System Path Support-ENABLED.ps1" Here-String and XML Element |
      ${File Long File-System Path Support-ENABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`t# allow very long paths in the file system |`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\SYSTEM\CurrentControlSet\Control\FileSystem$([System.Char]34) /v $([System.Char]34)LongPathsEnabled$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t"
        {
          # allow very long paths in the file system |
          reg.exe add "HKLM\SYSTEM\CurrentControlSet\Control\FileSystem" /v "LongPathsEnabled" /t "REG_DWORD" /d "1" /f
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Long File-System Path Support-ENABLED.ps1')
          $XmlWriter.WriteString(${File Long File-System Path Support-ENABLED.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Cloud-Optimized Content-DISABLED.ps1" Here-String and XML Element |
      ${File Cloud-Optimized Content-DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Windows\CloudContent$([System.Char]34) /v $([System.Char]34)DisableCloudOptimizedContent$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t`t[System.Diagnostics.EventLog]::CreateEventSource($([System.Char]39)UnattendGenerator$([System.Char]39),$([System.Char]39)Application$([System.Char]39))`n"
        "`t`t"
        {
          reg.exe add "HKLM\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableCloudOptimizedContent" /t "REG_DWORD" /d "1" /f
          [System.Diagnostics.EventLog]::CreateEventSource('UnattendGenerator','Application')
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Cloud-Optimized Content-DISABLED.ps1')
          $XmlWriter.WriteString(${File Cloud-Optimized Content-DISABLED.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Register Scheduled Task to Unlock Start Layout.ps1" Here-String and XML Element |
      ${File Register Scheduled Task to Unlock Start Layout.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    TaskName = $([System.Char]39)UnlockStartLayout$([System.Char]39)`n"
        "`t`t`t    Xml      = `$(Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\UnlockStartLayout.xml$([System.Char]39) -Raw)`n"
        "`t`t`t    Verbose  = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  Register-ScheduledTask @InputHT`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            $InputHT = @{
              TaskName = 'UnlockStartLayout'
              Xml      = $(Get-Content -LiteralPath 'C:\Windows\Setup\Scripts\UnlockStartLayout.xml' -Raw)
              Verbose  = $true
            }
            Register-ScheduledTask @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Register Scheduled Task to Unlock Start Layout.ps1')
            $XmlWriter.WriteString(${File Register Scheduled Task to Unlock Start Layout.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Audit Process Launch-ENABLED.ps1" Here-String and XML Element |
      ${File Audit Process Launch-ENABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`t# The GUID $([System.Char]34){0CCE922B-69AE-11D9-BED3-505054503030}$([System.Char]34) identifies the $([System.Char]39)Process Creation$([System.Char]39) audit subcategory.`n"
        "`t`t`t# The $([System.Char]39)Process Creation$([System.Char]39) subcategory audits events generated when a process is created or starts.`n"
        "`t`t`t# The name of the user/app that launched the process is also audited.`n"
        "`t`t`tauditpol.exe /set /subcategory:$([System.Char]34){0CCE922B-69AE-11D9-BED3-505054503030}$([System.Char]34) /success:enable /failure:enable`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit$([System.Char]34) /v $([System.Char]34)ProcessCreationIncludeCmdLine_Enabled$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t"
        {
          # The GUID "{0CCE922B-69AE-11D9-BED3-505054503030}" identifies the 'Process Creation' audit subcategory.
          # The 'Process Creation' subcategory audits events generated when a process is created or starts.
          # The name of the user/app that launched the process is also audited.
          auditpol.exe /set /subcategory:"{0CCE922B-69AE-11D9-BED3-505054503030}" /success:enable /failure:enable
          reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit" /v "ProcessCreationIncludeCmdLine_Enabled" /t "REG_DWORD" /d "1" /f
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Audit Process Launch-ENABLED.ps1')
          $XmlWriter.WriteString(${File Audit Process Launch-ENABLED.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Status Messages Highly Detailed.ps1" Here-String and XML Element |
      ${File Status Messages Highly Detailed.ps1 Here-String} = $(
        "`n"
        "`t`t`t# Display highly detailed status messages | gpedit.msc com adm sys |`n"
        "`t`t`ttry {`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System$([System.Char]34) -Name $([System.Char]39)VerboseStatus$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System$([System.Char]34) -Name $([System.Char]39)VerboseStatus$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t"
        {
          # Display highly detailed status messages | gpedit.msc com adm sys |
          try {
            Get-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" -Name 'VerboseStatus' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System" -Name 'VerboseStatus' -Type 'DWORD' -Value '1'
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Status Messages Highly Detailed.ps1')
          $XmlWriter.WriteString(${File Status Messages Highly Detailed.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "SetStartPins.ps1" Here-String and XML Element |
      ${File SetStartPins.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$json = $([System.Char]39)`n"
        "`t`t`t  {`n"
        "`t`t`t    $([System.Char]34)pinnedList$([System.Char]34):[`n"
        "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%APPDATA%\\Microsoft\\Windows\\Start Menu\\Programs\\Windows PowerShell\\Windows PowerShell.lnk$([System.Char]34)},`n"
        "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\Visual Studio Code\\Visual Studio Code.lnk$([System.Char]34)},`n"
        "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\PowerShell\\PowerShell 7 (x64).lnk$([System.Char]34)},`n"
        "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\OneDrive.lnk$([System.Char]34)}`n"
        "`t`t`t    ]`n"
        "`t`t`t  }`n"
        "`t`t`t$([System.Char]39)`n"
        "`t`t`t`$key = $([System.Char]39)Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device$([System.Char]39)`n"
        "`t`t`tNew-Item -Path `$key -ItemType $([System.Char]39)Directory$([System.Char]39) -ErrorAction $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t`$key = $([System.Char]39)Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\Start$([System.Char]39)`n"
        "`t`t`tNew-Item -Path `$key -ItemType $([System.Char]39)Directory$([System.Char]39) -ErrorAction $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`tSet-ItemProperty -LiteralPath `$key -Name $([System.Char]39)ConfigureStartPins$([System.Char]39) -Value `$json -Type $([System.Char]39)String$([System.Char]39)`n"
        "`t`t"

        { # SetStartPins.ps1 Plain-Text | Converted to ${File SetStartPins.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $json = '
            {
              "pinnedList":[
                {"desktopAppLink":"%APPDATA%\\Microsoft\\Windows\\Start Menu\\Programs\\Windows PowerShell\\Windows PowerShell.lnk"},
                {"desktopAppLink":"%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\Visual Studio Code\\Visual Studio Code.lnk"},
                {"desktopAppLink":"%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\PowerShell\\PowerShell 7 (x64).lnk"},
                {"desktopAppLink":"%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\OneDrive.lnk"}
              ]
            }
          '
          $key = 'Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device'
          New-Item -Path $key -ItemType 'Directory' -ErrorAction 'SilentlyContinue'
          $key = 'Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\Start'
          New-Item -Path $key -ItemType 'Directory' -ErrorAction 'SilentlyContinue'
          Set-ItemProperty -LiteralPath $key -Name 'ConfigureStartPins' -Value $json -Type 'String'
        } | Out-Null
      ) -join ''
      #       Export-StartLayout -Path "$env:NoSync\startpinlayout.json"
      #       $json = Get-Content "$env:NoSync\startpinlayout.json" -Raw

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetStartPins.ps1')
            $XmlWriter.WriteString(${File SetStartPins.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Graphical Settings Part 1.ps1" Here-String and XML Element |
      ${File Graphical Settings Part 1.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$VisualEffects = @(`n"
        "`t`t`t  $([System.Char]39)ControlAnimations$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)AnimateMinMax$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)TaskbarAnimations$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)DWMAeroPeekEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)MenuAnimation$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)TooltipAnimation$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SelectionFade$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)DWMSaveThumbnailEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)CursorShadow$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)ListviewShadow$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)ThumbnailsOrIcon$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)ListviewAlphaSelect$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)DragFullWindows$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)ComboBoxAnimation$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)FontSmoothing$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)ListBoxSmoothScrolling$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)DropShadow$([System.Char]39)`n"
        "`t`t`t)`n"
        "`t`t`tforeach (`$VisualEffect in `$VisualEffects) {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    LiteralPath = $([System.Char]34)Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\`$VisualEffect$([System.Char]34)`n"
        "`t`t`t    Name        = $([System.Char]39)DefaultValue$([System.Char]39)`n"
        "`t`t`t    Value       = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Type        = $([System.Char]39)DWord$([System.Char]39)`n"
        "`t`t`t    Force       = `$true`n"
        "`t`t`t    Verbose     = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          $VisualEffects = @(
            'ControlAnimations'
            'AnimateMinMax'
            'TaskbarAnimations'
            'DWMAeroPeekEnabled'
            'MenuAnimation'
            'TooltipAnimation'
            'SelectionFade'
            'DWMSaveThumbnailEnabled'
            'CursorShadow'
            'ListviewShadow'
            'ThumbnailsOrIcon'
            'ListviewAlphaSelect'
            'DragFullWindows'
            'ComboBoxAnimation'
            'FontSmoothing'
            'ListBoxSmoothScrolling'
            'DropShadow'
          )
          foreach ($VisualEffect in $VisualEffects) {
            $InputHT = @{
              LiteralPath = "Registry::HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects\$VisualEffect"
              Name        = 'DefaultValue'
              Value       = '0'
              Type        = 'DWord'
              Force       = $true
              Verbose     = $true
            }
            Set-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Graphical Settings Part 1.ps1')
            $XmlWriter.WriteString(${File Graphical Settings Part 1.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Disable Automatic Restart SignOn-DISABLED.ps1" Here-String and XML Element |
      ${File Disable Automatic Restart SignOn-DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`t# Leave automatic restart sign-on ENABLED`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Microsoft\Windows\CurrentVersion\Policies\System$([System.Char]34) /v $([System.Char]34)DisableAutomaticRestartSignOn$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t"
        {
          # Leave automatic restart sign-on ENABLED
          reg.exe add "HKLM\Software\Microsoft\Windows\CurrentVersion\Policies\System" /v "DisableAutomaticRestartSignOn" /t "REG_DWORD" /d "1" /f
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Disable Automatic Restart SignOn-DISABLED.ps1')
          $XmlWriter.WriteString(${File Disable Automatic Restart SignOn-DISABLED.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "GetLockScreenImage.ps1" Here-String | Returns an image as a byte array | Doesn't actually set the lockscreen image |
      ${File GetLockScreenImage.ps1 Here-String} = $(
        <# Original |
          foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
            if ($found = Join-Path -Path $drive.RootDirectory -ChildPath 'lockscreen.png' -Resolve -ErrorAction 'SilentlyContinue') {
              return [System.IO.File]::ReadAllBytes($found)
            }
          }
          'Cannot find any files that match pattern.' | Write-Warning
        #>
        <# New |
          foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
            $HT = @{
              Path        = $drive.RootDirectory
              ChildPath   = 'lockscreen.png'
              Resolve     = $true
              ErrorAction = 'SilentlyContinue'
            }
            $found = Join-Path @HT
            if ($found) {
              return [System.IO.File]::ReadAllBytes($found)
            }
          }
          # 'Cannot find any files that match pattern.' | Write-Warning
          return [System.IO.File]::ReadAllBytes("$env:DSC_CFG_ROOT\OfflineDSC\lockscreen.png")
        #>


        "`n"
        "`t`t`tforeach (`$drive in [System.IO.DriveInfo]::GetDrives()) {`n"
        "`t`t`t  `$HT = @{`n"
        "`t`t`t    Path        = `$drive.RootDirectory`n"
        "`t`t`t    ChildPath   = $([System.Char]39)lockscreen.png$([System.Char]39)`n"
        "`t`t`t    Resolve     = `$true`n"
        "`t`t`t    ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  }`n"
        "`t`t`t`n"
        "`t`t`t  `$found = Join-Path @HT`n"
        "`t`t`t  if (`$found) {`n"
        "`t`t`t    return [System.IO.File]::ReadAllBytes(`$found)`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t`t## Write-Warning -Message $([System.Char]39)Cannot find any files that match pattern.$([System.Char]39)`n"
        "`t`t`t## return [System.IO.File]::ReadAllBytes($([System.Char]34)\OfflineDSC\lockscreen.png$([System.Char]34))`n"
        "`t`t"

        { # GetLockScreenImage.ps1 Plain-Text | Converted to ${File GetLockScreenImage.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
            $HT = @{
              Path        = $drive.RootDirectory
              ChildPath   = 'lockscreen.png'
              Resolve     = $true
              ErrorAction = 'SilentlyContinue'
            }

            $found = Join-Path @HT
            if ($found) {
              return [System.IO.File]::ReadAllBytes($found)
            }
          }
          ## Write-Warning -Message 'Cannot find any files that match pattern.'
          ## return [System.IO.File]::ReadAllBytes("\OfflineDSC\lockscreen.png")
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\GetLockScreenImage.ps1')
            $XmlWriter.WriteString(${File GetLockScreenImage.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Lock Screen Image.ps1" Here-String and XML Element |
      ${File Lock Screen Image.ps1 Here-String} = $(
        "`n"
        "`t`t`ttry {`n"
        "`t`t`t  `$bytes = & $([System.Char]39)C:\Windows\Setup\Scripts\GetLockScreenImage.ps1$([System.Char]39)`n"
        "`t`t`t  [System.IO.File]::WriteAllBytes($([System.Char]39)C:\Windows\Setup\Scripts\LockScreenImage.png$([System.Char]39),`$bytes)`n"
        "`t`t`t  reg.exe add $([System.Char]34)HKLM\Software\Microsoft\Windows\CurrentVersion\PersonalizationCSP$([System.Char]34) /v $([System.Char]34)LockScreenImagePath$([System.Char]34) /t $([System.Char]34)REG_SZ$([System.Char]34) /d $([System.Char]34)C:\Windows\Setup\Scripts\LockScreenImage.png$([System.Char]34) /f`n"
        "`t`t`t} catch {`$_}`n"
        "`t`t"
        {
          try {
            $bytes = & 'C:\Windows\Setup\Scripts\GetLockScreenImage.ps1'
            [System.IO.File]::WriteAllBytes('C:\Windows\Setup\Scripts\LockScreenImage.png',$bytes)
            reg.exe add "HKLM\Software\Microsoft\Windows\CurrentVersion\PersonalizationCSP" /v "LockScreenImagePath" /t "REG_SZ" /d "C:\Windows\Setup\Scripts\LockScreenImage.png" /f
          } catch {$_}
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Lock Screen Image.ps1')
            $XmlWriter.WriteString(${File Lock Screen Image.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Shortcuts-Microsoft Edge-DELETE.ps1" Here-String and XML Element |
      ${File Shortcuts-Microsoft Edge-DELETE.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$InputHT = @{`n"
        "`t`t`t  LiteralPath = $([System.Char]39)C:\Users\Public\Desktop\Microsoft Edge.lnk$([System.Char]39)`n"
        "`t`t`t  ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  Verbose     = `$true`n"
        "`t`t`t}`n"
        "`t`t`tRemove-Item @InputHT`n"
        "`t`t"
        {
          $InputHT = @{
            LiteralPath = 'C:\Users\Public\Desktop\Microsoft Edge.lnk'
            ErrorAction = 'SilentlyContinue'
            Verbose     = $true
          }
          Remove-Item @InputHT
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Shortcuts-Microsoft Edge-DELETE.ps1')
            $XmlWriter.WriteString(${File Shortcuts-Microsoft Edge-DELETE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "UScheduler_Oobe DevHomeUpdate-REMOVE.ps1" Here-String and XML Element |
      ${File UScheduler_Oobe DevHomeUpdate-REMOVE.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$HT = @{`n"
        "`t`t`t  LiteralPath = $([System.Char]39)Registry::HKLM\Software\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate$([System.Char]39)`n"
        "`t`t`t  ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  Verbose     = `$true`n"
        "`t`t`t  Force       = `$true`n"
        "`t`t`t}`n"
        "`t`t`tRemove-Item @HT`n"
        "`t`t"
        {
          $HT = @{
            LiteralPath = 'Registry::HKLM\Software\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\DevHomeUpdate'
            ErrorAction = 'SilentlyContinue'
            Verbose     = $true
            Force       = $true
          }
          Remove-Item @HT
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UScheduler_Oobe DevHomeUpdate-REMOVE.ps1')
            $XmlWriter.WriteString(${File UScheduler_Oobe DevHomeUpdate-REMOVE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "UScheduler_Oobe OutlookUpdate-REMOVE.ps1" Here-String and XML Element |
      ${File UScheduler_Oobe OutlookUpdate-REMOVE.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$HT = @{`n"
        "`t`t`t  LiteralPath = $([System.Char]39)Registry::HKLM\Software\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate$([System.Char]39)`n"
        "`t`t`t  ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  Verbose     = `$true`n"
        "`t`t`t  Force       = `$true`n"
        "`t`t`t}`n"
        "`t`t`tRemove-Item @HT`n"
        "`t`t"
        {
          $HT = @{
            LiteralPath = 'Registry::HKLM\Software\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe\OutlookUpdate'
            ErrorAction = 'SilentlyContinue'
            Verbose     = $true
            Force       = $true
          }
          Remove-Item @HT
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UScheduler_Oobe OutlookUpdate-REMOVE.ps1')
            $XmlWriter.WriteString(${File UScheduler_Oobe OutlookUpdate-REMOVE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Sticky Keys-DISABLED Specialize version.ps1" Here-String and XML Element |
      ${File Sticky Keys-DISABLED Specialize version.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKU\.DEFAULT\Control Panel\Accessibility\StickyKeys$([System.Char]34) /v $([System.Char]34)Flags$([System.Char]34) /t $([System.Char]34)REG_SZ$([System.Char]34) /d $([System.Char]34)10$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKU\.DEFAULT\Control Panel\Accessibility\StickyKeys" /v "Flags" /t "REG_SZ" /d "10" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Sticky Keys-DISABLED Specialize version.ps1')
            $XmlWriter.WriteString(${File Sticky Keys-DISABLED Specialize version.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }

      #endregion
      #region | "Chat AutoInstall-DISABLED.ps1" Here-String and XML Element |
      ${File Chat AutoInstall-DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Communications$([System.Char]34) /v $([System.Char]34)ConfigureChatAutoInstall$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)0$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Communications" /v "ConfigureChatAutoInstall" /t "REG_DWORD" /d "0" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Chat AutoInstall-DISABLED.ps1')
            $XmlWriter.WriteString(${File Chat AutoInstall-DISABLED.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "News And Interests-DISALLOW.ps1" Here-String and XML Element |
      ${File News And Interests-DISALLOW.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\SOFTWARE\Policies\Microsoft\Dsh$([System.Char]34) /v $([System.Char]34)AllowNewsAndInterests$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)0$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t "REG_DWORD" /d "0" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\News And Interests-DISALLOW.ps1')
            $XmlWriter.WriteString(${File News And Interests-DISALLOW.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Windows Consumer Features-DISABLE.ps1" Here-String and XML Element |
      ${File Windows Consumer Features-DISABLE.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Windows\CloudContent$([System.Char]34) /v $([System.Char]34)DisableWindowsConsumerFeatures$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKLM\Software\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t "REG_DWORD" /d "1" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Windows Consumer Features-DISABLE.ps1')
            $XmlWriter.WriteString(${File Windows Consumer Features-DISABLE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Microsoft Edge-Prompt for MSA-DISABLED.ps1" Here-String and XML Element |
      ${File Microsoft Edge-Prompt for MSA-DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Edge$([System.Char]34) /v $([System.Char]34)HideFirstRunExperience$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)1$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKLM\Software\Policies\Microsoft\Edge" /v "HideFirstRunExperience" /t "REG_DWORD" /d "1" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Microsoft Edge-Prompt for MSA-DISABLED.ps1')
            $XmlWriter.WriteString(${File Microsoft Edge-Prompt for MSA-DISABLED.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Microsoft Edge-Background Mode-DISABLED.ps1" Here-String and XML Element |
      ${File Microsoft Edge-Background Mode-DISABLED.ps1 Here-String} = $(
        #region |  |

        #region |  |
        #"`n"
        #"`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Edge\Recommended$([System.Char]34) /v $([System.Char]34)BackgroundModeEnabled$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)0$([System.Char]34) /f`n"
        #"`t`t"
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Edge\Recommended$([System.Char]34) /v $([System.Char]34)BackgroundModeEnabled$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)0$([System.Char]34) /f`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          reg.exe add "HKLM\Software\Policies\Microsoft\Edge\Recommended" /v "BackgroundModeEnabled" /t "REG_DWORD" /d "0" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Microsoft Edge-Background Mode-DISABLED.ps1')
            $XmlWriter.WriteString(${File Microsoft Edge-Background Mode-DISABLED.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Microsoft Edge-Startup Boost-DISABLED.ps1" Here-String and XML Element |
      ${File Microsoft Edge-Startup Boost-DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`treg.exe add $([System.Char]34)HKLM\Software\Policies\Microsoft\Edge\Recommended$([System.Char]34) /v $([System.Char]34)StartupBoostEnabled$([System.Char]34) /t $([System.Char]34)REG_DWORD$([System.Char]34) /d $([System.Char]34)0$([System.Char]34) /f`n"
        "`t`t"
        {
          reg.exe add "HKLM\Software\Policies\Microsoft\Edge\Recommended" /v "StartupBoostEnabled" /t "REG_DWORD" /d "0" /f
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Microsoft Edge-Startup Boost-DISABLED.ps1')
            $XmlWriter.WriteString(${File Microsoft Edge-Startup Boost-DISABLED.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Lock Screen-Do Not Require Ctrl+Alt+Del.ps1" Here-String and XML Element |
      ${File Lock Screen-Do Not Require Ctrl+Alt+Del.ps1 Here-String} = $(
        "`n"
        "`t`t`ttry {`n"
        "`t`t`t  Get-Item -Path $([System.Char]34)HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization$([System.Char]34) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path $([System.Char]34)HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization$([System.Char]34)`n"
        "`t`t`t}`n"
        "`t`t`ttry {`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization$([System.Char]34) -Name $([System.Char]39)NoLockScreen$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization$([System.Char]34) -Name $([System.Char]39)NoLockScreen$([System.Char]39) -PropertyType $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t"
        {
          try {
            Get-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -ErrorAction 'Stop'
          } catch {
            New-Item -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization"
          }
          try {
            Get-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Name 'NoLockScreen' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\Personalization" -Name 'NoLockScreen' -PropertyType 'DWORD' -Value '1'
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Lock Screen-Do Not Require Ctrl+Alt+Del.ps1')
            $XmlWriter.WriteString(${File Lock Screen-Do Not Require Ctrl+Alt+Del.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Windows Command Processor Default Location.ps1" Here-String and XML Element |
      ${File Windows Command Processor Default Location.ps1 Here-String} = $(
        "`n"
        "`t`t`ttry {`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)HKLM:\Software\Microsoft\Command Processor$([System.Char]34) -Name $([System.Char]39)AutoRun$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)HKLM:\Software\Microsoft\Command Processor$([System.Char]34) -Name $([System.Char]39)AutoRun$([System.Char]39) -PropertyType $([System.Char]39)STRING$([System.Char]39) -Value $([System.Char]34)cd\ && cls$([System.Char]34)`n"
        "`t`t`t}`n"
        "`t`t"
        {
          try {
            Get-ItemProperty -Path "HKLM:\Software\Microsoft\Command Processor" -Name 'AutoRun' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "HKLM:\Software\Microsoft\Command Processor" -Name 'AutoRun' -PropertyType 'STRING' -Value "cd\ && cls"
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Windows Command Processor Default Location.ps1')
          $XmlWriter.WriteString(${File Windows Command Processor Default Location.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion

      ${File Specialize.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$SpecializeScriptBlocks = `$(`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\StorageSpaces2.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Storage Spaces-New Storage Pool.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Storage Spaces-New Virtual Disks.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Storage Spaces-Partition and Format Virtual Disks.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Environment Variables at System-Level.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Copy Operations from SystemDrive to DSC Alpha.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Windows Update-PAUSE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\No non-GPO audit policy settings.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\WSMan Envelope Size.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Module Extraction-Installation.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Password Length-Unlimited.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Cloud-Optimized Content-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Register Scheduled Task to Unlock Start Layout.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Audit Process Launch-ENABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Status Messages Highly Detailed.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\SetStartPins.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Graphical Settings Part 1.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Disable Automatic Restart SignOn-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Lock Screen Image.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Shortcuts-Microsoft Edge-DELETE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\UScheduler_Oobe DevHomeUpdate-REMOVE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\UScheduler_Oobe OutlookUpdate-REMOVE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Sticky Keys-DISABLED Specialize version.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Chat AutoInstall-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\News And Interests-DISALLOW.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Windows Consumer Features-DISABLE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Microsoft Edge-Prompt for MSA-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Microsoft Edge-Background Mode-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Microsoft Edge-Startup Boost-DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Lock Screen-Do Not Require Ctrl+Alt+Del.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Windows Command Processor Default Location.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t)`n`t`t"


        "`n"
        "`t`t`t`n"
        "`t`t`t& {`n"
        "`t`t`t  [System.Single] `$Complete = 0`n"
        "`t`t`t  [System.Single] `$Increment = 100 / `$SpecializeScriptBlocks.Count`n"
        "`t`t`t  foreach (`$script in `$SpecializeScriptBlocks) {`n"
        "`t`t`t    Write-Progress -Activity $([System.Char]39)Running scriptblocks in Specialize.ps1. Do not close this window.$([System.Char]39) -PercentComplete `$Complete`n"
        "`t`t`t    $([System.Char]34)*** Will now execute command `$([System.Char]171){0}`$([System.Char]187)$([System.Char]34) -f `$(`n"
        "`t`t`t      `$script.ToString().Trim() -replace $([System.Char]39)\s+$([System.Char]39), $([System.Char]39) $([System.Char]39) -replace $([System.Char]39)^(.{99})(.+)`$$([System.Char]39), $([System.Char]34)`$([System.Char]36)1`$([System.Char]2026)$([System.Char]34)`n"
        "`t`t`t    )`n"
        "`t`t`t    `$start = [System.DateTime]::Now`n"
        "`t`t`t    & `$script`n"
        "`t`t`t    $([System.Char]39)*** Finished executing command after {0:0} ms.$([System.Char]39) -f [System.DateTime]::Now.Subtract(`$start).TotalMilliseconds`n"
        "`t`t`t    `$Complete += `$Increment`n"
        "`t`t`t  }`n"
        "`t`t`t} *>&1 | Out-String -Width 1KB -Stream >> $([System.Char]34)C:\Windows\Setup\Scripts\Specialize.log$([System.Char]34)`n"
        "`t`t"

        #endregion
        # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          $SpecializeScriptBlocks = $(
            {${Script File Path} = 'C:\Windows\Setup\Scripts\StorageSpaces2.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Storage Spaces-New Storage Pool.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Storage Spaces-New Virtual Disks.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Storage Spaces-Partition and Format Virtual Disks.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Environment Variables at System-Level.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Copy Operations from SystemDrive to DSC Alpha.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\Windows Update-PAUSE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\No non-GPO audit policy settings.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\WSMan Envelope Size.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Module Extraction-Installation.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Password Length-Unlimited.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Cloud-Optimized Content-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Register Scheduled Task to Unlock Start Layout.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Audit Process Launch-ENABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Status Messages Highly Detailed.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\SetStartPins.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Graphical Settings Part 1.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Disable Automatic Restart SignOn-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Lock Screen Image.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Shortcuts-Microsoft Edge-DELETE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\UScheduler_Oobe DevHomeUpdate-REMOVE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\UScheduler_Oobe OutlookUpdate-REMOVE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Sticky Keys-DISABLED Specialize version.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Chat AutoInstall-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\News And Interests-DISALLOW.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Windows Consumer Features-DISABLE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Microsoft Edge-Prompt for MSA-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Microsoft Edge-Background Mode-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Microsoft Edge-Startup Boost-DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Lock Screen-Do Not Require Ctrl+Alt+Del.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Windows Command Processor Default Location.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
          )

          & {
            [System.Single] $Complete = 0
            [System.Single] $Increment = 100 / $SpecializeScriptBlocks.Count
            foreach ($script in $SpecializeScriptBlocks) {
              Write-Progress -Activity 'Running scriptblocks in Specialize.ps1. Do not close this window.' -PercentComplete $Complete
              "*** Will now execute command $([System.Char]171){0}$([System.Char]187)" -f $(
                $script.ToString().Trim() -replace '\s+', ' ' -replace '^(.{99})(.+)$', "$([System.Char]36)1$([System.Char]2026)"
              )
              $start = [System.DateTime]::Now
              & $script
              '*** Finished executing command after {0:0} ms.' -f [System.DateTime]::Now.Subtract($start).TotalMilliseconds
              $Complete += $Increment
            }
          } *>&1 | Out-String -Width 1KB -Stream >> "C:\Windows\Setup\Scripts\Specialize.log"
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Specialize.ps1')
          $XmlWriter.WriteString(${File Specialize.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion







      #region | DefaultUser.ps1 Here-String | Code runs during Specialize pass, after specialize.ps1 | D Scripts |
      # Mostly Desktop Experience ---> TaskbarLayoutModification, UnlockStartLayout, and much much more |
      if (-not (${Windows Server Image Index-XML} % 2)) { # TEMPLATE | TEMPLATE | TEMPLATE | TEMPLATE |
        #region | template |
        #region |  |
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8

        } | Out-Null
        #endregion


        #region | template |
        #region |  |
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8

        } | Out-Null
        #endregion



        #region | template |
        #region |  |
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8

        } | Out-Null
        #endregion



        #region | template |
        #region |  |
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8

        } | Out-Null
        #endregion
      }
      if ( # Desktop Experience | TaskbarLayoutModification | Delete If Possible |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | TaskbarLayoutModification.xml Here-String |
        ${file TaskbarLayoutModification.xml} = New-TemporaryFile
        ${XmlFile TaskbarLayoutModification.xml} = Rename-Item -Path "${file TaskbarLayoutModification.xml}" -NewName $(${file TaskbarLayoutModification.xml}.BaseName + '.xml') -PassThru
        ${XmlWriterSettings TaskbarLayoutModification.xml} = [System.Xml.XmlWriterSettings]::New()
        ${XmlWriterSettings TaskbarLayoutModification.xml}.OmitXmlDeclaration = $true
        ${XmlWriterSettings TaskbarLayoutModification.xml}.NewLineOnAttributes = $false
        ${XmlWriterSettings TaskbarLayoutModification.xml}.Indent = $true
        ${XmlWriter TaskbarLayoutModification.xml} = [System.Xml.XmlWriter]::Create(${XmlFile TaskbarLayoutModification.xml}.FullName,${XmlWriterSettings TaskbarLayoutModification.xml})

        ${XmlWriter TaskbarLayoutModification.xml}.WriteStartDocument()
          ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('LayoutModificationTemplate','http://schemas.microsoft.com/Start/2014/LayoutModification')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','defaultlayout',$null,'http://schemas.microsoft.com/Start/2014/FullDefaultLayout')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','start',$null,'http://schemas.microsoft.com/Start/2014/StartLayout')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','taskbar',$null,'http://schemas.microsoft.com/Start/2014/TaskbarLayout')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('Version','1')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('CustomTaskbarLayoutCollection')
              ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('PinListPlacement','Replace')
              ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('TaskbarLayout','http://schemas.microsoft.com/Start/2014/FullDefaultLayout')
                ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('TaskbarPinList','http://schemas.microsoft.com/Start/2014/TaskbarLayout')
                  ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('DesktopApp','http://schemas.microsoft.com/Start/2014/TaskbarLayout')
                    ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('DesktopApplicationLinkPath','#leaveempty')
                  ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
                ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
              ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
            ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
          ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
        ${XmlWriter TaskbarLayoutModification.xml}.WriteEndDocument()
        ${XmlWriter TaskbarLayoutModification.xml}.Close()
        Remove-Variable -Name 'XmlWriter TaskbarLayoutModification.xml'
        Remove-Variable -Name 'XmlWriterSettings TaskbarLayoutModification.xml'

        ${File TaskbarLayoutModification.xml Here-String} = $(
          $([System.Char]10)
          (
            Get-Content -Path ${XmlFile TaskbarLayoutModification.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
          ) -join $([System.Char]10)
          $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml')
            $XmlWriter.WriteString(${File TaskbarLayoutModification.xml Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      #region | "TaskbarLayoutModification.xml" XML Element |
      ${file TaskbarLayoutModification.xml} = New-TemporaryFile
      ${XmlFile TaskbarLayoutModification.xml} = Rename-Item -Path "${file TaskbarLayoutModification.xml}" -NewName $(${file TaskbarLayoutModification.xml}.BaseName + '.xml') -PassThru
      ${XmlWriterSettings TaskbarLayoutModification.xml} = [System.Xml.XmlWriterSettings]::New()
      ${XmlWriterSettings TaskbarLayoutModification.xml}.OmitXmlDeclaration = $true
      ${XmlWriterSettings TaskbarLayoutModification.xml}.NewLineOnAttributes = $false
      ${XmlWriterSettings TaskbarLayoutModification.xml}.Indent = $true
      ${XmlWriter TaskbarLayoutModification.xml} = [System.Xml.XmlWriter]::Create(${XmlFile TaskbarLayoutModification.xml}.FullName,${XmlWriterSettings TaskbarLayoutModification.xml})

      ${XmlWriter TaskbarLayoutModification.xml}.WriteStartDocument()
        ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('LayoutModificationTemplate','http://schemas.microsoft.com/Start/2014/LayoutModification')
          ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','defaultlayout',$null,'http://schemas.microsoft.com/Start/2014/FullDefaultLayout')
          ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','start',$null,'http://schemas.microsoft.com/Start/2014/StartLayout')
          ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('xmlns','taskbar',$null,'http://schemas.microsoft.com/Start/2014/TaskbarLayout')
          ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('Version','1')
          ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('CustomTaskbarLayoutCollection')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('PinListPlacement','Replace')
            ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('TaskbarLayout','http://schemas.microsoft.com/Start/2014/FullDefaultLayout')
              ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('TaskbarPinList','http://schemas.microsoft.com/Start/2014/TaskbarLayout')
                ${XmlWriter TaskbarLayoutModification.xml}.WriteStartElement('DesktopApp','http://schemas.microsoft.com/Start/2014/TaskbarLayout')
                  ${XmlWriter TaskbarLayoutModification.xml}.WriteAttributeString('DesktopApplicationLinkPath','#leaveempty')
                ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
              ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
            ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
          ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
        ${XmlWriter TaskbarLayoutModification.xml}.WriteEndElement()
      ${XmlWriter TaskbarLayoutModification.xml}.WriteEndDocument()
      ${XmlWriter TaskbarLayoutModification.xml}.Close()
      Remove-Variable -Name 'XmlWriter TaskbarLayoutModification.xml'
      Remove-Variable -Name 'XmlWriterSettings TaskbarLayoutModification.xml'

      ${File TaskbarLayoutModification.xml Here-String} = $(
        $([System.Char]10)
        (
          Get-Content -Path ${XmlFile TaskbarLayoutModification.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
        ) -join $([System.Char]10)
        $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml')
          $XmlWriter.WriteString(${File TaskbarLayoutModification.xml Here-String})
        $XmlWriter.WriteEndElement()
      #endregion

      if ( # Desktop Experience | UnlockStartLayout | Delete If Possible |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | UnlockStartLayout.vbs Here-String |
        ${File UnlockStartLayout.vbs Here-String} = $(
          "`n"
          "`t`t`tHKU = &H80000003`n"
          "`t`t`tSet reg = GetObject($([System.Char]34)winmgmts://./root/default:StdRegProv$([System.Char]34))`n"
          "`t`t`tSet fso = CreateObject($([System.Char]34)Scripting.FileSystemObject$([System.Char]34))`n"
          "`n"
          "`t`t`tIf reg.EnumKey(HKU, $([System.Char]34)$([System.Char]34), sids) = 0 Then`n"
          "`t`t`t  If Not IsNull(sids) Then`n"
          "`t`t`t    For Each sid In sids`n"
          "`t`t`t      key = sid + $([System.Char]34)\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34)`n"
          "`t`t`t      name = $([System.Char]34)LockedStartLayout$([System.Char]34)`n"
          "`t`t`t      If reg.GetDWORDValue(HKU, key, name, existing) = 0 Then`n"
          "`t`t`t        reg.SetDWORDValue HKU, key, name, 0`n"
          "`t`t`t      End If`n"
          "`t`t`t    Next`n"
          "`t`t`t  End If`n"
          "`t`t`tEnd If`n"
          #"`t`t"
          "`t"
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UnlockStartLayout.vbs')
            $XmlWriter.WriteString(${File UnlockStartLayout.vbs Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
        #region | UnlockStartLayout.xml Here-String |
        ${file UnlockStartLayout.xml} = New-TemporaryFile
        ${XmlFile UnlockStartLayout.xml} = Rename-Item -Path "${file UnlockStartLayout.xml}" -NewName $(${file UnlockStartLayout.xml}.BaseName + '.xml') -PassThru
        ${XmlWriterSettings UnlockStartLayout.xml} = [System.Xml.XmlWriterSettings]::New()
        ${XmlWriterSettings UnlockStartLayout.xml}.OmitXmlDeclaration = $true
        ${XmlWriterSettings UnlockStartLayout.xml}.NewLineOnAttributes = $false
        ${XmlWriterSettings UnlockStartLayout.xml}.Indent = $true
        ${XmlWriter UnlockStartLayout.xml} = [System.Xml.XmlWriter]::Create(${XmlFile UnlockStartLayout.xml}.FullName,${XmlWriterSettings UnlockStartLayout.xml})

        ${XmlWriter UnlockStartLayout.xml}.WriteStartDocument()
          ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Task','http://schemas.microsoft.com/windows/2004/02/mit/task')
            ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('version','1.2')
              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Triggers')
                ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('EventTrigger')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Enabled','true')
                  ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Subscription')
                    ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('QueryList')
                      ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Query')
                        ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('Id','0')
                        ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('Path','Application')
                        ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Select')
                          ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('Path','Application')
                          ${XmlWriter UnlockStartLayout.xml}.WriteString("*[System[Provider[@Name='UnattendGenerator'] and EventID=1]]")
                        ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
                      ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
                    ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
                  ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
                ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Principals')
                ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Principal')
                  ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('id','Author')
                    ${XmlWriter UnlockStartLayout.xml}.WriteElementString('UserId','S-1-5-18')
                    ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunLevel','LeastPrivilege')
                ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Settings')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('MultipleInstancesPolicy','IgnoreNew')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('DisallowStartIfOnBatteries','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StopIfGoingOnBatteries','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('AllowHardTerminate','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StartWhenAvailable','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunOnlyIfNetworkAvailable','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('IdleSettings')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StopOnIdleEnd','true')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RestartOnIdle','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('AllowStartOnDemand','true')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Enabled','true')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Hidden','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunOnlyIfIdle','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('WakeToRun','false')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('ExecutionTimeLimit','PT72H')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Priority','7')
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Actions')
                ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('Context','Author')
                ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Exec')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Command','C:\Windows\System32\wscript.exe')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Arguments','C:\Windows\Setup\Scripts\UnlockStartLayout.vbs')
                ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
          ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
        ${XmlWriter UnlockStartLayout.xml}.WriteEndDocument()
        ${XmlWriter UnlockStartLayout.xml}.Close()
        Remove-Variable -Name 'XmlWriter UnlockStartLayout.xml'
        Remove-Variable -Name 'XmlWriterSettings UnlockStartLayout.xml'

        ${File UnlockStartLayout.xml Here-String} = $(
          $([System.Char]10)
          (
            Get-Content -Path ${XmlFile UnlockStartLayout.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
          ) -join $([System.Char]10)
          $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UnlockStartLayout.xml')
            $XmlWriter.WriteString(${File UnlockStartLayout.xml Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      #region | "UnlockStartLayout.vbs" Here-String |
      ${File UnlockStartLayout.vbs Here-String} = $(
        #region |  |
        "`n"
        "`t`t`tHKU = &H80000003`n"
        "`t`t`tSet reg = GetObject($([System.Char]34)winmgmts://./root/default:StdRegProv$([System.Char]34))`n"
        "`t`t`tSet fso = CreateObject($([System.Char]34)Scripting.FileSystemObject$([System.Char]34))`n"
        "`t`t`tIf reg.EnumKey(HKU, $([System.Char]34)$([System.Char]34), sids) = 0 Then`n"
        "`t`t`t  If Not IsNull(sids) Then`n"
        "`t`t`t    For Each sid In sids`n"
        "`t`t`t      key = sid + $([System.Char]34)\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34)`n"
        "`t`t`t      name = $([System.Char]34)LockedStartLayout$([System.Char]34)`n"
        "`t`t`t      If reg.GetDWORDValue(HKU, key, name, existing) = 0 Then`n"
        "`t`t`t        reg.SetDWORDValue HKU, key, name, 0`n"
        "`t`t`t      End If`n"
        "`t`t`t    Next`n"
        "`t`t`t  End If`n"
        "`t`t`tEnd If`n"
        "`t`t"
        #endregion
        { # UnlockStartLayout.vbs Plain-Text | Converted to ${File UnlockStartLayout.vbs Here-String} with 'ConvertTo-HereStringCompatible' |
          ${UnlockStartLayout.vbs Plain-Text} = 'HKU = &H80000003
            Set reg = GetObject("winmgmts://./root/default:StdRegProv")
            Set fso = CreateObject("Scripting.FileSystemObject")
            If reg.EnumKey(HKU, "", sids) = 0 Then
              If Not IsNull(sids) Then
                For Each sid In sids
                  key = sid + "\Software\Policies\Microsoft\Windows\Explorer"
                  name = "LockedStartLayout"
                  If reg.GetDWORDValue(HKU, key, name, existing) = 0 Then
                    reg.SetDWORDValue HKU, key, name, 0
                  End If
                Next
              End If
            End If'
          ${UnlockStartLayout.vbs Plain-Text} | Set-Clipboard;         ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UnlockStartLayout.vbs')
          $XmlWriter.WriteString(${File UnlockStartLayout.vbs Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "UnlockStartLayout.xml" Here-String |
      ${file UnlockStartLayout.xml} = New-TemporaryFile
      ${XmlFile UnlockStartLayout.xml} = Rename-Item -Path "${file UnlockStartLayout.xml}" -NewName $(${file UnlockStartLayout.xml}.BaseName + '.xml') -PassThru
      ${XmlWriterSettings UnlockStartLayout.xml} = [System.Xml.XmlWriterSettings]::New()
      ${XmlWriterSettings UnlockStartLayout.xml}.OmitXmlDeclaration = $true
      ${XmlWriterSettings UnlockStartLayout.xml}.NewLineOnAttributes = $false
      ${XmlWriterSettings UnlockStartLayout.xml}.Indent = $true
      ${XmlWriter UnlockStartLayout.xml} = [System.Xml.XmlWriter]::Create(${XmlFile UnlockStartLayout.xml}.FullName,${XmlWriterSettings UnlockStartLayout.xml})

      ${XmlWriter UnlockStartLayout.xml}.WriteStartDocument()
        ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Task','http://schemas.microsoft.com/windows/2004/02/mit/task')
          ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('version','1.2')
            ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Triggers')
              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('EventTrigger')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Enabled','true')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Subscription',"<QueryList><Query Id=$([System.Char]34)0$([System.Char]34) Path=$([System.Char]34)Application$([System.Char]34)><Select Path=$([System.Char]34)Application$([System.Char]34)>*[System[Provider[@Name='UnattendGenerator'] and EventID=1]]</Select></Query></QueryList>")
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
            ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

            ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Principals')
              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Principal')
                ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('id','Author')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('UserId','S-1-5-18')
                  ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunLevel','LeastPrivilege')
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
            ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

            ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Settings')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('MultipleInstancesPolicy','IgnoreNew')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('DisallowStartIfOnBatteries','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StopIfGoingOnBatteries','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('AllowHardTerminate','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StartWhenAvailable','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunOnlyIfNetworkAvailable','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('IdleSettings')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('StopOnIdleEnd','true')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RestartOnIdle','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('AllowStartOnDemand','true')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Enabled','true')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Hidden','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('RunOnlyIfIdle','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('WakeToRun','false')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('ExecutionTimeLimit','PT72H')
              ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Priority','7')
            ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()

            ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Actions')
              ${XmlWriter UnlockStartLayout.xml}.WriteAttributeString('Context','Author')
              ${XmlWriter UnlockStartLayout.xml}.WriteStartElement('Exec')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Command','C:\Windows\System32\wscript.exe')
                ${XmlWriter UnlockStartLayout.xml}.WriteElementString('Arguments','C:\Windows\Setup\Scripts\UnlockStartLayout.vbs')
              ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
            ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
        ${XmlWriter UnlockStartLayout.xml}.WriteEndElement()
      ${XmlWriter UnlockStartLayout.xml}.WriteEndDocument()
      ${XmlWriter UnlockStartLayout.xml}.Close()
      Remove-Variable -Name 'XmlWriter UnlockStartLayout.xml'
      Remove-Variable -Name 'XmlWriterSettings UnlockStartLayout.xml'

      ${File UnlockStartLayout.xml Here-String} = $(
        $([System.Char]10)
        (
          Get-Content -Path ${XmlFile UnlockStartLayout.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
        ) -join $([System.Char]10)
        $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UnlockStartLayout.xml')
          $XmlWriter.WriteString(${File UnlockStartLayout.xml Here-String})
        $XmlWriter.WriteEndElement()
      #endregion

      if ( # Desktop Experience | ShowAllTrayIcons |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | ShowAllTrayIcons.ps1 Here-String |
        ${File ShowAllTrayIcons.ps1 Here-String} = $(
          "`n"
          "`t`t`t`$RawXml = Get-Content -LiteralPath $([System.Char]34)C:\Windows\Setup\Scripts\ShowAllTrayIcons.xml$([System.Char]34) -Raw`n"
          "`t`t`tRegister-ScheduledTask -TaskName $([System.Char]39)ShowAllTrayIcons$([System.Char]39) -Xml `$RawXml`n"
          #"`t`t"
          "`t"
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\ShowAllTrayIcons.ps1')
            $XmlWriter.WriteString(${File ShowAllTrayIcons.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        #endregion

        #region | ShowAllTrayIcons.xml Here-String |
        ${file ShowAllTrayIcons.xml} = New-TemporaryFile
        ${XmlFile ShowAllTrayIcons.xml} = Rename-Item -Path "${file ShowAllTrayIcons.xml}" -NewName $(${file ShowAllTrayIcons.xml}.BaseName + '.xml') -PassThru
        ${XmlWriterSettings ShowAllTrayIcons.xml} = [System.Xml.XmlWriterSettings]::New()
        ${XmlWriterSettings ShowAllTrayIcons.xml}.OmitXmlDeclaration = $true
        ${XmlWriterSettings ShowAllTrayIcons.xml}.NewLineOnAttributes = $false
        ${XmlWriterSettings ShowAllTrayIcons.xml}.Indent = $true
        ${XmlWriter ShowAllTrayIcons.xml} = [System.Xml.XmlWriter]::Create(${XmlFile ShowAllTrayIcons.xml}.FullName,${XmlWriterSettings ShowAllTrayIcons.xml})
        ${XmlWriter ShowAllTrayIcons.xml}.WriteStartDocument()
          ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Task','http://schemas.microsoft.com/windows/2004/02/mit/task')
            ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('version','1.2')

              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Triggers')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('LogonTrigger')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Repetition')
                    ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Interval','PT1M')
                    ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopAtDurationEnd','false')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Enabled','true')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Principals')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Principal')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('id','Author')
                    ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('GroupId','S-1-5-32-545')
                    ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunLevel','LeastPrivilege')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Settings')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('MultipleInstancesPolicy','IgnoreNew')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('DisallowStartIfOnBatteries','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopIfGoingOnBatteries','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('AllowHardTerminate','true')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StartWhenAvailable','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunOnlyIfNetworkAvailable','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('IdleSettings')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopOnIdleEnd','true')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RestartOnIdle','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('AllowStartOnDemand','true')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Enabled','true')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Hidden','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunOnlyIfIdle','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('WakeToRun','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('ExecutionTimeLimit','PT72H')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Priority','7')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Actions')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('Context','Author')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Exec')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Command','%windir%\System32\conhost.exe')
                  #${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Arguments',"--headless %windir%\System32\WindowsPowerShell\v1.0\powershell.exe -WindowStyle Hidden -NoProfile -NonInteractive -Command $([System.Char]34)Set-ItemProperty -Path 'Registry::HKCU\Control Panel\NotifyIconSettings\*' -Name 'IsPromoted' -Value 1 -Type 'DWord'$([System.Char]34)")
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Arguments',-join $(
                    "--headless "
                    "%windir%\System32\WindowsPowerShell\v1.0\powershell.exe "
                    "-WindowStyle Hidden "
                    "-NoProfile "
                    "-NonInteractive "
                    "-Command $([System.Char]34)Set-ItemProperty -Path 'Registry::HKCU\Control Panel\NotifyIconSettings\*' -Name 'IsPromoted' -Value 1 -Type 'DWord';$([System.Char]34)"
                  ))
                ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
          ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
        ${XmlWriter ShowAllTrayIcons.xml}.WriteEndDocument()
        ${XmlWriter ShowAllTrayIcons.xml}.Close()
        Remove-Variable -Name 'XmlWriter ShowAllTrayIcons.xml'
        Remove-Variable -Name 'XmlWriterSettings ShowAllTrayIcons.xml'

        ${File ShowAllTrayIcons.xml Here-String} = $(
          $([System.Char]10)
          (
            Get-Content -Path ${XmlFile ShowAllTrayIcons.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
          ) -join $([System.Char]10)
          $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\ShowAllTrayIcons.xml')
            $XmlWriter.WriteString(${File ShowAllTrayIcons.xml Here-String})
          $XmlWriter.WriteEndElement()
        #endregion

        #region | ShowAllTrayIcons.vbs Here-String |
        ${File ShowAllTrayIcons.vbs Here-String} = $(
          "`n"
          "`t`t`tHKCU = &H80000001`n"
          "`t`t`tkey = $([System.Char]34)Control Panel\NotifyIconSettings$([System.Char]34)`n"
          "`t`t`tSet reg = GetObject($([System.Char]34)winmgmts://./root/default:StdRegProv$([System.Char]34))`n"
          "`t`t`tIf reg.EnumKey(HKCU, key, names) = 0 Then`n"
          "`t`t`t  If Not IsNull(names) Then`n"
          "`t`t`t    For Each name In names`n"
          "`t`t`t      reg.SetDWORDValue HKCU, key + $([System.Char]34)\$([System.Char]34) + name, $([System.Char]34)IsPromoted$([System.Char]34), 1`n"
          "`t`t`t    Next`n"
          "`t`t`t  End If`n"
          "`t`t`tEnd If`n"
          #"`t`t"
          "`t"
        ) -join ''
        <# 'C:\Windows\Setup\Scripts\ShowAllTrayIcons.vbs' |
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\ShowAllTrayIcons.vbs')
            $XmlWriter.WriteString(${File ShowAllTrayIcons.vbs Here-String})
          $XmlWriter.WriteEndElement()
        #>
        #endregion
      }
      #region | "ShowAllTrayIcons.xml" Here-String |
      ${file ShowAllTrayIcons.xml} = New-TemporaryFile
      ${XmlFile ShowAllTrayIcons.xml} = Rename-Item -Path "${file ShowAllTrayIcons.xml}" -NewName $(${file ShowAllTrayIcons.xml}.BaseName + '.xml') -PassThru
      ${XmlWriterSettings ShowAllTrayIcons.xml} = [System.Xml.XmlWriterSettings]::New()
      ${XmlWriterSettings ShowAllTrayIcons.xml}.OmitXmlDeclaration = $true
      ${XmlWriterSettings ShowAllTrayIcons.xml}.NewLineOnAttributes = $false
      ${XmlWriterSettings ShowAllTrayIcons.xml}.Indent = $true
      ${XmlWriter ShowAllTrayIcons.xml} = [System.Xml.XmlWriter]::Create(${XmlFile ShowAllTrayIcons.xml}.FullName,${XmlWriterSettings ShowAllTrayIcons.xml})
      ${XmlWriter ShowAllTrayIcons.xml}.WriteStartDocument()
        ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Task','http://schemas.microsoft.com/windows/2004/02/mit/task')
          ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('version','1.2')

            ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Triggers')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('LogonTrigger')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Repetition')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Interval','PT1M')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopAtDurationEnd','false')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Enabled','true')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
            ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

            ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Principals')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Principal')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('id','Author')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('GroupId','S-1-5-32-545')
                  ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunLevel','LeastPrivilege')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
            ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

            ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Settings')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('MultipleInstancesPolicy','IgnoreNew')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('DisallowStartIfOnBatteries','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopIfGoingOnBatteries','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('AllowHardTerminate','true')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StartWhenAvailable','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunOnlyIfNetworkAvailable','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('IdleSettings')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('StopOnIdleEnd','true')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RestartOnIdle','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('AllowStartOnDemand','true')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Enabled','true')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Hidden','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('RunOnlyIfIdle','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('WakeToRun','false')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('ExecutionTimeLimit','PT72H')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Priority','7')
            ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()

            ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Actions')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteAttributeString('Context','Author')
              ${XmlWriter ShowAllTrayIcons.xml}.WriteStartElement('Exec')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Command','%windir%\System32\conhost.exe')
                ${XmlWriter ShowAllTrayIcons.xml}.WriteElementString('Arguments',-join $(
                  "--headless "
                  "%windir%\System32\WindowsPowerShell\v1.0\powershell.exe "
                  #"-WindowStyle Hidden "
                  "-WindowStyle $([System.Char]39)Hidden$([System.Char]39) "
                  "-NoProfile "
                  "-NonInteractive "
                  "-Command $([System.Char]34)Set-ItemProperty -Path 'Registry::HKCU\Control Panel\NotifyIconSettings\*' -Name 'IsPromoted' -Value 1 -Type 'DWord';$([System.Char]34)"
                ))
              ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
            ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
        ${XmlWriter ShowAllTrayIcons.xml}.WriteEndElement()
      ${XmlWriter ShowAllTrayIcons.xml}.WriteEndDocument()
      ${XmlWriter ShowAllTrayIcons.xml}.Close()
      Remove-Variable -Name 'XmlWriter ShowAllTrayIcons.xml'
      Remove-Variable -Name 'XmlWriterSettings ShowAllTrayIcons.xml'

      ${File ShowAllTrayIcons.xml Here-String} = $(
        $([System.Char]10)
        (
          Get-Content -Path ${XmlFile ShowAllTrayIcons.xml}.FullName | ForEach-Object -Process {"`t`t`t" + $_}
        ) -join $([System.Char]10)
        $([System.Char]10) + $([System.Char]9) + $([System.Char]9)
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\ShowAllTrayIcons.xml')
            $XmlWriter.WriteString(${File ShowAllTrayIcons.xml Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "ShowAllTrayIcons.vbs" Here-String | Can We Delete? |
      ${File ShowAllTrayIcons.vbs Here-String} = $(
        "`n"
        "`t`t`tHKCU = &H80000001`n"
        "`t`t`tkey = $([System.Char]34)Control Panel\NotifyIconSettings$([System.Char]34)`n"
        "`t`t`tSet reg = GetObject($([System.Char]34)winmgmts://./root/default:StdRegProv$([System.Char]34))`n"
        "`t`t`tIf reg.EnumKey(HKCU, key, names) = 0 Then`n"
        "`t`t`t  If Not IsNull(names) Then`n"
        "`t`t`t    For Each name In names`n"
        "`t`t`t      reg.SetDWORDValue HKCU, key + $([System.Char]34)\$([System.Char]34) + name, $([System.Char]34)IsPromoted$([System.Char]34), 1`n"
        "`t`t`t    Next`n"
        "`t`t`t  End If`n"
        "`t`t`tEnd If`n"
        "`t`t"
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\ShowAllTrayIcons.vbs')
            $XmlWriter.WriteString(${File ShowAllTrayIcons.vbs Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Taskbar System Tray Icons-Always Show.ps1" Here-String |
      ${File Taskbar System Tray Icons-Always Show.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$RawXml = Get-Content -LiteralPath $([System.Char]34)C:\Windows\Setup\Scripts\ShowAllTrayIcons.xml$([System.Char]34) -Raw`n"
        "`t`t`tRegister-ScheduledTask -TaskName $([System.Char]39)ShowAllTrayIcons$([System.Char]39) -Xml `$RawXml`n"
        "`t`t"
        { # Taskbar System Tray Icons-Always Show.ps1 Plain-Text | Converted to ${File Taskbar System Tray Icons-Always Show.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $RawXml = Get-Content -LiteralPath "C:\Windows\Setup\Scripts\ShowAllTrayIcons.xml" -Raw
          Register-ScheduledTask -TaskName 'ShowAllTrayIcons' -Xml $RawXml
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1')
            $XmlWriter.WriteString(${File Taskbar System Tray Icons-Always Show.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion

      if ( # Desktop Experience | SetStartPins |
        $false # -not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | SetStartPins.ps1 Here-String |
        ${File SetStartPins.ps1 Here-String} = $(
          "`n"
          "`t`t`t`$json = $([System.Char]39)`n"
          "`t`t`t  {`n"
          "`t`t`t    $([System.Char]34)pinnedList$([System.Char]34):[`n"
          "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%APPDATA%\\Microsoft\\Windows\\Start Menu\\Programs\\Windows PowerShell\\Windows PowerShell.lnk$([System.Char]34)},`n"
          "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\Visual Studio Code\\Visual Studio Code.lnk$([System.Char]34)},`n"
          "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\PowerShell\\PowerShell 7 (x64).lnk$([System.Char]34)},`n"
          "`t`t`t      {$([System.Char]34)desktopAppLink$([System.Char]34):$([System.Char]34)%ALLUSERSPROFILE%\\Microsoft\\Windows\\Start Menu\\Programs\\OneDrive.lnk$([System.Char]34)}`n"
          "`t`t`t    ]`n"
          "`t`t`t  }`n"
          "`t`t`t$([System.Char]39)`n"
          "`t`t`t`$key = $([System.Char]39)Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device$([System.Char]39)$([System.Char]10)"
          "`t`t`tNew-Item -Path `$key -ItemType $([System.Char]39)Directory$([System.Char]39) -ErrorAction $([System.Char]39)SilentlyContinue$([System.Char]39)$([System.Char]10)"
          "`t`t`t`$key = $([System.Char]39)Registry::HKLM\SOFTWARE\Microsoft\PolicyManager\current\device\Start$([System.Char]39)$([System.Char]10)"
          "`t`t`tNew-Item -Path `$key -ItemType $([System.Char]39)Directory$([System.Char]39) -ErrorAction $([System.Char]39)SilentlyContinue$([System.Char]39)$([System.Char]10)"
          "`t`t`tSet-ItemProperty -LiteralPath `$key -Name $([System.Char]39)ConfigureStartPins$([System.Char]39) -Value `$json -Type $([System.Char]39)String$([System.Char]39)$([System.Char]10)"
          #"`t`t"
          "`t"
        ) -join ''
        <#
          Export-StartLayout -Path "$env:NoSync\startpinlayout.json"
          $json = Get-Content "$env:NoSync\startpinlayout.json" -Raw
        #>
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetStartPins.ps1')
            $XmlWriter.WriteString(${File SetStartPins.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      if ( # Desktop Experience | SetColorTheme |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | SetColorTheme.ps1 Here-String |
        ${File SetColorTheme.ps1 Here-String} = $(
          "`n"
          "`t`t`t`$lightThemeSystem = 0;`n"
          "`t`t`t`$lightThemeApps = 0;`n"
          "`t`t`t`$accentColorOnStart = 0;`n"
          "`t`t`t`$enableTransparency = 0;`n"
          "`t`t`t`$htmlAccentColor = $([System.Char]39)#0078D4$([System.Char]39);`n"
          "`t`t`t& {`n"
          "`t`t`t  `$params = @{`n"
          "`t`t`t    LiteralPath = $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize$([System.Char]39);`n"
          "`t`t`t    Force = `$true;`n"
          "`t`t`t    Type = $([System.Char]39)DWord$([System.Char]39);`n"
          "`t`t`t  };`n"
          "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)SystemUsesLightTheme$([System.Char]39) -Value `$lightThemeSystem;`n"
          "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)AppsUseLightTheme$([System.Char]39) -Value `$lightThemeApps;`n"
          "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)ColorPrevalence$([System.Char]39) -Value `$accentColorOnStart;`n"
          "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)EnableTransparency$([System.Char]39) -Value `$enableTransparency;`n"
          "`t`t`t};`n"
          "`t`t`t& {`n"
          "`t`t`t  Add-Type -AssemblyName $([System.Char]39)System.Drawing$([System.Char]39);`n"
          "`t`t`t  `$accentColor = [System.Drawing.ColorTranslator]::FromHtml( `$htmlAccentColor );`n"
          "`t`t`t  function ConvertTo-DWord {`n"
          "`t`t`t    param(`n"
          "`t`t`t      [System.Drawing.Color]`n"
          "`t`t`t      `$Color`n"
          "`t`t`t    );`n"
          "`t`t`t            `n"
          "`t`t`t    [byte[]] `$bytes = @(`n"
          "`t`t`t      `$Color.R;`n"
          "`t`t`t      `$Color.G;`n"
          "`t`t`t      `$Color.B;`n"
          "`t`t`t      `$Color.A;`n"
          "`t`t`t    );`n"
          "`t`t`t    return [System.BitConverter]::ToUInt32( `$bytes, 0); `n"
          "`t`t`t  }`n"
          "`t`t`t  `$startColor = [System.Drawing.Color]::FromArgb( 0xD2, `$accentColor );`n"
          "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39) -Name $([System.Char]39)StartColorMenu$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
          "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39) -Name $([System.Char]39)AccentColorMenu$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
          "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\DWM$([System.Char]39) -Name $([System.Char]39)AccentColor$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
          "`t`t`t  `$params = @{`n"
          "`t`t`t    LiteralPath = $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39);`n"
          "`t`t`t    Name = $([System.Char]39)AccentPalette$([System.Char]39);`n"
          "`t`t`t  };`n"
          "`t`t`t  `$palette = Get-ItemPropertyValue @params;`n"
          "`t`t`t  `$index = 20;`n"
          "`t`t`t  `$palette[ `$index++ ] = `$accentColor.R;`n"
          "`t`t`t  `$palette[ `$index++ ] = `$accentColor.G;`n"
          "`t`t`t  `$palette[ `$index++ ] = `$accentColor.B;`n"
          "`t`t`t  `$palette[ `$index++ ] = `$accentColor.A;`n"
          "`t`t`t  Set-ItemProperty @params -Value `$palette -Type $([System.Char]39)Binary$([System.Char]39) -Force;`n"
          "`t`t`t};`n"
          #"`t`t"
          "`t"
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetColorTheme.ps1')
            $XmlWriter.WriteAttributeString('transformation','Text')
            $XmlWriter.WriteString(${File SetColorTheme.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      if ( # Desktop Experience | SetWallpaper |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | SetWallpaper.ps1 Here-String |
        ${File SetWallpaper.ps1 Here-String} = $(
          "`t`t`t`n"
          "`t`t`tAdd-Type -TypeDefinition $([System.Char]39)`n"
          "`t`t`t  using System.Drawing;`n"
          "`t`t`t  using System.Runtime.InteropServices;`n"
          "`t`t`t  public static class WallpaperSetter {`n"
          "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
          "`t`t`t    private static extern bool SetSysColors(`n"
          "`t`t`t      int cElements, `n"
          "`t`t`t      int[] lpaElements,`n"
          "`t`t`t      int[] lpaRgbValues`n"
          "`t`t`t    );`n"
          "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
          "`t`t`t    private static extern bool SystemParametersInfo(`n"
          "`t`t`t      uint uiAction,`n"
          "`t`t`t      uint uiParam,`n"
          "`t`t`t      string pvParam,`n"
          "`t`t`t      uint fWinIni`n"
          "`t`t`t    );`n"
          "`t`t`t    public static void SetDesktopBackground(Color color) {`n"
          "`t`t`t      SystemParametersInfo(20, 0, $([System.Char]34)$([System.Char]34), 0);`n"
          "`t`t`t      SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });`n"
          "`t`t`t    }`n"
          "`t`t`t    public static void SetDesktopImage(string file) {`n"
          "`t`t`t      SystemParametersInfo(20, 0, file, 0);`n"
          "`t`t`t    }`n"
          "`t`t`t  }`n"
          "`t`t`t$([System.Char]39) -ReferencedAssemblies $([System.Char]39)System.Drawing$([System.Char]39);`n"
          "`t`t`tfunction Set-WallpaperColor {`n"
          "`t`t`t  param(`n"
          "`t`t`t    [string]`n"
          "`t`t`t    `$HtmlColor`n"
          "`t`t`t  );`n"
          "`t`t`t  `$color = [System.Drawing.ColorTranslator]::FromHtml( `$HtmlColor );`n"
          "`t`t`t  [WallpaperSetter]::SetDesktopBackground( `$color );`n"
          "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 1 -Force;`n"
          "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKCU\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]39)$([System.Char]39) -Force;`n"
          "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKCU\Control Panel\Colors$([System.Char]39) -Name $([System.Char]39)Background$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]34)`$(`$color.R) `$(`$color.G) `$(`$color.B)$([System.Char]34) -Force;`n"
          "`t`t`t}`n"
          "`t`t`tfunction Set-WallpaperImage {`n"
          "`t`t`t  param(`n"
          "`t`t`t    [string]`n"
          "`t`t`t    `$LiteralPath`n"
          "`t`t`t  );`n"
          "`t`t`t  if( `$LiteralPath | Test-Path ) {`n"
          "`t`t`t    [WallpaperSetter]::SetDesktopImage( `$LiteralPath );`n"
          "`t`t`t    Set-ItemProperty -Path $([System.Char]39)Registry::HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 0 -Force;`n"
          "`t`t`t    Set-ItemProperty -Path $([System.Char]39)Registry::HKCU\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value `$LiteralPath -Force;`n"
          "`t`t`t  } else {`n"
          "`t`t`t    $([System.Char]34)Cannot use $([System.Char]39)`$LiteralPath$([System.Char]39) as a desktop wallpaper because that file does not exist.$([System.Char]34);`n"
          "`t`t`t  }`n"
          "`t`t`t}`n"
          "`t`t`tSet-WallpaperColor -HtmlColor $([System.Char]39)#0A0F0F$([System.Char]39);`n"
          "`t`t`t`n"
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetWallpaper.ps1')
            $XmlWriter.WriteString(${File SetWallpaper.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      if ( # Desktop Experience | HideTaskBar |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | HideTaskBar.ps1 Here-String |
        ${File HideTaskBar.ps1 Here-String} = $(
          "`t`t`t`n"
          "`t`t`t#& {`n"
          "`t`t`t#  `$p = $([System.Char]34)HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3$([System.Char]34)`n"
          "`t`t`t#  `$v = (Get-ItemProperty -Path `$p).Settings`n"
          "`t`t`t#  `$v[8] = 0x7b`n"
          "`t`t`t#  Set-ItemProperty -Path `$p -Name $([System.Char]39)Settings$([System.Char]39) -Value `$v`n"
          "`t`t`t#}`n"
          "`t`t`t# restart explorer.exe`n"
          "`t`t`t#Get-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath `$env:windir\explorer.exe`n"
          "`t`t`t`n"
        ) -join ''

          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\HideTaskBar.ps1')
            $XmlWriter.WriteString(${File HideTaskBar.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        #endregion
      }
      if ( # Desktop Experience | Define GetLockScreenImage.ps1 file | Doesn't actually set the lockscreen image |
        $false #-not (${Windows Server Image Index-XML} % 2)
      ) {
        #region | GetLockScreenImage.ps1 Here-String |
        ${File GetLockScreenImage.ps1 Here-String} = $(
          <# Original |
            foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
              if ($found = Join-Path -Path $drive.RootDirectory -ChildPath 'lockscreen.png' -Resolve -ErrorAction 'SilentlyContinue') {
                return [System.IO.File]::ReadAllBytes($found)
              }
            }
            'Cannot find any files that match pattern.' | Write-Warning
          #>
          <# New |
            foreach ($drive in [System.IO.DriveInfo]::GetDrives()) {
              $HT = @{
                Path        = $drive.RootDirectory
                ChildPath   = 'lockscreen.png'
                Resolve     = $true
                ErrorAction = 'SilentlyContinue'
              }
              $found = Join-Path @HT
              if ($found) {
                return [System.IO.File]::ReadAllBytes($found)
              }
            }
            # 'Cannot find any files that match pattern.' | Write-Warning
            return [System.IO.File]::ReadAllBytes("$env:DSC_CFG_ROOT\OfflineDSC\lockscreen.png")
          #>
          "`n"
          "`t`t`tforeach (`$drive in [System.IO.DriveInfo]::GetDrives()) {`n"
          "`t`t`t  `$HT = @{`n"
          "`t`t`t    Path        = `$drive.RootDirectory`n"
          "`t`t`t    ChildPath   = $([System.Char]39)lockscreen.png$([System.Char]39)`n"
          "`t`t`t    Resolve     = `$true`n"
          "`t`t`t    ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
          "`t`t`t  }`n"
          "`t`t`t  `$found = Join-Path @HT`n"
          "`t`t`t  if (`$found) {`n"
          "`t`t`t    return [System.IO.File]::ReadAllBytes(`$found)`n"
          "`t`t`t  }`n"
          "`t`t`t}`n"
          "`t`t`t# $([System.Char]39)Cannot find any files that match pattern.$([System.Char]39) | Write-Warning`n"
          "`t`t`treturn [System.IO.File]::ReadAllBytes($([System.Char]34)$__DirectoryForDscConfigs\OfflineDSC\lockscreen.png$([System.Char]34))`n"
          "`t`t"
        ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\GetLockScreenImage.ps1')
          $XmlWriter.WriteString(${File GetLockScreenImage.ps1 Here-String})
        $XmlWriter.WriteEndElement()
        #endregion
      }


      #region | "Page Space Control Sizer.ps1" Here-String and XML Element |
      ${File Page Space Control Sizer.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Modules\GlobalSettings\Sizer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)PageSpaceControlSizer$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Binary$([System.Char]39)`n"
        "`t`t`t    Value   = ([System.Byte[]]([System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),160),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),82),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),2),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0),[System.String]::Format($([System.Char]34)0x{0:x}$([System.Char]34),0)))`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        {
          $path = "Registry::HKEY_USERS\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Modules\GlobalSettings\Sizer"
          $name = 'PageSpaceControlSizer'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }

          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Binary'
              Value   = ([System.Byte[]]([System.String]::Format("0x{0:x}",160),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",82),[System.String]::Format("0x{0:x}",2),[System.String]::Format("0x{0:x}",0),[System.String]::Format("0x{0:x}",0)))
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1')
          $XmlWriter.WriteString(${File Page Space Control Sizer.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Underline Access Keys when Available.ps1" Here-String and XML Element |
      ${File Underline Access Keys when Available.ps1 Here-String} = $(
        "`n"
        "`t`t`tSet-ItemProperty -LiteralPath $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Control Panel\Accessibility\Keyboard Preference$([System.Char]34) -Name $([System.Char]39)On$([System.Char]39) -Value $([System.Char]39)1$([System.Char]39) -Verbose`n"
        "`t`t"
        {
          Set-ItemProperty -LiteralPath "Registry::HKEY_USERS\DefaultUser\Control Panel\Accessibility\Keyboard Preference" -Name 'On' -Value '1' -Verbose
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1')
            $XmlWriter.WriteString(${File Underline Access Keys when Available.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Misc File Explorer Settings-Part 1.ps1" Here-String and XML Element |
      ${File Misc File Explorer Settings-Part 1.ps1 Here-String} = $(

        #region |  |
        "`n"
        "`t`t`t# This PC of File Explorer and not Home or Personal |`n"
        "`t`t`tSet-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]39) -Name $([System.Char]39)LaunchTo$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value $([System.Char]39)1$([System.Char]39) -Verbose`n"
        "`t`t`t`n"
        "`t`t`t# SHOW file extensions`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)HideFileExt$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Disable Search box suggestions`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)DisableSearchBoxSuggestions$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Disable Tooltips. I love having shit pop up in front of what I$([System.Char]39)m currently reading.`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)ShowInfoTip$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3$([System.Char]34) /v $([System.Char]34)ShowInfoTip$([System.Char]34) /d 0 /t REG_DWORD /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)StuckRects3$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)ShowInfoTip$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Enable taskbar developer settings, whatever that means...`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings$([System.Char]34) /v TaskbarEndTask /t REG_DWORD /d 1 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)TaskbarDeveloperSettings$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)TaskbarEndTask$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Show hidden files?`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) /v $([System.Char]34)Hidden$([System.Char]34) /t REG_DWORD /d 1 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)Hidden$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Not sure what $([System.Char]39)TaskbarAl$([System.Char]39) is...`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) /v TaskbarAl /t REG_DWORD /d 0 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)TaskbarAl$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# Checkmark $([System.Char]39)Decrease space between items (Compact View)$([System.Char]39)`n"
        "`t`t`t# Set-ItemProperty -LiteralPath $([System.Char]34)Registry::HKU\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)UseCompactMode$([System.Char]39) -Type DWORD -Value $([System.Char]34)0x1$([System.Char]34) -Verbose -Force`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)UseCompactMode$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0x1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"

        #endregion

        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          # This PC of File Explorer and not Home or Personal |
          Set-ItemProperty -LiteralPath 'Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced' -Name 'LaunchTo' -Type 'DWord' -Value '1' -Verbose

          # SHOW file extensions
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'HideFileExt'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Disable Search box suggestions
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer"
          $name = 'DisableSearchBoxSuggestions'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Disable Tooltips. I love having shit pop up in front of what I'm currently reading.
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer"
          $name = 'ShowInfoTip'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3" /v "ShowInfoTip" /d 0 /t REG_DWORD /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer"
          $name = 'StuckRects3'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'ShowInfoTip'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Enable taskbar developer settings, whatever that means...
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced\TaskbarDeveloperSettings" /v TaskbarEndTask /t REG_DWORD /d 1 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'TaskbarDeveloperSettings'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'TaskbarEndTask'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Show hidden files?
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Hidden" /t REG_DWORD /d 1 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'Hidden'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Not sure what 'TaskbarAl' is...
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 0 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'TaskbarAl'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # Checkmark 'Decrease space between items (Compact View)'
          # Set-ItemProperty -LiteralPath "Registry::HKU\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'UseCompactMode' -Type DWORD -Value "0x1" -Verbose -Force
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'UseCompactMode'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0x1'
              Force   = $true
              Verbose = $true
            }
            Set-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1')
            $XmlWriter.WriteString(${File Misc File Explorer Settings-Part 1.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Copilot-DISABLE.ps1" Here-String and XML Element |
      ${File Copilot-DISABLE.ps1 Here-String} = $(
        "`n"
        "`t`t`t#reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Policies\Microsoft\Windows\WindowsCopilot$([System.Char]34) /v TurnOffWindowsCopilot /t REG_DWORD /d 1 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)WindowsCopilot$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)TurnOffWindowsCopilot$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        {
          #reg.exe add "HKU\DefaultUser\Software\Policies\Microsoft\Windows\WindowsCopilot" /v TurnOffWindowsCopilot /t REG_DWORD /d 1 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows"
          $name = 'WindowsCopilot'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'TurnOffWindowsCopilot'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1')
            $XmlWriter.WriteString(${File Copilot-DISABLE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "SetWallpaper-DefaultUser.ps1" Here-String |
      ${File SetWallpaper-DefaultUser.ps1 Here-String} = $(

        #region |  |
        "`n"
        "`t`t`tAdd-Type -TypeDefinition $([System.Char]39)`n"
        "`t`t`t  using System.Drawing;`n"
        "`t`t`t  using System.Runtime.InteropServices;`n"
        "`t`t`t  public static class WallpaperSetter {`n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SetSysColors(`n"
        "`t`t`t      int cElements,`n"
        "`t`t`t      int[] lpaElements,`n"
        "`t`t`t      int[] lpaRgbValues`n"
        "`t`t`t    );                                            `n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SystemParametersInfo(`n"
        "`t`t`t      uint uiAction,`n"
        "`t`t`t      uint uiParam,`n"
        "`t`t`t      string pvParam,`n"
        "`t`t`t      uint fWinIni`n"
        "`t`t`t    );`n"
        "`t`t`t    public static void SetDesktopBackground(Color color) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, $([System.Char]34)$([System.Char]34), 0);`n"
        "`t`t`t      SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });`n"
        "`t`t`t    }`n"
        "`t`t`t    public static void SetDesktopImage(string file) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, file, 0);`n"
        "`t`t`t    }`n"
        "`t`t`t  }`n"
        "`t`t`t$([System.Char]39) -ReferencedAssemblies $([System.Char]39)System.Drawing$([System.Char]39);`n"
        "`t`t`tfunction Set-DefaultUserWallpaperColor {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$HtmlColor`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  `$color = [System.Drawing.ColorTranslator]::FromHtml( `$HtmlColor );`n"
        "`t`t`t  [WallpaperSetter]::SetDesktopBackground( `$color );`n"
        "`t`t`t`n"
        "`t`t`t  # Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 1 -Force;`n"
        "`t`t`t  `$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t  `$RegItem = try {`n"
        "`t`t`t    Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t  }`n"
        "`t`t`t  `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t  `$RegItemProp = try {`n"
        "`t`t`t    Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    `$InputHT = @{`n"
        "`t`t`t      Path    = `$path`n"
        "`t`t`t      Name    = `$name`n"
        "`t`t`t      Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t      Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t      Force   = `$true`n"
        "`t`t`t      Verbose = `$true`n"
        "`t`t`t    }`n"
        "`t`t`t    New-ItemProperty @InputHT`n"
        "`t`t`t  }`n"
        "`t`t`t  `n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]39)$([System.Char]39) -Force;`n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Control Panel\Colors$([System.Char]39) -Name $([System.Char]39)Background$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]34)`$(`$color.R) `$(`$color.G) `$(`$color.B)$([System.Char]34) -Force;`n"
        "`t`t`t}`n"
        "`t`t`tfunction Set-DefaultUserWallpaperImage {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$LiteralPath`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  if( `$LiteralPath | Test-Path ) {`n"
        "`t`t`t    [WallpaperSetter]::SetDesktopImage( `$LiteralPath );`n"
        "`t`t`t`n"
        "`t`t`t    #Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 0 -Force;`n"
        "`t`t`t    `$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t    `$RegItem = try {`n"
        "`t`t`t      Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t    }`n"
        "`t`t`t    `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t    `$RegItemProp = try {`n"
        "`t`t`t      Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      `$InputHT = @{`n"
        "`t`t`t        Path    = `$path`n"
        "`t`t`t        Name    = `$name`n"
        "`t`t`t        Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t        Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t        Force   = `$true`n"
        "`t`t`t        Verbose = `$true`n"
        "`t`t`t      }`n"
        "`t`t`t      New-ItemProperty @InputHT`n"
        "`t`t`t    }`n"
        "`t`t`t  `n"
        "`t`t`t    Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_USERS\DefaultUser\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value `$LiteralPath -Force;`n"
        "`t`t`t  } else {`n"
        "`t`t`t    $([System.Char]34)Cannot use $([System.Char]39)`$LiteralPath$([System.Char]39) as a desktop wallpaper because that file does not exist.$([System.Char]34);`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t`tSet-DefaultUserWallpaperColor -HtmlColor $([System.Char]39)#0A0F0F$([System.Char]39);`n"
        "`t`t"
        #endregion

        { # SetWallpaper-DefaultUser.ps1 Plain-Text | Converted to ${File SetWallpaper-DefaultUser.ps1 Here-String} with 'ConvertTo-HereStringCompatible' | Mysteries of PInvoke |
          Add-Type -TypeDefinition '
            using System.Drawing;
            using System.Runtime.InteropServices;
            public static class WallpaperSetter {
              [DllImport("user32.dll")]
              private static extern bool SetSysColors(
                int cElements,
                int[] lpaElements,
                int[] lpaRgbValues
              );                                            
              [DllImport("user32.dll")]
              private static extern bool SystemParametersInfo(
                uint uiAction,
                uint uiParam,
                string pvParam,
                uint fWinIni
              );
              public static void SetDesktopBackground(Color color) {
                SystemParametersInfo(20, 0, "", 0);
                SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });
              }
              public static void SetDesktopImage(string file) {
                SystemParametersInfo(20, 0, file, 0);
              }
            }
          ' -ReferencedAssemblies 'System.Drawing';
          function Set-DefaultUserWallpaperColor {
            param(
              [string]
              $HtmlColor
            );

            $color = [System.Drawing.ColorTranslator]::FromHtml( $HtmlColor );
            [WallpaperSetter]::SetDesktopBackground( $color );

            # Set-ItemProperty -Path 'Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 1 -Force;
            $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer"
            $name = 'Wallpapers'
            $RegItem = try {
              Get-Item -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name $name -Force -Verbose
            }
            $path = "$path\$name"
            $name = 'BackgroundType'
            $RegItemProp = try {
              Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              $InputHT = @{
                Path    = $path
                Name    = $name
                Type    = 'Dword'
                Value   = '1'
                Force   = $true
                Verbose = $true
              }
              New-ItemProperty @InputHT
            }
            
            Set-ItemProperty -Path 'Registry::HKEY_USERS\DefaultUser\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value '' -Force;
            Set-ItemProperty -Path 'Registry::HKEY_USERS\DefaultUser\Control Panel\Colors' -Name 'Background' -Type 'String' -Value "$($color.R) $($color.G) $($color.B)" -Force;
          }
          function Set-DefaultUserWallpaperImage {
            param(
              [string]
              $LiteralPath
            );

            if( $LiteralPath | Test-Path ) {
              [WallpaperSetter]::SetDesktopImage( $LiteralPath );

              #Set-ItemProperty -Path 'Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 0 -Force;
              $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer"
              $name = 'Wallpapers'
              $RegItem = try {
                Get-Item -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                New-Item -Path $path -Name $name -Force -Verbose
              }
              $path = "$path\$name"
              $name = 'BackgroundType'
              $RegItemProp = try {
                Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                $InputHT = @{
                  Path    = $path
                  Name    = $name
                  Type    = 'Dword'
                  Value   = '0'
                  Force   = $true
                  Verbose = $true
                }
                New-ItemProperty @InputHT
              }
            
              Set-ItemProperty -Path 'Registry::HKEY_USERS\DefaultUser\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value $LiteralPath -Force;
            } else {
              "Cannot use '$LiteralPath' as a desktop wallpaper because that file does not exist.";
            }
          }
          Set-DefaultUserWallpaperColor -HtmlColor '#0A0F0F';
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1')
            $XmlWriter.WriteString(${File SetWallpaper-DefaultUser.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Taskbar Modifications-Part 2.ps1" Here-String and XML Element |
      ${File Taskbar Modifications-Part 2.ps1 Here-String} = $(
        "`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34) /v $([System.Char]34)StartLayoutFile$([System.Char]34) /t $([System.Char]34)REG_SZ$([System.Char]34) /d $([System.Char]34)C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml$([System.Char]34) /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)StartLayoutFile$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)String$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34) /v $([System.Char]34)LockedStartLayout$([System.Char]34) /t REG_DWORD /d 1 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)LockedStartLayout$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        {
          ## Show all icons in the System Tray. Do not collapse system tray icons into a sub-menu

          # reg.exe add "HKU\DefaultUser\Software\Policies\Microsoft\Windows\Explorer" /v "StartLayoutFile" /t "REG_SZ" /d "C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml" /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows\Explorer"
          $name = 'StartLayoutFile'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'C:\Windows\Setup\Scripts\TaskbarLayoutModification.xml'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'String'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }

          # reg.exe add "HKU\DefaultUser\Software\Policies\Microsoft\Windows\Explorer" /v "LockedStartLayout" /t REG_DWORD /d 1 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Policies\Microsoft\Windows\Explorer"
          $name = 'LockedStartLayout'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1')
            $XmlWriter.WriteString(${File Taskbar Modifications-Part 2.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Task View Button-HIDE.ps1" Here-String and XML Element |
      ${File Task View Button-HIDE.ps1 Here-String} = $(
        "`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) /v ShowTaskViewButton /t REG_DWORD /d 0 /f`n"
        "`t`t`t# Set-ItemProperty -LiteralPath $([System.Char]34)Registry::HKU\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)ShowTaskViewButton$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]34)0x0$([System.Char]34) -Force -Verbose`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)ShowTaskViewButton$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)0x0$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        {
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v ShowTaskViewButton /t REG_DWORD /d 0 /f
          # Set-ItemProperty -LiteralPath "Registry::HKU\DefaultUser\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'ShowTaskViewButton' -Type 'DWORD' -Value "0x0" -Force -Verbose
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
          $name = 'ShowTaskViewButton'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'Dword'
              Value   = '0x0'
              Force   = $true
              Verbose = $true
            }
            Set-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1')
            $XmlWriter.WriteString(${File Task View Button-HIDE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1" Here-String and XML Element |
      ${File Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$names = @(`n"
        "`t`t`t  $([System.Char]39)ContentDeliveryAllowed$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)FeatureManagementEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)OEMPreInstalledAppsEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)PreInstalledAppsEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)PreInstalledAppsEverEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SilentInstalledAppsEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SoftLandingEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-310093Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-338387Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-338388Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-338389Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-338393Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-353694Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-353696Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContent-353698Enabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SubscribedContentEnabled$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39)SystemPaneSuggestionsEnabled$([System.Char]39)`n"
        "`t`t`t)`n"
        "`t`t`tforeach (`$name in `$names){`n"
        "`t`t`t  #reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager$([System.Char]34) /v `$name /t REG_DWORD /d 0 /f`n"
        "`t`t`t  `$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion$([System.Char]34)`n"
        "`t`t`t  `$ParentName = $([System.Char]39)ContentDeliveryManager$([System.Char]39)`n"
        "`t`t`t  `$RegItem = try {`n"
        "`t`t`t    Get-Item -Path `$path -Name `$ParentName -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name `$ParentName -Force -Verbose`n"
        "`t`t`t  }`n"
        "`t`t`t  `$path = $([System.Char]34)`$path\`$ParentName$([System.Char]34)`n"
        "`t`t`t  `$RegItemProp = try {`n"
        "`t`t`t    Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    `$InputHT = @{`n"
        "`t`t`t      Path    = `$path`n"
        "`t`t`t      Name    = `$name`n"
        "`t`t`t      Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t      Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t      Force   = `$true`n"
        "`t`t`t      Verbose = `$true`n"
        "`t`t`t    }`n"
        "`t`t`t    New-ItemProperty @InputHT`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t"
        {
          $names = @(
            'ContentDeliveryAllowed'
            'FeatureManagementEnabled'
            'OEMPreInstalledAppsEnabled'
            'PreInstalledAppsEnabled'
            'PreInstalledAppsEverEnabled'
            'SilentInstalledAppsEnabled'
            'SoftLandingEnabled'
            'SubscribedContent-310093Enabled'
            'SubscribedContent-338387Enabled'
            'SubscribedContent-338388Enabled'
            'SubscribedContent-338389Enabled'
            'SubscribedContent-338393Enabled'
            'SubscribedContent-353694Enabled'
            'SubscribedContent-353696Enabled'
            'SubscribedContent-353698Enabled'
            'SubscribedContentEnabled'
            'SystemPaneSuggestionsEnabled'
          )
          foreach ($name in $names){
            #reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v $name /t REG_DWORD /d 0 /f
            $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion"
            $ParentName = 'ContentDeliveryManager'
            $RegItem = try {
              Get-Item -Path $path -Name $ParentName -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name $ParentName -Force -Verbose
            }
            $path = "$path\$ParentName"
            $RegItemProp = try {
              Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              $InputHT = @{
                Path    = $path
                Name    = $name
                Type    = 'Dword'
                Value   = '0'
                Force   = $true
                Verbose = $true
              }
              New-ItemProperty @InputHT
            }
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1')
            $XmlWriter.WriteString(${File Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Sticky Keys-DISABLED DefaultUser version.ps1" Here-String and XML Element |
      ${File Sticky Keys-DISABLED DefaultUser version.ps1 Here-String} = $(
        "`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Control Panel\Accessibility\StickyKeys$([System.Char]34) /v Flags /t REG_SZ /d 10 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Control Panel\Accessibility\StickyKeys$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)Flags$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Type    = $([System.Char]39)String$([System.Char]39)`n"
        "`t`t`t    Value   = $([System.Char]39)10$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        {
          # reg.exe add "HKU\DefaultUser\Control Panel\Accessibility\StickyKeys" /v Flags /t REG_SZ /d 10 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Control Panel\Accessibility\StickyKeys"
          $name = 'Flags'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Type    = 'String'
              Value   = '10'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1')
            $XmlWriter.WriteString(${File Sticky Keys-DISABLED DefaultUser version.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Taskbar System Tray Chevron Visibility-Always Show.ps1" Here-String and XML Element |
      ${File Taskbar System Tray Chevron Visibility-Always Show.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify$([System.Char]34) /v $([System.Char]34)SystemTrayChevronVisibility$([System.Char]34) /d 1 /t REG_DWORD /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)SystemTrayChevronVisibility$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          # Get-Item -Path "HKCU:\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify"
          # Set-ItemProperty -Path "Registry::HKU\DefaultUser\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify" -Name 'SystemTrayChevronVisibility' -Value '1'
          # reg.exe add "HKU\DefaultUser\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify" /v "SystemTrayChevronVisibility" /d 1 /t REG_DWORD /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Classes\Local Settings\Software\Microsoft\Windows\CurrentVersion\TrayNotify"
          $name = 'SystemTrayChevronVisibility'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Value   = '1'
              Force   = $true
              Verbose = $true
            }
            Set-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1')
            $XmlWriter.WriteString(${File Taskbar System Tray Chevron Visibility-Always Show.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Accent Color on Start, Taskbar, Action Center-NONE.ps1" Here-String and XML Element |
      ${File Accent Color on Start, Taskbar, Action Center-NONE.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\DWM$([System.Char]34) /v ColorPrevalence /t REG_DWORD /d 0 /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)DWM$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)ColorPrevalence$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t    Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          # reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\DWM" /v ColorPrevalence /t REG_DWORD /d 0 /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows"
          $name = 'DWM'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'ColorPrevalence'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              Value   = '0'
              Type    = 'Dword'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1')
            $XmlWriter.WriteString(${File Accent Color on Start, Taskbar, Action Center-NONE.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Set the UserOnce.ps1 File to Execute at Next Logon.ps1" Here-String and XML Element |
      ${File Set the UserOnce.ps1 File to Execute at Next Logon.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t#   reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\RunOnce$([System.Char]34) /v $([System.Char]34)UnattendedSetup$([System.Char]34) /t REG_SZ /d $([System.Char]34)powershell.exe -WindowStyle \$([System.Char]34)$([System.Char]34)Normal\$([System.Char]34)$([System.Char]34) -ExecutionPolicy \$([System.Char]34)$([System.Char]34)Unrestricted\$([System.Char]34)$([System.Char]34) -File \$([System.Char]34)$([System.Char]34)C:\Windows\Setup\Scripts\UserOnce.ps1\$([System.Char]34)$([System.Char]34)$([System.Char]34) /f`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)RunOnce$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)UnattendedSetup$([System.Char]39)`n"
        "`t`t`t`$RegItemProp = try {`n"
        "`t`t`t  Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  `$InputHT = @{`n"
        "`t`t`t    Path    = `$path`n"
        "`t`t`t    Name    = `$name`n"
        "`t`t`t    #Value   = $([System.Char]34)powershell.exe -WindowStyle `$([System.Char]39)Maximized`$([System.Char]39) -ExecutionPolicy `$([System.Char]39)RemoteSigned`$([System.Char]39) -File `$([System.Char]39)C:\Windows\Setup\Scripts\UserOnce.ps1`$([System.Char]39)$([System.Char]34)`n"
        "`t`t`t    Value   = $([System.Char]34)powershell.exe -WindowStyle `$([System.Char]34)Maximized`$([System.Char]34) -ExecutionPolicy `$([System.Char]34)RemoteSigned`$([System.Char]34) -File `$([System.Char]34)C:\Windows\Setup\Scripts\UserOnce.ps1`$([System.Char]34)$([System.Char]34)`n"
        "`t`t`t    Type    = $([System.Char]39)String$([System.Char]39)`n"
        "`t`t`t    Force   = `$true`n"
        "`t`t`t    Verbose = `$true`n"
        "`t`t`t  }`n"
        "`t`t`t  New-ItemProperty @InputHT`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          #   reg.exe add "HKU\DefaultUser\Software\Microsoft\Windows\CurrentVersion\RunOnce" /v "UnattendedSetup" /t REG_SZ /d "powershell.exe -WindowStyle \""Normal\"" -ExecutionPolicy \""Unrestricted\"" -File \""C:\Windows\Setup\Scripts\UserOnce.ps1\""" /f
          $path = "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion"
          $name = 'RunOnce'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'UnattendedSetup'
          $RegItemProp = try {
            Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            $InputHT = @{
              Path    = $path
              Name    = $name
              #Value   = "powershell.exe -WindowStyle $([System.Char]39)Maximized$([System.Char]39) -ExecutionPolicy $([System.Char]39)RemoteSigned$([System.Char]39) -File $([System.Char]39)C:\Windows\Setup\Scripts\UserOnce.ps1$([System.Char]39)"
              Value   = "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -ExecutionPolicy $([System.Char]34)RemoteSigned$([System.Char]34) -File $([System.Char]34)C:\Windows\Setup\Scripts\UserOnce.ps1$([System.Char]34)"
              Type    = 'String'
              Force   = $true
              Verbose = $true
            }
            New-ItemProperty @InputHT
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1')
          $XmlWriter.WriteString(${File Set the UserOnce.ps1 File to Execute at Next Logon.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1" Here-String and XML Element |
      ${File Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t# by Tracy Le`n"
        "`t`t`t# Reference: start msedge.exe $([System.Char]39)https://learn.microsoft.com/en-us/answers/questions/5577484/powershell-script-to-set-the-scale-of-all-the-conn$([System.Char]39)`n"
        "`t`t`t##`n"
        "`t`t`t# This script sets the display DPI scaling to 100% (96 DPI) for all users.`n"
        "`t`t`t# It must be run with elevated privileges (as Administrator or SYSTEM).`n"
        "`t`t`tfunction Set-DefaultUserDpiScaling {`n"
        "`t`t`t  param (`n"
        "`t`t`t    [string]`$RegistryPath,`n"
        "`t`t`t    [int]`$DpiValue = 96 # 96 DPI corresponds to 100% scaling`n"
        "`t`t`t  )`n"
        "`t`t`t  try {`n"
        "`t`t`t    `$desktopPath = Join-Path -Path `$RegistryPath -ChildPath $([System.Char]34)Control Panel\Desktop$([System.Char]34)`n"
        "`t`t`t    `$metricsPath = Join-Path -Path `$desktopPath -ChildPath $([System.Char]34)WindowMetrics$([System.Char]34)`n"
        "`t`t`t    # Ensure the registry paths exist before trying to set properties`n"
        "`t`t`t    if (Test-Path -Path `$desktopPath) {`n"
        "`t`t`t      # Set legacy scaling values for compatibility`n"
        "`t`t`t      Set-ItemProperty -Path `$desktopPath -Name $([System.Char]34)Win8DpiScaling$([System.Char]34) -Value 1 -Type DWord -Force -ErrorAction Stop`n"
        "`t`t`t      Set-ItemProperty -Path `$desktopPath -Name $([System.Char]34)LogPixels$([System.Char]34) -Value `$DpiValue -Type DWord -Force -ErrorAction Stop`n"
        "`t`t`t    }`n"
        "`t`t`t    if (Test-Path -Path `$metricsPath) {`n"
        "`t`t`t      # Set modern scaling value`n"
        "`t`t`t      Set-ItemProperty -Path `$metricsPath -Name $([System.Char]34)AppliedDPI$([System.Char]34) -Value `$DpiValue -Type DWord -Force -ErrorAction Stop`n"
        "`t`t`t    }`n"
        "`t`t`t    Write-Host $([System.Char]34)Successfully applied DPI settings to path: `$RegistryPath$([System.Char]34)`n"
        "`t`t`t  }`n"
        "`t`t`t  catch {`n"
        "`t`t`t    Write-Warning $([System.Char]34)Could not apply DPI settings to $([System.Char]39)`$RegistryPath$([System.Char]39). Error: `$(`$_.Exception.Message)$([System.Char]34)`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--# # --- Step 1: Apply to all currently logged-in users ---`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--# Write-Host $([System.Char]34)Applying settings for currently loaded user profiles...$([System.Char]34)`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--# `$loadedSids = Get-ChildItem $([System.Char]34)Registry::HKEY_USERS$([System.Char]34) | Where-Object { `$_.Name -like $([System.Char]34)*S-1-5-21-*$([System.Char]34) } | ForEach-Object { `$_.PSChildName }`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--# foreach (`$sid in `$loadedSids) {`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--#   `$userHivePath = $([System.Char]34)Registry::HKEY_USERS\`$sid$([System.Char]34)`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--#   Set-DefaultUserDpiScaling -RegistryPath `$userHivePath`n"
        "`t`t`t#--No Need To Perform Before 1st Logon--# }`n"
        "`t`t`t# --- Step 2: Apply to the Default User Profile for all future users ---`n"
        "`t`t`tWrite-Host $([System.Char]34)Applying settings to the Default User Profile...$([System.Char]34)`n"
        "`t`t`ttry {`n"
        "`t`t`t  #--Already performed prior to script execution--# # Load the default user hive from its file location`n"
        "`t`t`t  #--Already performed prior to script execution--# reg load $([System.Char]34)HKU\DefaultUser$([System.Char]34) $([System.Char]34)C:\Users\Default\NTUSER.DAT$([System.Char]34) | Out-Null`n"
        "`t`t`t  Set-DefaultUserDpiScaling -RegistryPath $([System.Char]34)Registry::HKEY_USERS\DefaultUser$([System.Char]34)`n"
        "`t`t`t}`n"
        "`t`t`tcatch {`n"
        "`t`t`t  Write-Warning $([System.Char]34)Failed to load or modify the Default User registry hive. Error: `$(`$_.Exception.Message)$([System.Char]34)`n"
        "`t`t`t}`n"
        "`t`t`tfinally {`n"
        "`t`t`t  #--Will Be Performed Shortly--# # CRITICAL: Always unload the hive, regardless of success or failure`n"
        "`t`t`t  #--Will Be Performed Shortly--# reg unload $([System.Char]34)HKU\DefaultUser$([System.Char]34) | Out-Null`n"
        "`t`t`t}`n"
        "`t`t`tWrite-Host $([System.Char]34)Script execution complete. A reboot or user logoff/logon is required for the changes to take effect.$([System.Char]34)`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          # by Tracy Le
          # Reference: start msedge.exe 'https://learn.microsoft.com/en-us/answers/questions/5577484/powershell-script-to-set-the-scale-of-all-the-conn'
          ##
          # This script sets the display DPI scaling to 100% (96 DPI) for all users.
          # It must be run with elevated privileges (as Administrator or SYSTEM).
          function Set-DefaultUserDpiScaling {
            param (
              [string]$RegistryPath,
              [int]$DpiValue = 96 # 96 DPI corresponds to 100% scaling
            )
            try {
              $desktopPath = Join-Path -Path $RegistryPath -ChildPath "Control Panel\Desktop"
              $metricsPath = Join-Path -Path $desktopPath -ChildPath "WindowMetrics"
              # Ensure the registry paths exist before trying to set properties
              if (Test-Path -Path $desktopPath) {
                # Set legacy scaling values for compatibility
                Set-ItemProperty -Path $desktopPath -Name "Win8DpiScaling" -Value 1 -Type DWord -Force -ErrorAction Stop
                Set-ItemProperty -Path $desktopPath -Name "LogPixels" -Value $DpiValue -Type DWord -Force -ErrorAction Stop
              }
              if (Test-Path -Path $metricsPath) {
                # Set modern scaling value
                Set-ItemProperty -Path $metricsPath -Name "AppliedDPI" -Value $DpiValue -Type DWord -Force -ErrorAction Stop
              }
              Write-Host "Successfully applied DPI settings to path: $RegistryPath"
            }
            catch {
              Write-Warning "Could not apply DPI settings to '$RegistryPath'. Error: $($_.Exception.Message)"
            }
          }
          #--No Need To Perform Before 1st Logon--# # --- Step 1: Apply to all currently logged-in users ---
          #--No Need To Perform Before 1st Logon--# Write-Host "Applying settings for currently loaded user profiles..."
          #--No Need To Perform Before 1st Logon--# $loadedSids = Get-ChildItem "Registry::HKEY_USERS" | Where-Object { $_.Name -like "*S-1-5-21-*" } | ForEach-Object { $_.PSChildName }
          #--No Need To Perform Before 1st Logon--# foreach ($sid in $loadedSids) {
          #--No Need To Perform Before 1st Logon--#   $userHivePath = "Registry::HKEY_USERS\$sid"
          #--No Need To Perform Before 1st Logon--#   Set-DefaultUserDpiScaling -RegistryPath $userHivePath
          #--No Need To Perform Before 1st Logon--# }
          # --- Step 2: Apply to the Default User Profile for all future users ---
          Write-Host "Applying settings to the Default User Profile..."
          try {
            #--Already performed prior to script execution--# # Load the default user hive from its file location
            #--Already performed prior to script execution--# reg load "HKU\DefaultUser" "C:\Users\Default\NTUSER.DAT" | Out-Null
            Set-DefaultUserDpiScaling -RegistryPath "Registry::HKEY_USERS\DefaultUser"
          }
          catch {
            Write-Warning "Failed to load or modify the Default User registry hive. Error: $($_.Exception.Message)"
          }
          finally {
            #--Will Be Performed Shortly--# # CRITICAL: Always unload the hive, regardless of success or failure
            #--Will Be Performed Shortly--# reg unload "HKU\DefaultUser" | Out-Null
          }
          Write-Host "Script execution complete. A reboot or user logoff/logon is required for the changes to take effect."
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1')
            $XmlWriter.WriteString(${File Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Multitasking Reduction-DefaultUser.ps1" Here-String and XML Element |
      ${File Multitasking Reduction-DefaultUser.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)When I snap a window, suggest what I can snap next to it$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)SnapAssist$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)SnapAssist$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show snap layouts when I hover over a window$([System.Char]39)s maximize button$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapAssistFlyout$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapAssistFlyout$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show snap layouts when I drag a window to the top of my screen$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapBar$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapBar$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show my snapped windows when I hover over taskbar apps, in Task View, and when I press Alt+Tab$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableTaskGroups$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableTaskGroups$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)When I drag a window, let me snap it without dragging all the way to the screen edge$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)DITest$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)DITest$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Adjust dropdown box at ms-settings:multitasking, $([System.Char]34)Show tabs from apps when snapping or pressing Alt+Tab$([System.Char]34) to $([System.Char]34)Don$([System.Char]39)t show tabs$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)3$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Adjust dropdown box at ms-settings:multitasking, $([System.Char]34)Show tabs from apps when snapping or pressing Alt+Tab$([System.Char]34) to $([System.Char]34)Don$([System.Char]39)t show tabs$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)3$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion

        { # Multitasking Reduction-DefaultUser.ps1 Plain-Text | Converted to ${File Multitasking Reduction-DefaultUser.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "When I snap a window, suggest what I can snap next to it" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'SnapAssist' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'SnapAssist' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show snap layouts when I hover over a window's maximize button" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapAssistFlyout' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapAssistFlyout' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show snap layouts when I drag a window to the top of my screen" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapBar' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapBar' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show my snapped windows when I hover over taskbar apps, in Task View, and when I press Alt+Tab" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableTaskGroups' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableTaskGroups' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "When I drag a window, let me snap it without dragging all the way to the screen edge" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'DITest' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'DITest' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Adjust dropdown box at ms-settings:multitasking, "Show tabs from apps when snapping or pressing Alt+Tab" to "Don't show tabs" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -Type 'DWORD' -Value '3'
          }
          $RegItem = try { # Adjust dropdown box at ms-settings:multitasking, "Show tabs from apps when snapping or pressing Alt+Tab" to "Don't show tabs" |
            Get-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_USERS\DefaultUser\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -Type 'DWORD' -Value '3'
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1')
            $XmlWriter.WriteString(${File Multitasking Reduction-DefaultUser.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }

      #endregion

      ${File DefaultUser.ps1 Here-String} = $(
        #region |  |
        #        "`n"
        #        "`t`t`t`$DefaultUserScriptBlocks = `$(`n"
        #        if ( # Desktop Experience |
        #          -not (${Windows Server Image Index-XML} % 2)
        #        ) {
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1$([System.Char]39)}  #{Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1$([System.Char]39) -Raw | Invoke-Expression -Verbose}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1$([System.Char]39)}`n"
        #        }
        #        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1$([System.Char]39)}`n"
        #        if ( # Desktop Experience |
        #          -not (${Windows Server Image Index-XML} % 2)
        #        ) {
        #          "`t`t`t  # ??? # {reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Internet Explorer\LowRegistry\Audio\PolicyConfig\PropertyStore$([System.Char]34) /f}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1$([System.Char]39)}               #{Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1$([System.Char]39) -Raw | Invoke-Expression -Verbose}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1$([System.Char]39)}   #{Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1$([System.Char]39) -Raw | Invoke-Expression -Verbose}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1$([System.Char]39)}`n"
        #          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1$([System.Char]39)}`n"
        #        }
        #        "`t`t`t)`n"




        "`n"
        "`t`t`t`$DefaultUserScriptBlocks = `$(`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t`n"
        "`t`t`t  # ??? # {reg.exe add $([System.Char]34)HKU\DefaultUser\Software\Microsoft\Internet Explorer\LowRegistry\Audio\PolicyConfig\PropertyStore$([System.Char]34) /f}`n"
        "`t`t`t)`n`t`t"



















        "`n"
        "`t`t`t& { # Default User ScriptBlocks Logging |`n"
        "`t`t`t  [System.Single] `$Complete = 0`n"
        "`t`t`t  [System.Single] `$Increment = 100 / `$DefaultUserScriptBlocks.Count`n"
        "`t`t`t  foreach (`$script in `$DefaultUserScriptBlocks) {`n"
        "`t`t`t    Write-Progress -Activity $([System.Char]39)Running scriptblocks in DefaultUser.ps1. Do not close this window.$([System.Char]39) -PercentComplete `$Complete`n"
        "`t`t`t    $([System.Char]34)*** Will now execute command `$([System.Char]171){0}`$([System.Char]187)$([System.Char]34) -f `$(`n"
        "`t`t`t      `$script.ToString().Trim() -replace $([System.Char]39)\s+$([System.Char]39), $([System.Char]39) $([System.Char]39) -replace $([System.Char]39)^(.{99})(.+)`$$([System.Char]39), $([System.Char]34)`$([System.Char]36)1`$([System.Char]2026)$([System.Char]34)`n"
        "`t`t`t    )`n"
        "`t`t`t    `$start = [System.DateTime]::Now`n"
        "`t`t`t    & `$script`n"
        "`t`t`t    $([System.Char]39)*** Finished executing command after {0:0} ms.$([System.Char]39) -f [System.DateTime]::Now.Subtract(`$start).TotalMilliseconds`n"
        "`t`t`t    `$Complete += `$Increment`n"
        "`t`t`t  }`n"
        "`t`t`t} *>&1 | Out-String -Width 1KB -Stream >> $([System.Char]34)C:\Windows\Setup\Scripts\DefaultUser.log$([System.Char]34)`n"
        "`t`t"
        #endregion

        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          $DefaultUserScriptBlocks = $(
            #{& 'C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Copilot-DISABLE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Taskbar Modifications-Part 2.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Taskbar System Tray Icons-Always Show.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Task View Button-HIDE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Content Delivery Manager-Leave Preinstalled Apps DISABLED.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Sticky Keys-DISABLED DefaultUser version.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Taskbar System Tray Chevron Visibility-Always Show.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Accent Color on Start, Taskbar, Action Center-NONE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Set the UserOnce.ps1 File to Execute at Next Logon.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Page Space Control Sizer.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Underline Access Keys when Available.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Misc File Explorer Settings-Part 1.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Display-Scale to 100 Percent (96 DPI)-DefaultUser.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\SetWallpaper-DefaultUser.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Multitasking Reduction-DefaultUser.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}

            # ??? # {reg.exe add "HKU\DefaultUser\Software\Microsoft\Internet Explorer\LowRegistry\Audio\PolicyConfig\PropertyStore" /f}
          )

          & { # Default User ScriptBlocks Logging |
            [System.Single] $Complete = 0
            [System.Single] $Increment = 100 / $DefaultUserScriptBlocks.Count
            foreach ($script in $DefaultUserScriptBlocks) {
              Write-Progress -Activity 'Running scriptblocks in DefaultUser.ps1. Do not close this window.' -PercentComplete $Complete
              "*** Will now execute command $([System.Char]171){0}$([System.Char]187)" -f $(
                $script.ToString().Trim() -replace '\s+', ' ' -replace '^(.{99})(.+)$', "$([System.Char]36)1$([System.Char]2026)"
              )
              $start = [System.DateTime]::Now
              & $script
              '*** Finished executing command after {0:0} ms.' -f [System.DateTime]::Now.Subtract($start).TotalMilliseconds
              $Complete += $Increment
            }
          } *>&1 | Out-String -Width 1KB -Stream >> "C:\Windows\Setup\Scripts\DefaultUser.log"
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\DefaultUser.ps1')
          $XmlWriter.WriteString(${File DefaultUser.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion










      #region | UserOnce.ps1 Here-String | C-Scripts | C-Scripts run whenever a user, any user, logs on for the first time |
      #region | "RunMRU Run Box Cache.ps1" Here-String and XML Element |
      ${File RunMRU Run Box Cache.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `$RunMRU = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU$([System.Char]34)`n"
        "`t`t`t  `$AllNumLett = `$(`n"
        "`t`t`t    0..25 | ForEach-Object -Process {`n"
        "`t`t`t      [System.Char]([System.Int32][System.Char]$([System.Char]39)z$([System.Char]39) - `$_)`n"
        "`t`t`t    }`n"
        "`t`t`t  ) -join $([System.Char]39)$([System.Char]39)`n"
        "`t`t`t  `$path = `$RunMRU`n"
        "`t`t`t  try {`n"
        "`t`t`t    Get-Item -Path `$path -Name $([System.Char]39)MRUList$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name $([System.Char]39)MRUList$([System.Char]39) -Force`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty -Name $([System.Char]39)MRUList$([System.Char]39) -Path `$path -Value $([System.Char]34)`$AllNumLett$([System.Char]34)`n"
        "`t`t`t  `$RunMRU_HT = [System.Collections.Hashtable]@{`n"
        "`t`t`t    a = $([System.Char]39)ms-settings:windowsupdate$([System.Char]39)`n"
        "`t`t`t    b = $([System.Char]39)ms-settings:display$([System.Char]39)`n"
        "`t`t`t    c = $([System.Char]39)ms-settings:easeofaccess-mousepointer$([System.Char]39)`n"
        "`t`t`t    d = $([System.Char]39)%PMs%$([System.Char]39)`n"
        "`t`t`t    e = $([System.Char]39)ms-settings:personalization-colors$([System.Char]39)`n"
        "`t`t`t    f = $([System.Char]39)cmd.exe /c powershell.exe; Start-Process pwsh -Verb RunAs$([System.Char]39)`n"
        "`t`t`t    g = $([System.Char]39)$([System.Char]34)%ProgramFiles%\Microsoft OneDrive\OneDrive.exe$([System.Char]34) /reset$([System.Char]39)`n"
        "`t`t`t    k = $([System.Char]39)ms-settings:taskbar$([System.Char]39)`n"
        "`t`t`t    l = $([System.Char]39)shutdown -p$([System.Char]39)`n"
        "`t`t`t    m = $([System.Char]39)control.exe /Name Microsoft.CredentialManager$([System.Char]39)`n"
        "`t`t`t    n = $([System.Char]39)ms-settings:about$([System.Char]39)`n"
        "`t`t`t    o = $([System.Char]39)appwiz.cpl$([System.Char]39)`n"
        "`t`t`t    p = $([System.Char]39)ms-settings:multitasking$([System.Char]39)`n"
        "`t`t`t    q = $([System.Char]39)windowsdefender://coreisolation/$([System.Char]39)`n"
        "`t`t`t    r = $([System.Char]39)windowsdefender://securityprocessor/$([System.Char]39)`n"
        "`t`t`t    s = $([System.Char]39)ms-settings:accounts$([System.Char]39)`n"
        "`t`t`t    t = $([System.Char]39)ms-settings:defaultapps$([System.Char]39)`n"
        "`t`t`t    #u = `n"
        "`t`t`t    #v = `n"
        "`t`t`t    w = $([System.Char]39)taskschd.msc$([System.Char]39)`n"
        "`t`t`t    x = $([System.Char]39)eventvwr.msc$([System.Char]39)`n"
        "`t`t`t    y = $([System.Char]39)chrome /incognito https://mysignins.microsoft.com/security-info$([System.Char]39)`n"
        "`t`t`t    # Launches an elevated instance of powershell.exe without also loading profile.ps1 `n"
        "`t`t`t    z = $([System.Char]34)cmd.exe /c `$([System.Char]34)powershell.exe -NoProfile -Command ^`$([System.Char]34)Start-Process powershell.exe -Verb Runas -ArgumentList @(^$([System.Char]39)-NoProfile^$([System.Char]39))^`$([System.Char]34)`$([System.Char]34)$([System.Char]34)`n"
        "`t`t`t  }`n"
        "`t`t`t  foreach (`$Ea in `$RunMRU_HT.GetEnumerator() | Write-Output) {Set-ItemProperty -Name `$Ea.Name -Value `$Ea.Value -Path `$path}`n"
        "`t`t`t  foreach (`$Ea in `$RunMRU_HT.GetEnumerator() | Write-Output) {Get-ItemProperty -Name `$Ea.Name -Path `$path}`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            $RunMRU = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU"
            $AllNumLett = $(
              0..25 | ForEach-Object -Process {
                [System.Char]([System.Int32][System.Char]'z' - $_)
              }
            ) -join ''
            $path = $RunMRU
            try {
              Get-Item -Path $path -Name 'MRUList' -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name 'MRUList' -Force
            }
            Set-ItemProperty -Name 'MRUList' -Path $path -Value "$AllNumLett"
            $RunMRU_HT = [System.Collections.Hashtable]@{
              a = 'ms-settings:windowsupdate'
              b = 'ms-settings:display'
              c = 'ms-settings:easeofaccess-mousepointer'
              d = '%PMs%'
              e = 'ms-settings:personalization-colors'
              f = 'cmd.exe /c powershell.exe; Start-Process pwsh -Verb RunAs'
              g = '"%ProgramFiles%\Microsoft OneDrive\OneDrive.exe" /reset'
              k = 'ms-settings:taskbar'
              l = 'shutdown -p'
              m = 'control.exe /Name Microsoft.CredentialManager'
              n = 'ms-settings:about'
              o = 'appwiz.cpl'
              p = 'ms-settings:multitasking'
              q = 'windowsdefender://coreisolation/'
              r = 'windowsdefender://securityprocessor/'
              s = 'ms-settings:accounts'
              t = 'ms-settings:defaultapps'
              #u = 
              #v = 
              w = 'taskschd.msc'
              x = 'eventvwr.msc'
              y = 'chrome /incognito https://mysignins.microsoft.com/security-info'
              # Launches an elevated instance of powershell.exe without also loading profile.ps1 
              z = "cmd.exe /c $([System.Char]34)powershell.exe -NoProfile -Command ^$([System.Char]34)Start-Process powershell.exe -Verb Runas -ArgumentList @(^'-NoProfile^')^$([System.Char]34)$([System.Char]34)"
            }
            foreach ($Ea in $RunMRU_HT.GetEnumerator() | Write-Output) {Set-ItemProperty -Name $Ea.Name -Value $Ea.Value -Path $path}
            foreach ($Ea in $RunMRU_HT.GetEnumerator() | Write-Output) {Get-ItemProperty -Name $Ea.Name -Path $path}
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\RunMRU Run Box Cache.ps1')
            $XmlWriter.WriteString(${File RunMRU Run Box Cache.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Chat-Hide.ps1" Here-String and XML Element |
      # Hide Chat - THIS IS BOMBING OUT. Remove from Specialized |
      # Set-ItemProperty -Path "HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'TaskbarMn' -Value '0'
      ${File Chat-Hide.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  . $([System.Char]34)`$PSHome\Computer Info Lite.ps1$([System.Char]34)`n"
        "`t`t`t  . $([System.Char]34)`$PSHome\Define explorer.exe Owner variable.ps1$([System.Char]34)`n"
        "`t`t`t  `$path = $([System.Char]34)HKU:\`$((Get-LocalUser `${explorer.exe Owner} -ErrorAction $([System.Char]39)Stop$([System.Char]39)).sid.value)\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34)`n"
        "`t`t`t  try {`n"
        "`t`t`t    Get-Item -Path `$path -Name $([System.Char]39)TaskbarMn$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name $([System.Char]39)TaskbarMn$([System.Char]39) -Force`n"
        "`t`t`t  }`n"
        "`t`t`t  Set-ItemProperty -Path `$path -Name $([System.Char]39)TaskbarMn$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n`t`t"
        #endregion

        #endregion
        { # ConvertTo-PrecursorTextForUnattendDotXmlExtension -ExternalSpacesQuantity 8 -InternalTabsQuantity 3
          & {
            . "$PSHome\Computer Info Lite.ps1"
            . "$PSHome\Define explorer.exe Owner variable.ps1"
            $path = "HKU:\$((Get-LocalUser ${explorer.exe Owner} -ErrorAction 'Stop').sid.value)\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced"
            try {
              Get-Item -Path $path -Name 'TaskbarMn' -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name 'TaskbarMn' -Force
            }
            Set-ItemProperty -Path $path -Name 'TaskbarMn' -Value '0'
          }
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Chat-Hide.ps1')
            $XmlWriter.WriteString(${File Chat-Hide.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "UWP Copilot Application-REMOVE.ps1" Here-String and XML Element |
      ${File UWP Copilot Application-REMOVE.ps1 Here-String} = $(
        "`n"
        "`t`t`tGet-AppxPackage -Name $([System.Char]39)Microsoft.Windows.Ai.Copilot.Provider$([System.Char]39) -Verbose | Remove-AppxPackage -Verbose`n"
        "`t`t"
        {
          Get-AppxPackage -Name 'Microsoft.Windows.Ai.Copilot.Provider' -Verbose | Remove-AppxPackage -Verbose
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UWP Copilot Application-REMOVE.ps1')
          $XmlWriter.WriteString(${File UWP Copilot Application-REMOVE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Unlock Taskbar Layout.ps1" Here-String and XML Element |
      ${File Unlock Taskbar Layout.ps1 Here-String} = $(
        "`n"
        "`t`t`t[System.Diagnostics.EventLog]::WriteEntry( $([System.Char]39)UnattendGenerator$([System.Char]39), $([System.Char]34)User $([System.Char]39)`$env:USERNAME$([System.Char]39) has requested to unlock the Start menu layout.$([System.Char]34), [System.Diagnostics.EventLogEntryType]::Information, 1 )`n"
        "`t`t"
        {
          [System.Diagnostics.EventLog]::WriteEntry( 'UnattendGenerator', "User '$env:USERNAME' has requested to unlock the Start menu layout.", [System.Diagnostics.EventLogEntryType]::Information, 1 )
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Unlock Taskbar Layout.ps1')
          $XmlWriter.WriteString(${File Unlock Taskbar Layout.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1" Here-String and XML Element |
      ${File NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1 Here-String} = $(
        { # NTFS Reparse Points explained: 'https://en.wikipedia.org/wiki/NTFS_reparse_point' | Just don't mess with this |
          @(
            Get-ChildItem -LiteralPath $env:USERPROFILE -Force -Recurse -Depth 2
          ) | Where-Object -FilterScript {
            $_.Attributes.HasFlag( [System.IO.FileAttributes]::ReparsePoint )
          } | Remove-Item -Force -Recurse -Verbose
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1')
          $XmlWriter.WriteString(${File NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Shortcuts-msedge-DELETE.ps1" Here-String and XML Element |
      ${File Shortcuts-msedge-DELETE.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$paths = @(`n"
        "`t`t`t  $([System.Char]34)`$env:SystemDrive\Users\`${explorer.exe Owner}\Desktop\Microsoft Edge.lnk$([System.Char]34)`n"
        "`t`t`t  $([System.Char]34)`$env:SystemDrive\Users\`${explorer.exe Owner}\OneDrive\Desktop\Microsoft Edge.lnk$([System.Char]34)`n"
        "`t`t`t)`n"
        "`t`t`tforeach (`$path in `$paths) {`n"
        "`t`t`t  `$IsPresent = Test-Path -Path `$path`n"
        "`t`t`t  if (`$IsPresent) {`n"
        "`t`t`t    Remove-Item -Path `$path -Verbose`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t"
        {
          $paths = @(
            "$env:SystemDrive\Users\${explorer.exe Owner}\Desktop\Microsoft Edge.lnk"
            "$env:SystemDrive\Users\${explorer.exe Owner}\OneDrive\Desktop\Microsoft Edge.lnk"
          )
          foreach ($path in $paths) {
            $IsPresent = Test-Path -Path $path
            if ($IsPresent) {
              Remove-Item -Path $path -Verbose
            }
          }
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Shortcuts-msedge-DELETE.ps1')
          $XmlWriter.WriteString(${File Shortcuts-msedge-DELETE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Classic Context-Sensitive Menu.ps1" Here-String and XML Element |
      ${File Classic Context-Sensitive Menu.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$InputHT = @{`n"
        "`t`t`t  Path        = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32$([System.Char]39)`n"
        "`t`t`t  ErrorAction = $([System.Char]39)SilentlyContinue$([System.Char]39)`n"
        "`t`t`t  Verbose     = `$true`n"
        "`t`t`t  Force       = `$true`n"
        "`t`t`t}`n"
        "`t`t`tNew-Item @InputHT`n"
        "`t`t`tSet-ItemProperty @InputHT -Name $([System.Char]39)(Default)$([System.Char]39) -Value $([System.Char]39)$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39)`n"
        "`t`t`t# reg.exe add $([System.Char]34)HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32$([System.Char]34) /ve /f;`n"
        "`t`t"
        {
          $InputHT = @{
            Path        = 'Registry::HKEY_CURRENT_USER\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32'
            ErrorAction = 'SilentlyContinue'
            Verbose     = $true
            Force       = $true
          }
          New-Item @InputHT
          Set-ItemProperty @InputHT -Name '(Default)' -Value '' -Type 'String'
          # reg.exe add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /f;
        } | Out-Null
      ) -join ''

        if ( # VM instance of Windows Server running Desktop Experience |
          (
            ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
              $_.Life          -eq $true            -and `
              $_.SuperEmpire   -eq 'Microsoft'      -and `
              $_.Empire        -eq 'VM'             -and `
              $_.SubEmpire     -eq 'Windows Server'
            }).NodeMgmtCname
          ) -and (
            -not (${Windows Server Image Index-XML} % 2)
          )
        ) {
          $XmlWriter.WriteStartElement('File')
            $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Classic Context-Sensitive Menu.ps1')
            $XmlWriter.WriteString(${File Classic Context-Sensitive Menu.ps1 Here-String})
          $XmlWriter.WriteEndElement()
        }
      #endregion
      #region | "Taskbar-Search Box-REMOVE.ps1" Here-String and XML Element |
      ${File Taskbar-Search Box-REMOVE.ps1 Here-String} = $(
        "`n"
        "`t`t`tSet-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search$([System.Char]39) -Name $([System.Char]39)SearchboxTaskbarMode$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39) -Verbose`n"
        "`t`t"
        {
          Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Search' -Name 'SearchboxTaskbarMode' -Type 'DWord' -Value '0' -Verbose
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Taskbar-Search Box-REMOVE.ps1')
          $XmlWriter.WriteString(${File Taskbar-Search Box-REMOVE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Start Menu Icons-HIDE.ps1" Here-String and XML Element |
      ${File Start Menu Icons-HIDE.ps1 Here-String} = $(
        "`n"
        "`t`t`t`$path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\ClassicStartMenu$([System.Char]39)`n"
        "`t`t`tNew-Item -Path `$path -Force`n"
        "`t`t`t`$guids = @(`n"
        "`t`t`t  $([System.Char]39){5399e694-6ce5-4d6c-8fce-1d8870fdcba0}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){b4bfcc3a-db2c-424c-b029-7fe99a87c641}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){a8cdff1c-4878-43be-b5fd-f8091c1c60d0}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){374de290-123f-4565-9164-39c4925e467b}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){e88865ea-0e1c-4e20-9aa6-edcd0212c87c}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){f874310e-b6b7-47dc-bc84-b9e6b38f5903}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){1cf1260c-4dd0-4ebb-811f-33c572699fde}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){f02c1a0d-be21-4350-88b0-7367fc96ef3c}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){3add1653-eb32-4cb0-bbd7-dfa0abb5acca}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){20d04fe0-3aea-1069-a2d8-08002b30309d}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){59031a47-3f72-44a7-89c5-5595fe6b30ee}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){a0953c92-50dc-43bf-be83-3742fed03c9c}$([System.Char]39)`n"
        "`t`t`t)`n"
        "`t`t`tforeach (`$guid in `$guids) {Set-ItemProperty -Path `$path -Name `$guid -Value $([System.Char]39)1$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Verbose}`n"
        "`t`t`tSet-ItemProperty -Path `$path -Name $([System.Char]39){645ff040-5081-101b-9f08-00aa002f954e}$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Verbose`n"
        "`t`t`t`n"
        "`t`t`t`$path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel$([System.Char]39)`n"
        "`t`t`tNew-Item -Path `$path -Force`n"
        "`t`t`t`$guids = @(`n"
        "`t`t`t  $([System.Char]39){5399e694-6ce5-4d6c-8fce-1d8870fdcba0}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){b4bfcc3a-db2c-424c-b029-7fe99a87c641}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){a8cdff1c-4878-43be-b5fd-f8091c1c60d0}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){374de290-123f-4565-9164-39c4925e467b}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){e88865ea-0e1c-4e20-9aa6-edcd0212c87c}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){f874310e-b6b7-47dc-bc84-b9e6b38f5903}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){1cf1260c-4dd0-4ebb-811f-33c572699fde}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){f02c1a0d-be21-4350-88b0-7367fc96ef3c}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){3add1653-eb32-4cb0-bbd7-dfa0abb5acca}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){20d04fe0-3aea-1069-a2d8-08002b30309d}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){59031a47-3f72-44a7-89c5-5595fe6b30ee}$([System.Char]39)`n"
        "`t`t`t  $([System.Char]39){a0953c92-50dc-43bf-be83-3742fed03c9c}$([System.Char]39)`n"
        "`t`t`t)`n"
        "`t`t`tforeach (`$guid in `$guids) {Set-ItemProperty -Path `$path -Name `$guid -Value $([System.Char]39)1$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Verbose}`n"
        "`t`t`tSet-ItemProperty -Path `$path -Name $([System.Char]39){645ff040-5081-101b-9f08-00aa002f954e}$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Verbose`n"
        "`t`t"
        {
          $path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\ClassicStartMenu'
          New-Item -Path $path -Force
          $guids = @(
            '{5399e694-6ce5-4d6c-8fce-1d8870fdcba0}'
            '{b4bfcc3a-db2c-424c-b029-7fe99a87c641}'
            '{a8cdff1c-4878-43be-b5fd-f8091c1c60d0}'
            '{374de290-123f-4565-9164-39c4925e467b}'
            '{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}'
            '{f874310e-b6b7-47dc-bc84-b9e6b38f5903}'
            '{1cf1260c-4dd0-4ebb-811f-33c572699fde}'
            '{f02c1a0d-be21-4350-88b0-7367fc96ef3c}'
            '{3add1653-eb32-4cb0-bbd7-dfa0abb5acca}'
            '{20d04fe0-3aea-1069-a2d8-08002b30309d}'
            '{59031a47-3f72-44a7-89c5-5595fe6b30ee}'
            '{a0953c92-50dc-43bf-be83-3742fed03c9c}'
          )
          foreach ($guid in $guids) {Set-ItemProperty -Path $path -Name $guid -Value '1' -Type 'DWord' -Verbose}
          Set-ItemProperty -Path $path -Name '{645ff040-5081-101b-9f08-00aa002f954e}' -Value '0' -Type 'DWord' -Verbose

          $path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel'
          New-Item -Path $path -Force
          $guids = @(
            '{5399e694-6ce5-4d6c-8fce-1d8870fdcba0}'
            '{b4bfcc3a-db2c-424c-b029-7fe99a87c641}'
            '{a8cdff1c-4878-43be-b5fd-f8091c1c60d0}'
            '{374de290-123f-4565-9164-39c4925e467b}'
            '{e88865ea-0e1c-4e20-9aa6-edcd0212c87c}'
            '{f874310e-b6b7-47dc-bc84-b9e6b38f5903}'
            '{1cf1260c-4dd0-4ebb-811f-33c572699fde}'
            '{f02c1a0d-be21-4350-88b0-7367fc96ef3c}'
            '{3add1653-eb32-4cb0-bbd7-dfa0abb5acca}'
            '{20d04fe0-3aea-1069-a2d8-08002b30309d}'
            '{59031a47-3f72-44a7-89c5-5595fe6b30ee}'
            '{a0953c92-50dc-43bf-be83-3742fed03c9c}'
          )
          foreach ($guid in $guids) {Set-ItemProperty -Path $path -Name $guid -Value '1' -Type 'DWord' -Verbose}
          Set-ItemProperty -Path $path -Name '{645ff040-5081-101b-9f08-00aa002f954e}' -Value '0' -Type 'DWord' -Verbose
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Start Menu Icons-HIDE.ps1')
          $XmlWriter.WriteString(${File Start Menu Icons-HIDE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "VisualFX-Optimize Speed.ps1" Here-String and XML Element |
      ${File VisualFX-Optimize Speed.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t#  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects$([System.Char]39) -Name $([System.Char]39)VisualFXSetting$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value $([System.Char]39)2$([System.Char]39) -Force -Verbose`n"
        "`t`t`t`$path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]39)`n"
        "`t`t`t`$name = $([System.Char]39)VisualEffects$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force`n"
        "`t`t`t}`n"
        "`t`t`t`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)VisualFXSetting$([System.Char]39)`n"
        "`t`t`tSet-ItemProperty -Path $([System.Char]34)`$path\`$name$([System.Char]34) -Name `$name -Value $([System.Char]39)2$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Verbose -Force`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          #  Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' -Name 'VisualFXSetting' -Type 'DWord' -Value '2' -Force -Verbose
          $path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer'
          $name = 'VisualEffects'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force
          }
          $path = "$path\$name"
          $name = 'VisualFXSetting'
          Set-ItemProperty -Path "$path\$name" -Name $name -Value '2' -Type 'DWord' -Verbose -Force
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\VisualFX-Optimize Speed.ps1')
          $XmlWriter.WriteString(${File VisualFX-Optimize Speed.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Start Menu Visible Places-NONE.ps1" Here-String and XML Element |
      ${File Start Menu Visible Places-NONE.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t#  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start$([System.Char]39) -Name $([System.Char]39)VisiblePlaces$([System.Char]39) -Value `$([System.Convert]::FromBase64String($([System.Char]39)$([System.Char]39))) -Type $([System.Char]39)Binary$([System.Char]39) -Verbose`n"
        "`t`t`t`$path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start$([System.Char]39)`n"
        "`t`t`t`$name = $([System.Char]39)VisiblePlaces$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force`n"
        "`t`t`t}`n"
        "`t`t`t`$InputHT = @{`n"
        "`t`t`t  Path    = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t  Name    = $([System.Char]39)VisiblePlaces$([System.Char]39)`n"
        "`t`t`t  Value   = `$([System.Convert]::FromBase64String($([System.Char]39)$([System.Char]39)))`n"
        "`t`t`t  Type    = $([System.Char]39)Binary$([System.Char]39)`n"
        "`t`t`t  Force   = `$true`n"
        "`t`t`t  Verbose = `$true`n"
        "`t`t`t}`n"
        "`t`t`tSet-ItemProperty @InputHT`n"
        "`t`t"
        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          #  Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start' -Name 'VisiblePlaces' -Value $([System.Convert]::FromBase64String('')) -Type 'Binary' -Verbose
          $path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Start'
          $name = 'VisiblePlaces'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force
          }
          $InputHT = @{
            Path    = "$path\$name"
            Name    = 'VisiblePlaces'
            Value   = $([System.Convert]::FromBase64String(''))
            Type    = 'Binary'
            Force   = $true
            Verbose = $true
          }
          Set-ItemProperty @InputHT
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Start Menu Visible Places-NONE.ps1')
          $XmlWriter.WriteString(${File Start Menu Visible Places-NONE.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "SetWallpaper-UserOnce.ps1" Here-String |
      ${File SetWallpaper-UserOnce.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`tAdd-Type -TypeDefinition $([System.Char]39)`n"
        "`t`t`t  using System.Drawing;`n"
        "`t`t`t  using System.Runtime.InteropServices;`n"
        "`t`t`t  public static class WallpaperSetter {`n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SetSysColors(`n"
        "`t`t`t      int cElements,`n"
        "`t`t`t      int[] lpaElements,`n"
        "`t`t`t      int[] lpaRgbValues`n"
        "`t`t`t    );                                            `n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SystemParametersInfo(`n"
        "`t`t`t      uint uiAction,`n"
        "`t`t`t      uint uiParam,`n"
        "`t`t`t      string pvParam,`n"
        "`t`t`t      uint fWinIni`n"
        "`t`t`t    );`n"
        "`t`t`t    public static void SetDesktopBackground(Color color) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, $([System.Char]34)$([System.Char]34), 0);`n"
        "`t`t`t      SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });`n"
        "`t`t`t    }`n"
        "`t`t`t    public static void SetDesktopImage(string file) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, file, 0);`n"
        "`t`t`t    }`n"
        "`t`t`t  }`n"
        "`t`t`t$([System.Char]39) -ReferencedAssemblies $([System.Char]39)System.Drawing$([System.Char]39);`n"
        "`t`t`tfunction Set-UserOnceWallpaperColor {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$HtmlColor`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  `$color = [System.Drawing.ColorTranslator]::FromHtml( `$HtmlColor );`n"
        "`t`t`t  [WallpaperSetter]::SetDesktopBackground( `$color );`n"
        "`t`t`t`n"
        "`t`t`t  # Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 1 -Force;`n"
        "`t`t`t  `$path = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t  `$RegItem = try {`n"
        "`t`t`t    Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t  }`n"
        "`t`t`t  `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t  `$RegItemProp = try {`n"
        "`t`t`t    Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    `$InputHT = @{`n"
        "`t`t`t      Path    = `$path`n"
        "`t`t`t      Name    = `$name`n"
        "`t`t`t      Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t      Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t      Force   = `$true`n"
        "`t`t`t      Verbose = `$true`n"
        "`t`t`t    }`n"
        "`t`t`t    New-ItemProperty @InputHT`n"
        "`t`t`t  }`n"
        "`t`t`t  `n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]39)$([System.Char]39) -Force;`n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Colors$([System.Char]39) -Name $([System.Char]39)Background$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]34)`$(`$color.R) `$(`$color.G) `$(`$color.B)$([System.Char]34) -Force;`n"
        "`t`t`t}`n"
        "`t`t`tfunction Set-UserOnceWallpaperImage {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$LiteralPath`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  if( `$LiteralPath | Test-Path ) {`n"
        "`t`t`t    [WallpaperSetter]::SetDesktopImage( `$LiteralPath );`n"
        "`t`t`t`n"
        "`t`t`t    #Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 0 -Force;`n"
        "`t`t`t    `$path = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t    `$RegItem = try {`n"
        "`t`t`t      Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t    }`n"
        "`t`t`t    `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t    `$RegItemProp = try {`n"
        "`t`t`t      Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      `$InputHT = @{`n"
        "`t`t`t        Path    = `$path`n"
        "`t`t`t        Name    = `$name`n"
        "`t`t`t        Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t        Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t        Force   = `$true`n"
        "`t`t`t        Verbose = `$true`n"
        "`t`t`t      }`n"
        "`t`t`t      New-ItemProperty @InputHT`n"
        "`t`t`t    }`n"
        "`t`t`t  `n"
        "`t`t`t    Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value `$LiteralPath -Force;`n"
        "`t`t`t  } else {`n"
        "`t`t`t    $([System.Char]34)Cannot use $([System.Char]39)`$LiteralPath$([System.Char]39) as a desktop wallpaper because that file does not exist.$([System.Char]34);`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t`tSet-UserOnceWallpaperColor -HtmlColor $([System.Char]39)#0A0F0F$([System.Char]39);`n"
        "`t`t"
        #endregion

        { # SetWallpaper-UserOnce.ps1 Plain-Text | Converted to ${File SetWallpaper-UserOnce.ps1 Here-String} with 'ConvertTo-HereStringCompatible' | Mysteries of PInvoke |
          Add-Type -TypeDefinition '
            using System.Drawing;
            using System.Runtime.InteropServices;
            public static class WallpaperSetter {
              [DllImport("user32.dll")]
              private static extern bool SetSysColors(
                int cElements,
                int[] lpaElements,
                int[] lpaRgbValues
              );                                            
              [DllImport("user32.dll")]
              private static extern bool SystemParametersInfo(
                uint uiAction,
                uint uiParam,
                string pvParam,
                uint fWinIni
              );
              public static void SetDesktopBackground(Color color) {
                SystemParametersInfo(20, 0, "", 0);
                SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });
              }
              public static void SetDesktopImage(string file) {
                SystemParametersInfo(20, 0, file, 0);
              }
            }
          ' -ReferencedAssemblies 'System.Drawing';
          function Set-UserOnceWallpaperColor {
            param(
              [string]
              $HtmlColor
            );

            $color = [System.Drawing.ColorTranslator]::FromHtml( $HtmlColor );
            [WallpaperSetter]::SetDesktopBackground( $color );

            # Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 1 -Force;
            $path = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer"
            $name = 'Wallpapers'
            $RegItem = try {
              Get-Item -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name $name -Force -Verbose
            }
            $path = "$path\$name"
            $name = 'BackgroundType'
            $RegItemProp = try {
              Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              $InputHT = @{
                Path    = $path
                Name    = $name
                Type    = 'Dword'
                Value   = '1'
                Force   = $true
                Verbose = $true
              }
              New-ItemProperty @InputHT
            }
            
            Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value '' -Force;
            Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Colors' -Name 'Background' -Type 'String' -Value "$($color.R) $($color.G) $($color.B)" -Force;
          }
          function Set-UserOnceWallpaperImage {
            param(
              [string]
              $LiteralPath
            );

            if( $LiteralPath | Test-Path ) {
              [WallpaperSetter]::SetDesktopImage( $LiteralPath );

              #Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 0 -Force;
              $path = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer"
              $name = 'Wallpapers'
              $RegItem = try {
                Get-Item -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                New-Item -Path $path -Name $name -Force -Verbose
              }
              $path = "$path\$name"
              $name = 'BackgroundType'
              $RegItemProp = try {
                Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                $InputHT = @{
                  Path    = $path
                  Name    = $name
                  Type    = 'Dword'
                  Value   = '0'
                  Force   = $true
                  Verbose = $true
                }
                New-ItemProperty @InputHT
              }
            
              Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value $LiteralPath -Force;
            } else {
              "Cannot use '$LiteralPath' as a desktop wallpaper because that file does not exist.";
            }
          }
          Set-UserOnceWallpaperColor -HtmlColor '#0A0F0F';
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetWallpaper-UserOnce.ps1')
          $XmlWriter.WriteString(${File SetWallpaper-UserOnce.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "HideTaskBar-UserOnce.ps1" Here-String |
      ${File HideTaskBar-UserOnce.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$path = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)StuckRects3$([System.Char]39)`n"
        "`t`t`t`$RegItem = try {`n"
        "`t`t`t  Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t}`n"
        "`t`t`t`$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t`$name = $([System.Char]39)Settings$([System.Char]39)`n"
        "`t`t`t`$Value = (Get-ItemProperty -Path `$path).`$name`n"
        "`t`t`t`$Value[8] = 0x7b`n"
        "`t`t`tSet-ItemProperty -Path `$path -Name `$name -Value `$Value`n"
        "`t`t`tGet-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath $([System.Char]34)`$env:windir\explorer.exe$([System.Char]34)`n"
        "`t`t`t`n"
        "`t`t`t# `$Path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3$([System.Char]39)`n"
        "`t`t`t# `$Value = (Get-ItemProperty -Path `$Path).Settings`n"
        "`t`t`t# `$Value[8] = 0x7b`n"
        "`t`t`t# Set-ItemProperty -Path `$Path -Name $([System.Char]39)Settings$([System.Char]39) -Value `$Value`n"
        "`t`t`t# Get-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath $([System.Char]34)`$env:windir\explorer.exe$([System.Char]34)`n"
        "`t`t"
        #endregion
        { # HideTaskBar-UserOnce.ps1 Plain-Text | Converted to ${File HideTaskBar-UserOnce.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $path = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer"
          $name = 'StuckRects3'
          $RegItem = try {
            Get-Item -Path $path -Name $name -ErrorAction 'Stop'
          } catch {
            New-Item -Path $path -Name $name -Force -Verbose
          }
          $path = "$path\$name"
          $name = 'Settings'
          $Value = (Get-ItemProperty -Path $path).$name
          $Value[8] = 0x7b
          Set-ItemProperty -Path $path -Name $name -Value $Value
          Get-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath "$env:windir\explorer.exe"

          # $Path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3'
          # $Value = (Get-ItemProperty -Path $Path).Settings
          # $Value[8] = 0x7b
          # Set-ItemProperty -Path $Path -Name 'Settings' -Value $Value
          # Get-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath "$env:windir\explorer.exe"
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\HideTaskBar-UserOnce.ps1')
          $XmlWriter.WriteString(${File HideTaskBar-UserOnce.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion

      ${File UserOnce.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$UserOnceScriptBlocks = `$(`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\RunMRU Run Box Cache.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\RunMRU Run Box Cache.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Chat-Hide.ps1$([System.Char]39)}`n"
        "`t`t`t  {`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Chat-Hide.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\UWP Copilot Application-REMOVE.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\UWP Copilot Application-REMOVE.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Unlock Taskbar Layout.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Shortcuts-msedge-DELETE.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Classic Context-Sensitive Menu.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\Classic Context-Sensitive Menu.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Taskbar-Search Box-REMOVE.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\VisualFX-Optimize Speed.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Start Menu Icons-HIDE.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Start Menu Visible Places-NONE.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\SetColorTheme.ps1$([System.Char]39)}          # {Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\SetColorTheme.ps1$([System.Char]39) -Raw | Invoke-Expression -Verbose}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-UserOnce.ps1$([System.Char]39)}  # {Get-Content -LiteralPath $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-UserOnce.ps1$([System.Char]39) -Raw | Invoke-Expression -Verbose}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\HideTaskBar-UserOnce.ps1$([System.Char]39)}`n"
        "`t`t`t  #{`${Script File Path} = $([System.Char]39)C:\Windows\Setup\Scripts\.ps1$([System.Char]39); if (Test-Path `${Script File Path}) {& `${Script File Path}}}`n"
        "`t`t`t)`n"
        "`t`t"


        "`n"
        "`t`t`t& {`n"
        "`t`t`t  [System.Single] `$Complete = 0`n"
        "`t`t`t  [System.Single] `$Increment = 100 / `$UserOnceScriptBlocks.Count`n"
        "`t`t`t  foreach (`$script in `$UserOnceScriptBlocks) {`n"
        "`t`t`t    Write-Progress -Activity $([System.Char]39)Running scriptblocks in UserOnce.ps1. Do not close this window.$([System.Char]39) -PercentComplete `$complete`n"
        "`t`t`t    $([System.Char]34)*** Will now execute command `$([System.Char]171){0}`$([System.Char]187)$([System.Char]34) -f `$(`n"
        "`t`t`t      `$script.ToString().Trim() -replace $([System.Char]39)\s+$([System.Char]39), $([System.Char]39) $([System.Char]39) -replace $([System.Char]39)^(.{99})(.+)`$$([System.Char]39), $([System.Char]34)`$([System.Char]36)1`$([System.Char]2026)$([System.Char]34)`n"
        "`t`t`t    )`n"
        "`t`t`t    `$start = [System.DateTime]::Now`n"
        "`t`t`t    & `$script`n"
        "`t`t`t    $([System.Char]39)*** Finished executing command after {0:0} ms.$([System.Char]39) -f [System.DateTime]::Now.Subtract(`$start).TotalMilliseconds`n"
        "`t`t`t    `$Complete += `$Increment`n"
        "`t`t`t  }`n"
        "`t`t`t} *>&1 | Out-String -Width 1KB -Stream >> $([System.Char]34)`$env:UserProfile\UserOnce.log$([System.Char]34)`n"
        "`t`t"
        #endregion

        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          $UserOnceScriptBlocks = $(
            #{& 'C:\Windows\Setup\Scripts\RunMRU Run Box Cache.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\RunMRU Run Box Cache.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\Chat-Hide.ps1'}
            {${Script File Path} = 'C:\Windows\Setup\Scripts\Chat-Hide.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\UWP Copilot Application-REMOVE.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\UWP Copilot Application-REMOVE.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Unlock Taskbar Layout.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\NTFS Reparse Points-Remove from UserProfile Scope at Depth 2.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Shortcuts-msedge-DELETE.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Classic Context-Sensitive Menu.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\Classic Context-Sensitive Menu.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Taskbar-Search Box-REMOVE.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\VisualFX-Optimize Speed.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Start Menu Icons-HIDE.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\Start Menu Visible Places-NONE.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\SetColorTheme.ps1'}          # {Get-Content -LiteralPath 'C:\Windows\Setup\Scripts\SetColorTheme.ps1' -Raw | Invoke-Expression -Verbose}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            {& 'C:\Windows\Setup\Scripts\SetWallpaper-UserOnce.ps1'}  # {Get-Content -LiteralPath 'C:\Windows\Setup\Scripts\SetWallpaper-UserOnce.ps1' -Raw | Invoke-Expression -Verbose}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
            #{& 'C:\Windows\Setup\Scripts\HideTaskBar-UserOnce.ps1'}
            #{${Script File Path} = 'C:\Windows\Setup\Scripts\.ps1'; if (Test-Path ${Script File Path}) {& ${Script File Path}}}
          )

          & {
            [System.Single] $Complete = 0
            [System.Single] $Increment = 100 / $UserOnceScriptBlocks.Count
            foreach ($script in $UserOnceScriptBlocks) {
              Write-Progress -Activity 'Running scriptblocks in UserOnce.ps1. Do not close this window.' -PercentComplete $complete
              "*** Will now execute command $([System.Char]171){0}$([System.Char]187)" -f $(
                $script.ToString().Trim() -replace '\s+', ' ' -replace '^(.{99})(.+)$', "$([System.Char]36)1$([System.Char]2026)"
              )
              $start = [System.DateTime]::Now
              & $script
              '*** Finished executing command after {0:0} ms.' -f [System.DateTime]::Now.Subtract($start).TotalMilliseconds
              $Complete += $Increment
            }
          } *>&1 | Out-String -Width 1KB -Stream >> "$env:UserProfile\UserOnce.log"
        } | Out-Null
      ) -join ''
      
        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\UserOnce.ps1')
          $XmlWriter.WriteString(${File UserOnce.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion











      #region | FirstLogon.ps1 Here-String | B-Scripts |
      #region | "NTFS Reparse Points-Partial Removal.ps1" Here-String and XML Element |
      ${File NTFS Reparse Points-Partial Removal.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t@(`n"
        "`t`t`t  Get-ChildItem -LiteralPath $([System.Char]34)`$env:SystemDrive\$([System.Char]34) -Force`n"
        "`t`t`t  Get-ChildItem -LiteralPath $([System.Char]34)`$env:SystemDrive\Users$([System.Char]34) -Force`n"
        "`t`t`t  Get-ChildItem -LiteralPath $([System.Char]34)`$env:SystemDrive\Users\Default$([System.Char]34) -Force -Recurse -Depth 2`n"
        "`t`t`t  Get-ChildItem -LiteralPath $([System.Char]34)`$env:SystemDrive\Users\Public$([System.Char]34) -Force -Recurse -Depth 2`n"
        "`t`t`t  Get-ChildItem -LiteralPath $([System.Char]34)`$env:ProgramData$([System.Char]34) -Force`n"
        "`t`t`t) | Where-Object -FilterScript {`n"
        "`t`t`t  `$_.Attributes.HasFlag([System.IO.FileAttributes]::ReparsePoint)`n"
        "`t`t`t} | Remove-Item -Force -Recurse -Verbose`n"
        "`t`t"
        #endregion
        { # NTFS Reparse Points explained: 'https://en.wikipedia.org/wiki/NTFS_reparse_point' |
          @(
            Get-ChildItem -LiteralPath "$env:SystemDrive\" -Force
            Get-ChildItem -LiteralPath "$env:SystemDrive\Users" -Force
            Get-ChildItem -LiteralPath "$env:SystemDrive\Users\Default" -Force -Recurse -Depth 2
            Get-ChildItem -LiteralPath "$env:SystemDrive\Users\Public" -Force -Recurse -Depth 2
            Get-ChildItem -LiteralPath "$env:ProgramData" -Force
          ) | Where-Object -FilterScript {
            $_.Attributes.HasFlag([System.IO.FileAttributes]::ReparsePoint)
          } | Remove-Item -Force -Recurse -Verbose
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\NTFS Reparse Points-Partial Removal.ps1')
          $XmlWriter.WriteString(${File NTFS Reparse Points-Partial Removal.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | SetColorTheme.ps1 Here-String |
      ${File SetColorTheme.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$lightThemeSystem = 0;`n"
        "`t`t`t`$lightThemeApps = 0;`n"
        "`t`t`t`$accentColorOnStart = 0;`n"
        "`t`t`t`$enableTransparency = 0;`n"
        "`t`t`t`$htmlAccentColor = $([System.Char]39)#0078D4$([System.Char]39);`n"
        "`t`t`t& {`n"
        "`t`t`t  `$params = @{`n"
        "`t`t`t    LiteralPath = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize$([System.Char]39);`n"
        "`t`t`t    Force = `$true;`n"
        "`t`t`t    Type = $([System.Char]39)DWord$([System.Char]39);`n"
        "`t`t`t  };`n"
        "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)SystemUsesLightTheme$([System.Char]39) -Value `$lightThemeSystem;`n"
        "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)AppsUseLightTheme$([System.Char]39) -Value `$lightThemeApps;`n"
        "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)ColorPrevalence$([System.Char]39) -Value `$accentColorOnStart;`n"
        "`t`t`t  Set-ItemProperty @params -Name $([System.Char]39)EnableTransparency$([System.Char]39) -Value `$enableTransparency;`n"
        "`t`t`t};`n"
        "`t`t`t`n"
        "`t`t`t& {`n"
        "`t`t`t  Add-Type -AssemblyName $([System.Char]39)System.Drawing$([System.Char]39);`n"
        "`t`t`t  `$accentColor = [System.Drawing.ColorTranslator]::FromHtml( `$htmlAccentColor );`n"
        "`t`t`t  function ConvertTo-DWord {`n"
        "`t`t`t    param(`n"
        "`t`t`t      [System.Drawing.Color]`n"
        "`t`t`t      `$Color`n"
        "`t`t`t    );`n"
        "`t`t`t`n"
        "`t`t`t    [byte[]] `$bytes = @(`n"
        "`t`t`t      `$Color.R;`n"
        "`t`t`t      `$Color.G;`n"
        "`t`t`t      `$Color.B;`n"
        "`t`t`t      `$Color.A;`n"
        "`t`t`t    );`n"
        "`t`t`t`n"
        "`t`t`t    return [System.BitConverter]::ToUInt32( `$bytes, 0);`n"
        "`t`t`t  }`n"
        "`t`t`t`n"
        "`t`t`t  `$startColor = [System.Drawing.Color]::FromArgb( 0xD2, `$accentColor );`n"
        "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39) -Name $([System.Char]39)StartColorMenu$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
        "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39) -Name $([System.Char]39)AccentColorMenu$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
        "`t`t`t  Set-ItemProperty -LiteralPath $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\DWM$([System.Char]39) -Name $([System.Char]39)AccentColor$([System.Char]39) -Value( ConvertTo-DWord -Color `$accentColor ) -Type $([System.Char]39)DWord$([System.Char]39) -Force;`n"
        "`t`t`t  `$params = @{`n"
        "`t`t`t    LiteralPath = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent$([System.Char]39);`n"
        "`t`t`t    Name = $([System.Char]39)AccentPalette$([System.Char]39);`n"
        "`t`t`t  };`n"
        "`t`t`t`n"
        "`t`t`t  `$palette = Get-ItemPropertyValue @params;`n"
        "`t`t`t  `$index = 20;`n"
        "`t`t`t  `$palette[ `$index++ ] = `$accentColor.R;`n"
        "`t`t`t  `$palette[ `$index++ ] = `$accentColor.G;`n"
        "`t`t`t  `$palette[ `$index++ ] = `$accentColor.B;`n"
        "`t`t`t  `$palette[ `$index++ ] = `$accentColor.A;`n"
        "`t`t`t  Set-ItemProperty @params -Value `$palette -Type $([System.Char]39)Binary$([System.Char]39) -Force;`n"
        "`t`t`t};`n"
        "`t`t"
        #endregion
        { # SetColorTheme.ps1 Plain-Text | Converted to ${File SetColorTheme.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $lightThemeSystem = 0;
          $lightThemeApps = 0;
          $accentColorOnStart = 0;
          $enableTransparency = 0;
          $htmlAccentColor = '#0078D4';
          & {
            $params = @{
              LiteralPath = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize';
              Force = $true;
              Type = 'DWord';
            };
            Set-ItemProperty @params -Name 'SystemUsesLightTheme' -Value $lightThemeSystem;
            Set-ItemProperty @params -Name 'AppsUseLightTheme' -Value $lightThemeApps;
            Set-ItemProperty @params -Name 'ColorPrevalence' -Value $accentColorOnStart;
            Set-ItemProperty @params -Name 'EnableTransparency' -Value $enableTransparency;
          };

          & {
            Add-Type -AssemblyName 'System.Drawing';
            $accentColor = [System.Drawing.ColorTranslator]::FromHtml( $htmlAccentColor );
            function ConvertTo-DWord {
              param(
                [System.Drawing.Color]
                $Color
              );

              [byte[]] $bytes = @(
                $Color.R;
                $Color.G;
                $Color.B;
                $Color.A;
              );

              return [System.BitConverter]::ToUInt32( $bytes, 0);
            }

            $startColor = [System.Drawing.Color]::FromArgb( 0xD2, $accentColor );
            Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent' -Name 'StartColorMenu' -Value( ConvertTo-DWord -Color $accentColor ) -Type 'DWord' -Force;
            Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent' -Name 'AccentColorMenu' -Value( ConvertTo-DWord -Color $accentColor ) -Type 'DWord' -Force;
            Set-ItemProperty -LiteralPath 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\DWM' -Name 'AccentColor' -Value( ConvertTo-DWord -Color $accentColor ) -Type 'DWord' -Force;
            $params = @{
              LiteralPath = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Accent';
              Name = 'AccentPalette';
            };

            $palette = Get-ItemPropertyValue @params;
            $index = 20;
            $palette[ $index++ ] = $accentColor.R;
            $palette[ $index++ ] = $accentColor.G;
            $palette[ $index++ ] = $accentColor.B;
            $palette[ $index++ ] = $accentColor.A;
            Set-ItemProperty @params -Value $palette -Type 'Binary' -Force;
          };
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetColorTheme.ps1')
          $XmlWriter.WriteAttributeString('transformation','Text')
          $XmlWriter.WriteString(${File SetColorTheme.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | HideTaskBar-FirstLogon.ps1 Here-String |
      ${File HideTaskBar-FirstLogon.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$Path = $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3$([System.Char]39)`n"
        "`t`t`t`$Value = (Get-ItemProperty -Path `$Path).Settings`n"
        "`t`t`t`$Value[8] = 0x7b`n"
        "`t`t`tSet-ItemProperty -Path `$Path -Name $([System.Char]39)Settings$([System.Char]39) -Value `$Value`n"
        "`t`t`tGet-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath $([System.Char]34)`$env:windir\explorer.exe$([System.Char]34)`n"
        "`t`t"
        #endregion
        { # HideTaskBar-FirstLogon.ps1 Plain-Text | Converted to ${File HideTaskBar-FirstLogon.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $Path = 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\StuckRects3'
          $Value = (Get-ItemProperty -Path $Path).Settings
          $Value[8] = 0x7b
          Set-ItemProperty -Path $Path -Name 'Settings' -Value $Value
          Get-Process -Name explorer | Stop-Process -Force | Start-Process -FilePath "$env:windir\explorer.exe"
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\HideTaskBar-FirstLogon.ps1')
          $XmlWriter.WriteString(${File HideTaskBar-FirstLogon.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Visual Studio Code Install.ps1" Here-String and XML Element |
      ${File Visual Studio Code Install.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `${DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  `${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  `${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34))`n"
        "`t`t`t  `${DSC Alpha Volume Letter} = [System.String]`${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t  #`${HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  #`${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t  #`${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34))`n"
        "`t`t`t  #`${HvH Volume Letter} = [System.String]`${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t  # Install Visual Studio Code`n"
        "`t`t`t  Write-Host -Object $([System.Char]34)Script to run when the first user logs on after Windows has been installed.$([System.Char]34)`n"
        "`t`t`t  Write-Host -Object $([System.Char]34)First user to log on is typically an administrator. Script would run with elevated privileges.$([System.Char]34)`n"
        "`t`t`t  `$VSCodeExe = Get-ChildItem -Path $([System.Char]34)`${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\Visual Studio Code\##$([System.Char]34) -Filter $([System.Char]34)VSCodeSetup-x64-*.exe$([System.Char]34) -Recurse $([System.Char]96)`n"
        "`t`t`t  | Sort-Object -Property $([System.Char]39)LastWriteTime$([System.Char]39) $([System.Char]96)`n"
        "`t`t`t  | Select-Object -Last 1`n"
        "`t`t`t  Start-Process -FilePath `$VSCodeExe.FullName -ArgumentList @($([System.Char]34)/VERYSILENT$([System.Char]34),$([System.Char]34)/MERGETASKS=!runcode$([System.Char]34))`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion

        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          & {
            ${DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml"
            ${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
            ${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml")
            ${DSC Alpha Volume Letter} = [System.String]${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + ':'

            #${HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Disk CIM Instance.clixml"
            #${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml"
            #${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml")
            #${HvH Volume Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'

            # Install Visual Studio Code
            Write-Host -Object "Script to run when the first user logs on after Windows has been installed."
            Write-Host -Object "First user to log on is typically an administrator. Script would run with elevated privileges."
            $VSCodeExe = Get-ChildItem -Path "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\Visual Studio Code\##" -Filter "VSCodeSetup-x64-*.exe" -Recurse `
            | Sort-Object -Property 'LastWriteTime' `
            | Select-Object -Last 1
            Start-Process -FilePath $VSCodeExe.FullName -ArgumentList @("/VERYSILENT","/MERGETASKS=!runcode")
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Visual Studio Code Install.ps1')
          $XmlWriter.WriteString(${File Visual Studio Code Install.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "Multitasking Reduction-FirstLogon.ps1" Here-String and XML Element |
      ${File Multitasking Reduction-FirstLogon.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)When I snap a window, suggest what I can snap next to it$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)SnapAssist$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)SnapAssist$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show snap layouts when I hover over a window$([System.Char]39)s maximize button$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapAssistFlyout$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapAssistFlyout$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show snap layouts when I drag a window to the top of my screen$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapBar$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableSnapBar$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)Show my snapped windows when I hover over taskbar apps, in Task View, and when I press Alt+Tab$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableTaskGroups$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)EnableTaskGroups$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, $([System.Char]34)When I drag a window, let me snap it without dragging all the way to the screen edge$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)DITest$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)DITest$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Adjust dropdown box at ms-settings:multitasking, $([System.Char]34)Show tabs from apps when snapping or pressing Alt+Tab$([System.Char]34) to $([System.Char]34)Don$([System.Char]39)t show tabs$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)3$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t`t`$RegItem = try { # Adjust dropdown box at ms-settings:multitasking, $([System.Char]34)Show tabs from apps when snapping or pressing Alt+Tab$([System.Char]34) to $([System.Char]34)Don$([System.Char]39)t show tabs$([System.Char]34) |`n"
        "`t`t`t  Get-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t} catch {`n"
        "`t`t`t  New-ItemProperty -Path $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced$([System.Char]34) -Name $([System.Char]39)MultiTaskingAltTabFilter$([System.Char]39) -Type $([System.Char]39)DWORD$([System.Char]39) -Value $([System.Char]39)3$([System.Char]39)`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion

        { # Multitasking Reduction-FirstLogon.ps1 Plain-Text | Converted to ${File Multitasking Reduction-FirstLogon.ps1 Here-String} with 'ConvertTo-HereStringCompatible' |
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "When I snap a window, suggest what I can snap next to it" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'SnapAssist' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'SnapAssist' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show snap layouts when I hover over a window's maximize button" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapAssistFlyout' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapAssistFlyout' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show snap layouts when I drag a window to the top of my screen" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapBar' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableSnapBar' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "Show my snapped windows when I hover over taskbar apps, in Task View, and when I press Alt+Tab" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableTaskGroups' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'EnableTaskGroups' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Uncheck the box at ms-settings:multitasking, Snap windows, "When I drag a window, let me snap it without dragging all the way to the screen edge" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'DITest' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'DITest' -Type 'DWORD' -Value '0'
          }
          $RegItem = try { # Adjust dropdown box at ms-settings:multitasking, "Show tabs from apps when snapping or pressing Alt+Tab" to "Don't show tabs" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -Type 'DWORD' -Value '3'
          }
          $RegItem = try { # Adjust dropdown box at ms-settings:multitasking, "Show tabs from apps when snapping or pressing Alt+Tab" to "Don't show tabs" |
            Get-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -ErrorAction 'Stop'
          } catch {
            New-ItemProperty -Path "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" -Name 'MultiTaskingAltTabFilter' -Type 'DWORD' -Value '3'
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\Multitasking Reduction-FirstLogon.ps1')
          $XmlWriter.WriteString(${File Multitasking Reduction-FirstLogon.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "OneDrive Install.ps1" Here-String and XML Element |
      ${File OneDrive Install.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`${DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t`${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t`${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34))`n"
        "`t`t`t`${DSC Alpha Volume Letter} = [System.String]`${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t`${HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t`${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34)`n"
        "`t`t`t`${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path $([System.Char]34)`$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34))`n"
        "`t`t`t`${HvH Volume Letter} = [System.String]`${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
        "`t`t`t`n"
        "`t`t`t# Install OneDrive`n"
        "`t`t`tWrite-Host -Object $([System.Char]34)Script to run when the first user logs on after Windows has been installed.$([System.Char]34)`n"
        "`t`t`tWrite-Host -Object $([System.Char]34)First user to log on is typically an administrator. Script would run with elevated privileges.$([System.Char]34)`n"
        "`t`t`tStart-Process -FilePath $([System.Char]34)`${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\OneDrive\##\OneDriveSetup.exe$([System.Char]34) -ArgumentList @($([System.Char]34)/silent$([System.Char]34),$([System.Char]34)/allusers$([System.Char]34))`n"
        "`t`t"
        #endregion
        {
          ${DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Disk CIM Instance.clixml"
          ${DSC Alpha Partition DSC Alpha Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
          ${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml")
          ${DSC Alpha Volume Letter} = [System.String]${DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance}.DriveLetter + ':'

          #${HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Disk CIM Instance.clixml"
          #${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml"
          #${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (Import-CliXml -Path "$env:SystemDrive\HvH Partition HvH Disk CIM Instance.clixml")
          #${HvH Volume Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'

          # Install OneDrive
          Write-Host -Object "Script to run when the first user logs on after Windows has been installed."
          Write-Host -Object "First user to log on is typically an administrator. Script would run with elevated privileges."
          Start-Process -FilePath "${DSC Alpha Volume Letter}\$__DirectoryForDscConfigs\Installs\OneDrive\##\OneDriveSetup.exe" -ArgumentList @("/silent","/allusers")
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\OneDrive Install.ps1')
          $XmlWriter.WriteString(${File OneDrive Install.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "SetWallpaper-FirstLogon.ps1" Here-String |
      ${File SetWallpaper-FirstLogon.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`tAdd-Type -TypeDefinition $([System.Char]39)`n"
        "`t`t`t  using System.Drawing;`n"
        "`t`t`t  using System.Runtime.InteropServices;`n"
        "`t`t`t  public static class WallpaperSetter {`n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SetSysColors(`n"
        "`t`t`t      int cElements,`n"
        "`t`t`t      int[] lpaElements,`n"
        "`t`t`t      int[] lpaRgbValues`n"
        "`t`t`t    );                                            `n"
        "`t`t`t    [DllImport($([System.Char]34)user32.dll$([System.Char]34))]`n"
        "`t`t`t    private static extern bool SystemParametersInfo(`n"
        "`t`t`t      uint uiAction,`n"
        "`t`t`t      uint uiParam,`n"
        "`t`t`t      string pvParam,`n"
        "`t`t`t      uint fWinIni`n"
        "`t`t`t    );`n"
        "`t`t`t    public static void SetDesktopBackground(Color color) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, $([System.Char]34)$([System.Char]34), 0);`n"
        "`t`t`t      SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });`n"
        "`t`t`t    }`n"
        "`t`t`t    public static void SetDesktopImage(string file) {`n"
        "`t`t`t      SystemParametersInfo(20, 0, file, 0);`n"
        "`t`t`t    }`n"
        "`t`t`t  }`n"
        "`t`t`t$([System.Char]39) -ReferencedAssemblies $([System.Char]39)System.Drawing$([System.Char]39);`n"
        "`t`t`tfunction Set-FirstLogonWallpaperColor {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$HtmlColor`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  `$color = [System.Drawing.ColorTranslator]::FromHtml( `$HtmlColor );`n"
        "`t`t`t  [WallpaperSetter]::SetDesktopBackground( `$color );`n"
        "`t`t`t`n"
        "`t`t`t  # Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 1 -Force;`n"
        "`t`t`t  `$path = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t  `$RegItem = try {`n"
        "`t`t`t    Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t  }`n"
        "`t`t`t  `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t  `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t  `$RegItemProp = try {`n"
        "`t`t`t    Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t  } catch {`n"
        "`t`t`t    `$InputHT = @{`n"
        "`t`t`t      Path    = `$path`n"
        "`t`t`t      Name    = `$name`n"
        "`t`t`t      Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t      Value   = $([System.Char]39)1$([System.Char]39)`n"
        "`t`t`t      Force   = `$true`n"
        "`t`t`t      Verbose = `$true`n"
        "`t`t`t    }`n"
        "`t`t`t    New-ItemProperty @InputHT`n"
        "`t`t`t  }`n"
        "`t`t`t  `n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]39)$([System.Char]39) -Force;`n"
        "`t`t`t  Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Colors$([System.Char]39) -Name $([System.Char]39)Background$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value $([System.Char]34)`$(`$color.R) `$(`$color.G) `$(`$color.B)$([System.Char]34) -Force;`n"
        "`t`t`t}`n"
        "`t`t`tfunction Set-FirstLogonWallpaperImage {`n"
        "`t`t`t  param(`n"
        "`t`t`t    [string]`n"
        "`t`t`t    `$LiteralPath`n"
        "`t`t`t  );`n"
        "`t`t`t`n"
        "`t`t`t  if( `$LiteralPath | Test-Path ) {`n"
        "`t`t`t    [WallpaperSetter]::SetDesktopImage( `$LiteralPath );`n"
        "`t`t`t`n"
        "`t`t`t    #Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers$([System.Char]39) -Name $([System.Char]39)BackgroundType$([System.Char]39) -Type $([System.Char]39)DWord$([System.Char]39) -Value 0 -Force;`n"
        "`t`t`t    `$path = $([System.Char]34)Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)Wallpapers$([System.Char]39)`n"
        "`t`t`t    `$RegItem = try {`n"
        "`t`t`t      Get-Item -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      New-Item -Path `$path -Name `$name -Force -Verbose`n"
        "`t`t`t    }`n"
        "`t`t`t    `$path = $([System.Char]34)`$path\`$name$([System.Char]34)`n"
        "`t`t`t    `$name = $([System.Char]39)BackgroundType$([System.Char]39)`n"
        "`t`t`t    `$RegItemProp = try {`n"
        "`t`t`t      Get-ItemProperty -Path `$path -Name `$name -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
        "`t`t`t    } catch {`n"
        "`t`t`t      `$InputHT = @{`n"
        "`t`t`t        Path    = `$path`n"
        "`t`t`t        Name    = `$name`n"
        "`t`t`t        Type    = $([System.Char]39)Dword$([System.Char]39)`n"
        "`t`t`t        Value   = $([System.Char]39)0$([System.Char]39)`n"
        "`t`t`t        Force   = `$true`n"
        "`t`t`t        Verbose = `$true`n"
        "`t`t`t      }`n"
        "`t`t`t      New-ItemProperty @InputHT`n"
        "`t`t`t    }`n"
        "`t`t`t  `n"
        "`t`t`t    Set-ItemProperty -Path $([System.Char]39)Registry::HKEY_CURRENT_USER\Control Panel\Desktop$([System.Char]39) -Name $([System.Char]39)WallPaper$([System.Char]39) -Type $([System.Char]39)String$([System.Char]39) -Value `$LiteralPath -Force;`n"
        "`t`t`t  } else {`n"
        "`t`t`t    $([System.Char]34)Cannot use $([System.Char]39)`$LiteralPath$([System.Char]39) as a desktop wallpaper because that file does not exist.$([System.Char]34);`n"
        "`t`t`t  }`n"
        "`t`t`t}`n"
        "`t`t`tSet-FirstLogonWallpaperColor -HtmlColor $([System.Char]39)#0A0F0F$([System.Char]39);`n"
        "`t`t"
        #endregion
        { # SetWallpaper-FirstLogon.ps1 Plain-Text | Converted to ${File SetWallpaper-FirstLogon.ps1 Here-String} with 'ConvertTo-HereStringCompatible' | Mysteries of PInvoke |
          Add-Type -TypeDefinition '
            using System.Drawing;
            using System.Runtime.InteropServices;
            public static class WallpaperSetter {
              [DllImport("user32.dll")]
              private static extern bool SetSysColors(
                int cElements,
                int[] lpaElements,
                int[] lpaRgbValues
              );                                            
              [DllImport("user32.dll")]
              private static extern bool SystemParametersInfo(
                uint uiAction,
                uint uiParam,
                string pvParam,
                uint fWinIni
              );
              public static void SetDesktopBackground(Color color) {
                SystemParametersInfo(20, 0, "", 0);
                SetSysColors(1, new int[] { 1 }, new int[] { ColorTranslator.ToWin32(color) });
              }
              public static void SetDesktopImage(string file) {
                SystemParametersInfo(20, 0, file, 0);
              }
            }
          ' -ReferencedAssemblies 'System.Drawing';
          function Set-FirstLogonWallpaperColor {
            param(
              [string]
              $HtmlColor
            );

            $color = [System.Drawing.ColorTranslator]::FromHtml( $HtmlColor );
            [WallpaperSetter]::SetDesktopBackground( $color );

            # Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 1 -Force;
            $path = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer"
            $name = 'Wallpapers'
            $RegItem = try {
              Get-Item -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              New-Item -Path $path -Name $name -Force -Verbose
            }
            $path = "$path\$name"
            $name = 'BackgroundType'
            $RegItemProp = try {
              Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
            } catch {
              $InputHT = @{
                Path    = $path
                Name    = $name
                Type    = 'Dword'
                Value   = '1'
                Force   = $true
                Verbose = $true
              }
              New-ItemProperty @InputHT
            }
            
            Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value '' -Force;
            Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Colors' -Name 'Background' -Type 'String' -Value "$($color.R) $($color.G) $($color.B)" -Force;
          }
          function Set-FirstLogonWallpaperImage {
            param(
              [string]
              $LiteralPath
            );

            if( $LiteralPath | Test-Path ) {
              [WallpaperSetter]::SetDesktopImage( $LiteralPath );

              #Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers' -Name 'BackgroundType' -Type 'DWord' -Value 0 -Force;
              $path = "Registry::HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer"
              $name = 'Wallpapers'
              $RegItem = try {
                Get-Item -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                New-Item -Path $path -Name $name -Force -Verbose
              }
              $path = "$path\$name"
              $name = 'BackgroundType'
              $RegItemProp = try {
                Get-ItemProperty -Path $path -Name $name -ErrorAction 'Stop'
              } catch {
                $InputHT = @{
                  Path    = $path
                  Name    = $name
                  Type    = 'Dword'
                  Value   = '0'
                  Force   = $true
                  Verbose = $true
                }
                New-ItemProperty @InputHT
              }
            
              Set-ItemProperty -Path 'Registry::HKEY_CURRENT_USER\Control Panel\Desktop' -Name 'WallPaper' -Type 'String' -Value $LiteralPath -Force;
            } else {
              "Cannot use '$LiteralPath' as a desktop wallpaper because that file does not exist.";
            }
          }
          Set-FirstLogonWallpaperColor -HtmlColor '#0A0F0F';
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\SetWallpaper-FirstLogon.ps1')
          $XmlWriter.WriteString(${File SetWallpaper-FirstLogon.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
      #region | "New Directory for MOF Files.ps1" Here-String and XML Element |
      ${File New Directory for MOF Files.ps1 Here-String} = $(
        #region |  |

        #region |  |
        "`n"
        "`t`t`t& {`n"
        "`t`t`t  `$path = `$env:MOFs; `n"
        "`t`t`t  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
        "`t`t`t}`n"
        "`t`t"
        #endregion

        #endregion
        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          & {
            $path = $env:MOFs; 
            $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
          }
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\New Directory for MOF Files.ps1')
          $XmlWriter.WriteString(${File New Directory for MOF Files.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion



      ${File FirstLogon.ps1 Here-String} = $(
        #region |  |
        "`n"
        "`t`t`t`$FirstLogonScriptBlocks = `$(`n"
        if ( # Desktop Experience |
          -not (${Windows Server Image Index-XML} % 2)
        ) {
          "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\NTFS Reparse Points-Partial Removal.ps1$([System.Char]39)}`n"
          "`t`t`t  # Delete Windows.old with sdelete.exe |`n"
          "`t`t`t  # {`$path = $([System.Char]34)`$env:SystemDrive\Windows.old$([System.Char]34); if (Test-Path -Path `$path) {Remove-Item -Path `$path -Force -Recurse -Verbose}}`n"
          "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\Visual Studio Code Install.ps1$([System.Char]39)}`n"
          "`t`t`t  #{& $([System.Char]39)C:\Windows\Setup\Scripts\OneDrive Install.ps1$([System.Char]39)}`n"
          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\Multitasking Reduction-FirstLogon.ps1$([System.Char]39)}`n"
          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\SetColorTheme.ps1$([System.Char]39)}`n"
          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\SetWallpaper-FirstLogon.ps1$([System.Char]39)}`n"
          "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\HideTaskBar-FirstLogon.ps1$([System.Char]39)}`n"
        }
        "`t`t`t  {& $([System.Char]39)C:\Windows\Setup\Scripts\New Directory for MOF Files.ps1$([System.Char]39)}`n"
        "`t`t`t)`n"


        "`n"
        "`t`t`t& {`n"
        "`t`t`t  [System.Single] `$Complete = 0`n"
        "`t`t`t  [System.Single] `$Increment = 100 / `$FirstLogonScriptBlocks.Count`n"
        "`t`t`t  foreach (`$script in `$FirstLogonScriptBlocks) {`n"
        "`t`t`t    Write-Progress -Activity $([System.Char]39)Running scriptblocks in FirstLogon.ps1. Do not close this window.$([System.Char]39) -PercentComplete `$Complete`n"
        "`t`t`t    $([System.Char]34)*** Will now execute command `$([System.Char]171){0}`$([System.Char]187)$([System.Char]34) -f `$(`n"
        "`t`t`t      `$script.ToString().Trim() -replace $([System.Char]39)\s+$([System.Char]39), $([System.Char]39) $([System.Char]39) -replace $([System.Char]39)^(.{99})(.+)`$$([System.Char]39), $([System.Char]34)`$([System.Char]36)1`$([System.Char]2026)$([System.Char]34)`n"
        "`t`t`t    )`n"
        "`t`t`t    `$start = [System.DateTime]::Now`n"
        "`t`t`t    & `$script`n"
        "`t`t`t    $([System.Char]39)*** Finished executing command after {0:0} ms.$([System.Char]39) -f [System.DateTime]::Now.Subtract(`$start).TotalMilliseconds`n"
        "`t`t`t    `$Complete += `$Increment`n"
        "`t`t`t  }`n"
        "`t`t`t} *>&1 | Out-String -Width 1KB -Stream >> $([System.Char]34)`$env:UserProfile\FirstLogon.log$([System.Char]34) # $([System.Char]34)C:\Windows\Setup\Scripts\FirstLogon.log$([System.Char]34)`n"
        "`t`t"


        #endregion

        { # ConvertTo-HereStringCompatible -ExternalSpacesQuantity 8 |
          $FirstLogonScriptBlocks = $(
            #{& 'C:\Windows\Setup\Scripts\NTFS Reparse Points-Partial Removal.ps1'}
            # Delete Windows.old with sdelete.exe |
            # {$path = "$env:SystemDrive\Windows.old"; if (Test-Path -Path $path) {Remove-Item -Path $path -Force -Recurse -Verbose}}
            #{& 'C:\Windows\Setup\Scripts\Visual Studio Code Install.ps1'}
            #{& 'C:\Windows\Setup\Scripts\OneDrive Install.ps1'}
            {& 'C:\Windows\Setup\Scripts\Multitasking Reduction-FirstLogon.ps1'}
            {& 'C:\Windows\Setup\Scripts\SetColorTheme.ps1'}
            {& 'C:\Windows\Setup\Scripts\SetWallpaper-FirstLogon.ps1'}
            {& 'C:\Windows\Setup\Scripts\HideTaskBar-FirstLogon.ps1'}
            {& 'C:\Windows\Setup\Scripts\New Directory for MOF Files.ps1'}
          )

          & {
            [System.Single] $Complete = 0
            [System.Single] $Increment = 100 / $FirstLogonScriptBlocks.Count
            foreach ($script in $FirstLogonScriptBlocks) {
              Write-Progress -Activity 'Running scriptblocks in FirstLogon.ps1. Do not close this window.' -PercentComplete $Complete
              "*** Will now execute command $([System.Char]171){0}$([System.Char]187)" -f $(
                $script.ToString().Trim() -replace '\s+', ' ' -replace '^(.{99})(.+)$', "$([System.Char]36)1$([System.Char]2026)"
              )
              $start = [System.DateTime]::Now
              & $script
              '*** Finished executing command after {0:0} ms.' -f [System.DateTime]::Now.Subtract($start).TotalMilliseconds
              $Complete += $Increment
            }
          } *>&1 | Out-String -Width 1KB -Stream >> "$env:UserProfile\FirstLogon.log" # "C:\Windows\Setup\Scripts\FirstLogon.log"
        } | Out-Null
      ) -join ''

        $XmlWriter.WriteStartElement('File')
          $XmlWriter.WriteAttributeString('path','C:\Windows\Setup\Scripts\FirstLogon.ps1')
          $XmlWriter.WriteString(${File FirstLogon.ps1 Here-String})
        $XmlWriter.WriteEndElement()
      #endregion
    $XmlWriter.WriteEndElement()
    #endregion

    #region | offlineImage |
    $namespace = 'urn:schemas-microsoft-com:cpi'
    $XmlWriter.WriteStartElement('cpi','offlineImage',$namespace)
      $XmlWriter.WriteAttributeString('cpi','source',$null,${offlineImage cpi source})
    $XmlWriter.WriteEndElement()
    #endregion

    $XmlWriter.WriteEndElement()
  $XmlWriter.WriteEndDocument()
  $XmlWriter.Close()
  Remove-Variable -Name 'XmlWriter'
  Remove-Variable -Name 'XmlWriterSettings'
  #endregion

  #region | Set the (wcm:action="add") or (wcm:action="remove") attributes on the relevant elements | Loop through the 'Order' elements |
  $XmlDocument = [System.Xml.XmlDocument](Get-Content -Path $XmlFile.FullName -Raw)

  $InputHT = @{
    Xml       = $XmlDocument
    Namespace = @{un = 'urn:schemas-microsoft-com:unattend'}
    XPath     = "/un:unattend/un:settings[@pass='windowsPE']/un:component[@name='Microsoft-Windows-Setup']/un:RunSynchronous/un:RunSynchronousCommand"
  }
  ${RunSynchronousCommand Set} = Select-Xml @InputHT # | Select-Object -ExpandProperty 'Node'
  if ($null -ne ${RunSynchronousCommand Set}) {
    for ($i = 0; $i -lt ${RunSynchronousCommand Set}.Count; $i++) {
      [System.String]$OrderIndex = $i + 1
      ${RunSynchronousCommand} = ${RunSynchronousCommand Set}[$i] | Select-Object -ExpandProperty 'Node'
      ${RunSynchronousCommand}.SetAttribute('action', $wcmNamespaceUrl, 'add') | Out-Null
      ${RunSynchronousCommand}.Order = $OrderIndex
    }
    Remove-Variable -Name 'RunSynchronousCommand Set'
  }

  $InputHT = @{
    Xml       = $XmlDocument
    Namespace = @{un = 'urn:schemas-microsoft-com:unattend'}
    XPath     = "/un:unattend/un:settings[@pass='specialize']/un:component[@name='Microsoft-Windows-Deployment']/un:RunSynchronous/un:RunSynchronousCommand"
  }
  ${RunSynchronousCommand Set} = Select-Xml @InputHT # | Select-Object -ExpandProperty 'Node'
  if ($null -ne ${RunSynchronousCommand Set}) {
    for ($i = 0; $i -lt ${RunSynchronousCommand Set}.Count; $i++) {
      [System.String]$OrderIndex = $i + 1
      ${RunSynchronousCommand} = ${RunSynchronousCommand Set}[$i] | Select-Object -ExpandProperty 'Node'
      ${RunSynchronousCommand}.SetAttribute('action', $wcmNamespaceUrl, 'add') | Out-Null
      ${RunSynchronousCommand}.Order = $OrderIndex
    }
    Remove-Variable -Name 'RunSynchronousCommand Set'
  }

  $InputHT = @{
    Xml       = $XmlDocument
    Namespace = @{un = 'urn:schemas-microsoft-com:unattend'}
    XPath     = "/un:unattend/un:settings[@pass='oobeSystem']/un:component[@name='Microsoft-Windows-Shell-Setup']/un:FirstLogonCommands/un:SynchronousCommand"
  }
  ${SynchronousCommand Set} = Select-Xml @InputHT # | Select-Object -ExpandProperty 'Node'
  if ($null -ne ${SynchronousCommand Set}) {
    for ($i = 0; $i -lt ${SynchronousCommand Set}.Count; $i++) {
      [System.String]$OrderIndex = $i + 1
      ${SynchronousCommand} = ${SynchronousCommand Set}[$i] | Select-Object -ExpandProperty 'Node'
      ${SynchronousCommand}.SetAttribute('action', $wcmNamespaceUrl, 'add') | Out-Null
      ${SynchronousCommand}.Order = $OrderIndex
    }
    Remove-Variable -Name 'SynchronousCommand Set'
  }

  $InputHT = @{
    Xml       = $XmlDocument
    Namespace = @{un = 'urn:schemas-microsoft-com:unattend'}
    XPath     = '//un:LocalAccount'
  }
  ${LocalAccount Node} = (Select-Xml @InputHT).Node
  ${LocalAccount Node}.SetAttribute('action', $wcmNamespaceUrl, 'add') | Out-Null
  #endregion

  #region | Save unattend.xml/autounattend.xml file to local disk |
  $XmlDocument.ChildNodes[0].Encoding = $null

  if ( # DSC Authoring Station / primordial Unclustered Hyper-V Host |
    ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
      $_.Life          -eq $true            -and `
      $_.SuperEmpire   -eq 'Microsoft'      -and `
      $_.Empire        -eq 'PM'             -and `
      $_.SubEmpire     -eq 'Windows Server' -and `
      $_.SuperDominion -match '^Yes '       -and `
      $_.Dominion      -eq 'Hyper-V'        -and `
      $_.Kingdom       -eq 'Non-HA'         -and `
      $_.Species       -eq 'Primordial Hyper-V Host'
    }).NodeMgmtCname
  ) {
    # Delete Soon |
    # # Rename current autounattend.xml, if present |
    # if (Test-Path -Path "$red64\autounattend.xml") {
    #   Rename-Item -Path "$red64\autounattend.xml" -NewName "autounattend $(Call-DateVar).xml"
    # }
    # # Save XML file to bootable media
    # $XmlDocument.Save("$red64\autounattend.xml")
    # Delete Soon |

    # UPDATE: Rename (if already present on local disk) and save to local disk as well. Just be sure to sdelete.exe. 
    if (Test-Path -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml") {
      Rename-Item -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml" -NewName "unattend $(Call-DateVar).xml"
    }
    # save XML file to local file system
    $XmlDocument.Save("$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml")
  }

  if ( # a VM running Windows Server |
    ${Config Target Mgmt Cname} -in $ConfigurationData.AllNodes.Where({
      $_.Life          -eq $true       -and `
      $_.SuperEmpire   -eq 'Microsoft' -and `
      $_.Empire        -eq 'VM'        -and `
      $_.SubEmpire     -eq 'Windows Server'
    }).NodeMgmtCname
  ) {
    # Rename current unattend.xml, if present |
    if (Test-Path -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml") {
      Rename-Item -Path "$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml" -NewName "unattend $(Call-DateVar).xml"
    }
    # save XML file to local file system
    $XmlDocument.Save("$env:DSC_CFG_ROOT\Preboots\${Config Target Mgmt Cname}\unattend.xml")
  }
  #endregion

  #region | Remove $XmlFile from temp directory |
  Remove-Item -Path $XmlFile.FullName
  #endregion
}
#endregion
#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#


#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#
#region | Bootstrap_MOFs | Define MetaConfig.mof + Pending.mof for VMs |
#region | Set Dot-Sourced DSC Resource Instance File as Read/Write and Delete |
$Paths = $(
  #"${.s}\OS-level non-system disks_Destroy and Rebuild with System account.ps1"
  "${.s}\Network Refined v2-ALL Network Adapters with System account.ps1"
  "${.s}\DISABLED Local Accounts and Group Membership with System account.ps1"
)
$Paths | ForEach-Object -Process {if (Test-Path -Path $_) {Set-FileAsWriteReadAndDelete -Path $_}}
#endregion
#region | LCM_Meta_Config |
[System.Management.Automation.DscLocalConfigurationManagerAttribute()] Configuration $LCM_InstanceName { # LCM_Meta_Config
  Node $AllNodes.Where({
    $_.Life        -eq $true       -and `
    $_.SuperEmpire -eq 'Microsoft' -and `
    $_.Empire      -eq 'VM'
  }).NodeName {
    . "${.s}\IL-System\Local Configuration Manager-Settings MetaResource with System account.ps1"
  }
}
$lcmHT = @{ # $LCM_Meta_ConfigHT
  InstanceName      = $LCM_InstanceName # 'LCM_Meta_Config'
  OutputPath        = "$OutputFolder" # "$env:MOFs\Pendings"
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
#Invoke-Expression -Verbose:$true -Command "LCM_Meta_Config @LCM_Meta_ConfigHT"
Invoke-Expression -Verbose:$true -Command "$LCM_InstanceName @lcmHT"
#endregion
#region | PreConfigurations |
#region | "OS-level non-system disks_Destroy and Rebuild with System account.ps1" |
<#
  ${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\OS-level non-system disks with System account.ps1"
  ${Here-String} = ${Here-String Precursor} `
    -replace '\sAllocationUnitSize',' #AllocationUnitSize' `
    -replace '\sAllowDestructive',' #AllowDestructive' `
    -replace '\sClearDisk',' #ClearDisk' `
    -replace '\sDevDrive',' #DevDrive' `
    -replace '\sSize',' #Size'
  $path = "${.s}\OS-level non-system disks_Destroy and Rebuild with System account.ps1"
  Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
  Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
  Remove-Variable -Name 'Here-String Precursor','Here-String'
#>
#endregion
#region | "Network Refined v2-ALL Network Adapters with System account.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Network Refined v2 with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '#%_ANY_MediaType_%',''
$path = "${.s}\Network Refined v2-ALL Network Adapters with System account.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#region | "DISABLED Local Accounts and Group Membership with System account.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\sPassword',' #Password' `
  -replace '\[System\.Boolean\]\$\{Local User Account\}\.Disabled','[System.Boolean]$true' `
  -replace "^\$([System.Char]36){Local User Accounts}\s+=\s+\$([System.Char]36)Node\.$([System.Char]39)Local User Accounts$([System.Char]39)","`${Local User Accounts} = `$Node.$([System.Char]39)DISABLED Local User Accounts$([System.Char]39)"
$path = "${.s}\DISABLED Local Accounts and Group Membership with System account.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion
#endregion
#region | Configuration Instance 'Pending_Configuration' |
Configuration $InstanceName { # Pending_Configuration
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  Import-DSCResource -ModuleName 'DhcpServerDsc'                -ModuleVersion 4.0.1
  Import-DSCResource -ModuleName 'DnsServerDsc'                 -ModuleVersion 3.0.3
  Import-DscResource -ModuleName 'cDhcpServerDynamicUpdate'     -ModuleVersion 1.3
  #Import-DscResource -ModuleName 'WebAdministrationDsc'         -ModuleVersion 4.2.2
  #endregion
  #region | Servers |
  Node $AllNodes.Where({ # All Windows Server VMs | A |
    $_.Life          -eq       $true             -and `
    $_.SuperEmpire   -eq       'Microsoft'       -and `
    $_.Empire        -eq       'VM'              -and `
    $_.SubEmpire     -eq       'Windows Server'
  }).NodeName {
    . "${.s}\IL-System\Security Logging PowerShell 5.1-Base Instances with System account.ps1"
    . "${.s}\IL-System\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider with System account.ps1"
    . "${.s}\DISABLED Local Accounts and Group Membership with System account.ps1"
    . "${.s}\IL-System\Environment Variable Definitions with System account.ps1"
    . "${.s}\IL-System\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement) with System account.ps1"
    . "${.s}\IL-System\Reboot after ComputerName Update with System account.ps1"
    . "${.s}\IL-System\Directory Tree inside DSC_CFG_ROOT with System account.ps1"
    . "${.s}\IL-System\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings with System account.ps1"
    . "${.s}\IL-System\Time Zone via DSC + System Time via GPO with System account.ps1"
    . "${.s}\Network Refined v2-ALL Network Adapters with System account.ps1"
    . "${.s}\IL-System\Firewall-Allow Inbound HTTPS-secured WinRM with System account.ps1"
    . "${.s}\IL-System\UAC (User Account Control) on instances of Desktop Experience with System account.ps1"
    . "${.s}\IL-System\Power Plan on instances of Desktop Experience with System account.ps1"
    . "${.s}\IL-System\IE Enhanced Security Configuration on instances of Desktop Experience with System account.ps1"
    #. "${.s}\IL-System\Second-Hop PowerShell Remoting_CredSSP Client-TEMPORARY WORKAROUND UNTIL I FIGURE OUT CERT-BASED AUTH using New-SelfSignedCertificate.ps1"
  }
  Node $AllNodes.Where({ # pkiZero | CAPolicy.inf for Root CA | Must establish before installing Windows Features for ADCS |
    $_.Life          -eq       $true             -and `
    $_.SuperEmpire   -eq       'Microsoft'       -and `
    $_.Empire        -eq       'VM'              -and `
    $_.SubEmpire     -eq       'Windows Server'  -and `
    $_.SuperDominion -match    '^No'             -and `
    $_.Dominion      -eq       'PKI'             -and `
    $_.Kingdom       -eq       'CA Host'         -and `
    $_.Phyllum       -eq       'Standalone'      -and `
    $_.Class         -eq       'Root'
  }).NodeName {. "${.s}\IL-System\CAPolicy.inf File in WinDir of Classical Root CA with System account.ps1"}
  Node $AllNodes.Where({ # pkiGold | CAPolicy.inf for Policy CA1 | Must establish before installing Windows Features for ADCS |
    $_.Life          -eq       $false             -and `
    $_.SuperEmpire   -eq       'Microsoft'       -and `
    $_.Empire        -eq       'VM'              -and `
    $_.SubEmpire     -eq       'Windows Server'  -and `
    $_.SuperDominion -match    '^No'             -and `
    $_.Dominion      -eq       'PKI'             -and `
    $_.Kingdom       -eq       'CA Host'         -and `
    $_.Phyllum       -eq       'Standalone'      -and `
    $_.Class         -eq       'Policy'
  }).NodeName {. "${.s}\IL-System\CAPolicy.inf File in WinDir of Classical Policy CA Host with System account.ps1"}
  Node $AllNodes.Where({ # Any Windows Server VM that does NOT host a subordinate CA |
    $_.Life          -eq       $true             -and `
    $_.SuperEmpire   -eq       'Microsoft'       -and `
    $_.Empire        -eq       'VM'              -and `
    $_.SubEmpire     -eq       'Windows Server'  -and `
    $_.Class         -notmatch '^Policy$|^Issuing$'
  }).NodeName {. "${.s}\IL-System\Windows Features, Roles, and Role Services-! Blank DependsOn with System account.ps1"}
  Node $AllNodes.Where({ # All Windows Server VMs | D |
    $_.Life          -eq       $true                 -and `
    $_.SuperEmpire   -eq       'Microsoft'           -and `
    $_.Empire        -eq       'VM'                  -and `
    $_.SubEmpire     -eq       'Windows Server'
  }).NodeName {
    . "${.s}\IL-System\Pre-PKI Cert Imports with System account.ps1"
    . "${.s}\IL-System\Permissions Entries of WMI Namespaces on Remote Machines with System account.ps1"
    . "${.s}\IL-System\NVMe Native Support on Server 2025-Enable with System account.ps1"
  }
  Node $AllNodes.Where({ # All Windows Server VMs | Install latest version of PowerShell 7.6 to force Reboot |
    $_.Life          -eq       $true            -and `
    $_.SuperEmpire   -eq       'Microsoft'      -and `
    $_.Empire        -eq       'VM'             -and `
    $_.SubEmpire     -eq       'Windows Server'
  }).NodeName {. "${.s}\IL-System\PowerShell 7-Install 7.6.10 with System account.ps1"}
  Node $AllNodes.Where({ # Domain Controller / DNS Server |
    $_.Life          -eq       $false              -and `
    $_.SuperEmpire   -eq       'Microsoft'        -and `
    $_.Empire        -eq       'VM'               -and `
    $_.SubEmpire     -eq       'Windows Server'   -and `
    $_.SuperDominion -match    '^Yes'             -and `
    $_.Dominion      -eq       'Active Directory' -and `
    $_.Kingdom       -eq       'New AD Forest'
  }).NodeName {
    #. "${.s}\Side-channel Internet Access Step 1 with System account.ps1"
    # Develop during 02 Paleoarchean #. "${.s}\IL-System\DNS Mammoth with System account.ps1"
    # DNS Server-level Settings
    #. "${.s}\DNS Server-level Settings with System account.ps1"
    # File-backed DNS Zone that eventually becomes the AD-integrated DNS zone of our Active Directory root domain
    #. "${.s}\File-based DNS Zones + Settings with System account.ps1"
    # Populate CNAME resource record into that File-backed DNS Zone
    ##. "${.s}\DNS Resource Records-BACKUP000.ps1"
    #. "${.s}\DNS Resource Records with System account.ps1"
    # Extract ZIPs of backed-up GPOs if you can get multi-layered RAID volume $adVol established in Specialize configuration pass!!!
    #. "${.s}\Extract ZIPs of backed-up GPOs.ps1"
    # Accounts | Can we delete this?! 
    ##. "${.s}\New DISABLED Accounts on the system that eventually creates the AD Forest.ps1"
  }
  Node $AllNodes.Where({ # DHCP Server |
    $_.Life          -eq       $false             -and `
    $_.SuperEmpire   -eq       'Microsoft'       -and `
    $_.Empire        -eq       'VM'              -and `
    $_.SubEmpire     -eq       'Windows Server'  -and `
    $_.SuperDominion -match    '^Yes'            -and `
    $_.Dominion      -eq       'DHCP'            -and `
    $_.Species       -eq       'Unclustered DHCP Server'
  }).NodeName {
    # Develop during 02 Paleoarchean #. "${.s}\IL-System\DHCP-Local Groups.ps1" # Port2Class
    # Develop during 02 Paleoarchean #. "${.s}\IL-System\DHCP Scopes-Options-Excluded Ranges-Reservations with System account.ps1"
    # Develop during 02 Paleoarchean #. "${.s}\IL-System\DHCP Service Binding to Net IP Interface with System account.ps1"
  }
  #endregion
  #region | Windows 11 Clients |
  Node $AllNodes.Where({
    $_.Life          -eq $false              -and `
    $_.SuperEmpire   -eq 'Microsoft'        -and `
    $_.Empire        -eq 'VM'               -and `
    $_.SubEmpire     -eq 'Windows Client'   -and `
    $_.SuperDominion -match '^Yes'          -and `
    $_.Class         -eq 'Secured Terminal' -and `
    $_.Family        -eq $LabelGamma
  }).NodeName {
    . "${.s}\Security Logging PowerShell 5.1-Base Instances with System account.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider with System account.ps1"
    . "${.s}\Environment Variable Definitions with System account.ps1"
    . "${.s}\Network Connection Profiles with System account.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM with System account.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings with System account.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement) with System account.ps1"
    . "${.s}\Reboot after ComputerName Update with System account.ps1"
    . "${.s}\Early SMB Share with System account.ps1"
    . "${.s}\UAC-Windows 11 Enterprise PAW.ps1"
    . "${.s}\DISABLED Local Accounts and Group Membership with System account.ps1"
    . "${.s}\IL-System\Pre-PKI Cert Imports with System account.ps1"
    . "${.s}\RSAT Installation-Server Manager.ps1"
    . "${.s}\PowerShell 7-Install 7.5.10.ps1"
    . "${.s}\RSAT Installation-ActiveDirectory.DS-LDS.Tools.ps1"
  }
  #endregion
}
#endregion
#region | Compile |
$HT = @{ # $Pending_ConfigurationHT
  InstanceName      = $InstanceName # 'Pending_Configuration'
  OutputPath        = "$OutputFolder" # $LCM_Meta_ConfigHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
#Invoke-Expression -Verbose:$true -Command "Pending_Configuration @Pending_ConfigurationHT"
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) -BackgroundColor $(rBc)
#endregion
#region | Rename the .MOF files to reflect 'localhost' |
# Rename the .MOF files to reflect 'localhost' instead of that instance's %ComputerName%
# Move cert-related files to corresponding '\Preboots\'
$pCfgHT = @{
  Path             = "$OutputFolder" # $LCM_Meta_ConfigHT['OutputPath']
  Filter           = "*.meta.mof"
  PipelineVariable = 'file'
}
$TargetComputerNames = Get-ChildItem @pCfgHT | ForEach-Object -Process {
  $file.Name -match '^(?<Computer_Name>[a-z0-9-]+)\.meta\.mof$' | Out-Null
  [System.String]$Matches['Computer_Name']
} | Sort-Object
Get-ChildItem -Path "$env:Statics\CNs\* ComputerName.txt" | ForEach-Object -Process {
  $ComputerName = Get-Content -Path $_.FullName

  if ($TargetComputerNames -contains $ComputerName) {
    $_.Name -match '^(?<ComputerCNAME>[a-z0-9-]+) ComputerName\.txt$' | Out-Null

    $ComputerCNAME = [System.String]$Matches['ComputerCNAME']

    if (
      #Test-Path -Path "$env:MOFs\Pendings\$ComputerName.meta.mof"
      Test-Path -Path "$OutputFolder\$ComputerName.meta.mof"
    ) {
      #$path = "$env:MOFs\Pendings\$ComputerName.meta.mof"
      $path = "$OutputFolder\$ComputerName.meta.mof"
      Move-Item -Path $path -Destination "$env:DSC_CFG_ROOT\Preboots\$ComputerCNAME\localhost.meta.mof" -Force -Verbose
    }

    if (
      #Test-Path -Path "$env:MOFs\Pendings\$ComputerName.mof"
      Test-Path -Path "$OutputFolder\$ComputerName.mof"
    ) {
      #$path = "$env:MOFs\Pendings\$ComputerName.mof"
      $path = "$OutputFolder\$ComputerName.mof"
      Move-Item -Path $path -Destination "$env:DSC_CFG_ROOT\Preboots\$ComputerCNAME\localhost.mof" -Force -Verbose
    }
  }
}
#endregion
#endregion
#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion


#region | Configuration |
Configuration $InstanceName {
  #region | Import DSC Resources into the Configuration Document |
  Import-DscResource -ModuleName 'PSDesiredStateConfiguration'  -ModuleVersion 1.1
  Import-DscResource -ModuleName 'xPSDesiredStateConfiguration' -ModuleVersion 9.2.2
  Import-DscResource -ModuleName 'AdHocInstantAdcsDsc'          -ModuleVersion 0.4.0
  Import-DscResource -ModuleName 'ComputerManagementDsc'        -ModuleVersion 10.0.1
  Import-DscResource -ModuleName 'CertificateDsc'               -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'WSManDsc'                     -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'NetworkingDsc'                -ModuleVersion 9.1.1
  Import-DscResource -ModuleName 'xCIMSecurity'                 -ModuleVersion 1.0.0.1
  Import-DscResource -ModuleName 'StorageDsc'                   -ModuleVersion 6.1.0
  Import-DscResource -ModuleName 'xComputerManagement'          -ModuleVersion 4.1.0.0
  Import-DscResource -ModuleName 'xPendingReboot'               -ModuleVersion 0.4.0.0
  Import-DscResource -ModuleName 'HyperVDsc'                    -ModuleVersion 4.0.0
  Import-DscResource -ModuleName 'cHyper-V'                     -ModuleVersion 3.0.0.0
  #endregion
  Node $AllNodes.Where({
    $_.Life          -eq $true                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {
    #region | Always Mandatory |
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
    #endregion
    #region |  |
    . "${.s}\Enable BuiltIn Administrator on instances of Desktop Experience.ps1"
    . "${.s}\Environment Variable Definitions.ps1"
    . "${.s}\Directory Tree inside DSC_CFG_ROOT.ps1"
    . "${.s}\Preboots Directory Set on DSC Authoring Station.ps1"
    . "${.s}\One-time Write of VM Switch UUID.ps1"
    . "${.s}\One-time Selection of Mac Address Space (8 bits) and New Random %ComputerNames%.ps1"
    . "${.s}\File-based Predefined non-Random Variables.ps1"
    . "${.s}\WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings.ps1"
    . "${.s}\NVMe Native Support on Server 2025-Enable.ps1"
    . "${.s}\UAC (User Account Control) on instances of Desktop Experience.ps1"
    . "${.s}\Power Plan on instances of Desktop Experience.ps1"
    . "${.s}\Time Zone via DSC + System Time via GPO.ps1"
    . "${.s}\Execution Policy-Multiple Scopes.ps1"
    . "${.s}\Ransomware Deployment Protocol (RDP).ps1"
    . "${.s}\IE Enhanced Security Configuration on instances of Desktop Experience.ps1"
    . "${.s}\Catalog of pre-PKI X.509v3 Certificates.ps1"
    . "${.s}\One-time Write of VLAN Title and New Random VLAN ID.ps1"
    . "${.s}\MAC Address Set v3 on Unclustered Hyper-V Host.ps1"
    #. "${.s}\Immutable IPv4 Reservations.ps1" # ---> For the rare case when a predefined (non-random) IPv4 address is required, like a DNS Forwarder that's on a device not under DSC management.
    . "${.s}\Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2.ps1"
    . "${.s}\Firewall-Allow Inbound HTTPS-secured WinRM.ps1"
    . "${.s}\Permissions Entries of WMI Namespaces on Remote Machines.ps1"
    . "${.s}\Non-System .vhdx File-System Objects.ps1"
    . "${.s}\Windows Features, Roles, and Role Services-! Blank DependsOn.ps1"
    #endregion
    #region | This unusual order is INTENTIONAL |
    . "${.s}\Accumulated System VHDX Cascades.ps1"
    #. "${.s}\VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root.ps1" ---> Still need to implement. 
    . "${.s}\Network Refined v2-Motherboard-connected Network Adapters ONLY.ps1"
    . "${.s}\Virtual Switch Clade 00.ps1"
    . "${.s}\WinRM Part 2-HTTPS-Protected PowerShell Remoting.ps1"
    . "${.s}\Update %ComputerNam3% with the 'xComputer' DSC Resource (provided by xComputerManagement).ps1"
    . "${.s}\Reboot after ComputerName Update.ps1"
    #. "${.s}\Windows ADK 2026-09-Archive Extraction.ps1"
    . "${.s}\Windows ADK 2026-09-Offline Installation.ps1"
    . "${.s}\VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch.ps1"
    . "${.s}\Network Refined v2-Abstraction-based Network Adapters ONLY.ps1"
    . "${.s}\Hypervisor Config without Live Migration on UnClustered Hyper-V Host.ps1"
    #endregion
    #region | Hypervisor Config | Hyper-V VMs |
    #${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    ${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"

    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 3).ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {}
}
#endregion
#region | Compile-Sign-Publish-Enact |
#region | Compile |
${time_begin Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$HT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @HT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#region | Sign |
$CodeSigningCert = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = $CodeSigningCert
  FilePath        = $(
    $ComputerName = Get-Content -Path "$env:Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
$sig = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$false # 8m29s with verbose ACTIVE
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion








$ts = ${time_end Enact} - ${Begin ConfigurationData Confirmation}; Write-Host -Object "    $InstanceName $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)

# Get-Variable -Name 'Define ConfigurationData Variable Here-String Precursor' | Remove-Variable
# Get-Variable -Name 'Define ConfigurationData Variable Here-String' | Remove-Variable
# Get-Variable -Name 'Define ConfigurationData Variable' | Remove-Variable
# Get-Variable -Name 'ConfigurationData' | Remove-Variable