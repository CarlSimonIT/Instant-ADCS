#Requires -Version 5.1
#Requires -PSEdition Desktop
#Requires -RunAsAdministrator

# powershell.exe -NoProfile -WindowStyle "Normal" -Command "`$ProjectTitle = Import-Clixml -Path $([System.Char]34)$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml$([System.Char]34); Set-Location -Path $env:DSC_CFG_ROOT\`$ProjectTitle; Get-Content -Raw -Path '.\02 Paleoarchean.ps1' | Invoke-Expression"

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

ipmo "$env:DSC_CFG_ROOT\$ProjectTitle\A0\ScriptToolingModule.psm1"
#endregion
#region | Set Dot-Sourced DSC Resource Instance File as Read/Write and Delete |
$Paths = $(
  "${.s}\Local Accounts and Group Membership.ps1"
)
$Paths | ForEach-Object -Process {if (Test-Path -Path $_) {Set-FileAsWriteReadAndDelete -Path $_}}
#endregion
#region | Trackers |
$InstanceIndex = '02'; $InstanceChrono = 'Paleoarchean';
$InstanceName = 'x_' + $InstanceIndex + '_' + $InstanceChrono
$InstanceFolderName = $InstanceIndex + ' ' + $InstanceChrono # + ' ' + $InstanceDesc
${DSC ReRun ID} = [System.String]::Format('{0:yyyy}-{0:MMdd}-{0:HH}{0:mm}-{0:ss}',[System.DateTime]::Now)

$Configuration_Document_Instance_Name = $InstanceName + '.' + ${DSC ReRun ID}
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
$rfc = $(rFc); $Cycle0Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle0End = [System.DateTime]::Now; Write-Host -Object "c0 $(($Cycle0End - $Cycle0Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
$rfc = $(rFc); $Cycle1Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle1End = [System.DateTime]::Now; Write-Host -Object "c1 $(($Cycle1End - $Cycle1Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
# What specifically is requiring a 3rd run? The 'Hyper-V Virtual Network Adapter Definitions'!
#$rfc = $(rFc); $Cycle2Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle2End = [System.DateTime]::Now; Write-Host -Object "c2 $(($Cycle2End - $Cycle2Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
${Finish ConfigurationData Prep} = [System.DateTime]::Now
$ts = ${Finish ConfigurationData Prep} - ${Begin ConfigurationData Prep}
Write-Host -Object "  Time to define `$ConfigurationData ---> $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
#endregion

#region | Wait for LCMs + Import Private Key |
#endregion

#region | Wait for Local Configuration Manager in each VM to complete multiple runs through pending.mof during spin-up |
${Newly Created VMs} = Get-VM | Where-Object -FilterScript {((Get-Date) - $_.CreationTime) -le (New-Timespan -Minutes 30)}
# Wait 60 sec per newly created VM. 
$WaitDuration = (60 * 1 * ${Newly Created VMs}.Count)
$TimeSpan = (New-TimeSpan -Seconds $WaitDuration)
Write-Host -Object "  `$WaitDuration = $WaitDuration seconds" -ForegroundColor $(rFc) -BackgroundColor $(rBc)
Write-Host -Object "Wait time = $($TimeSpan.Minutes)m$($TimeSpan.Seconds)s" -ForegroundColor $(rFc) -BackgroundColor $(rBc)
#$Duration = $EndTime - $StartTime
<#
  $ConfigTargetMgmtCname = ${AD Forest Creator Mgmt Cname}
  Verify-VMSpinUp -cname $ConfigTargetMgmtCname -un ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname))
  $ConfigTargetMgmtCname = ${DHCP Server 00 Mgmt Cname}
  Verify-VMSpinUp -cname $ConfigTargetMgmtCname -un ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname))
  $ConfigTargetMgmtCname = ${Root CA Server Mgmt Cname}
  Verify-VMSpinUp -cname $ConfigTargetMgmtCname -un ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname))
  $ConfigTargetMgmtCname = ${Policy CA1 Server Mgmt Cname}
  Verify-VMSpinUp -cname $ConfigTargetMgmtCname -un ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname))
  $ConfigTargetMgmtCname = ${Policy CA2 Server Mgmt Cname}
  Verify-VMSpinUp -cname $ConfigTargetMgmtCname -un ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname))
#>
Start-Sleep -Seconds $WaitDuration
#endregion

#region | PowerShell Remoting Sessions |
## Windows PowerShell Preference Variables:  start msedge.exe 'https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_preference_variables?view=powershell-5.1'
$ConfigTargetMgmtCname = ${AD Forest Creator Mgmt Cname}; 
${PowerShell Remoting session} = Remote-Connection -cname $ConfigTargetMgmtCname -cme ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname)) -Verbose; 
$MOFs = Invoke-Command -Session ${PowerShell Remoting session} -ScriptBlock {$env:MOFs}
Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\MOFs.clixml" -InputObject ($MOFs)

$ConfigTargetMgmtCname = ${DHCP Server 00 Mgmt Cname}; 
${PowerShell Remoting session} = Remote-Connection -cname $ConfigTargetMgmtCname -cme ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname)) -Verbose; 
$MOFs = Invoke-Command -Session ${PowerShell Remoting session} -ScriptBlock {$env:MOFs}
Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\MOFs.clixml" -InputObject ($MOFs)

$ConfigTargetMgmtCname = ${Root CA Server Mgmt Cname};
${PowerShell Remoting session} = Remote-Connection -cname $ConfigTargetMgmtCname -cme ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname)) -Verbose; 
$MOFs = Invoke-Command -Session ${PowerShell Remoting session} -ScriptBlock {$env:MOFs}
Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\MOFs.clixml" -InputObject ($MOFs)

$ConfigTargetMgmtCname = ${DSC WebServer Mgmt Cname};
${PowerShell Remoting session} = Remote-Connection -cname $ConfigTargetMgmtCname -cme ([QuickMgmtCnameConversion]::Un($ConfigTargetMgmtCname)) -Verbose; 
$MOFs = Invoke-Command -Session ${PowerShell Remoting session} -ScriptBlock {$env:MOFs}
Export-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\MOFs.clixml" -InputObject ($MOFs)
#endregion

#region | Securely installing these private key certificates is impossible with DSC. Chicken & Egg problem. |
$Sessions = Get-PSSession
for ($i = 0; $i -lt $Sessions.Count; $i++) { # Certs for password encryption in the MOF file |
  ${PowerShell Remoting session} = $Sessions[$i]
  $sess.Name -match '^(?<MgmtCname>\S+)\s(?<non_cname>.+)$' | Out-Null
  $ConfigTargetMgmtCname = $Matches['MgmtCname']
  $Target = "pre-PKI PFX Protection;EKU=Document Encryption;LCM Host=$([System.Char]39)$ConfigTargetMgmtCname$([System.Char]39)"
  $InputHT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
  $SecureString = Get-StoredCredential @InputHT | Select-Object -ExpandProperty 'Password'

  Invoke-Command -Session ${PowerShell Remoting session} { # Private Key of Document Encryption cert in Personal store is necessary to decrypt sensitive strings (e.g., passwords) in the MOF | Public Key is insufficient. Makes sense if you think about it for 5 seconds... |
    $InputHT = @{
      #FilePath          = "$using:CertFSOs\Encrypt Passwords in MOF for LCM on $using:ConfigTargetMgmtCname.pfx"
      FilePath          = "${env:Pre-PKI CertFSOs}\Encrypt Passwords in MOF for LCM on $using:ConfigTargetMgmtCname.pfx"
      CertStoreLocation = "Cert:\LocalMachine\My\"
      Password          = $using:SecureString
      Verbose           = $true
    }
    $cert = Import-PfxCertificate @InputHT
  }
}
#endregion

#region | LCM |
${time_begin LCM} = [System.DateTime]::Now
[System.Management.Automation.DscLocalConfigurationManagerAttribute()] Configuration $LCM_InstanceName {
  Node $AllNodes.Where({
    $_.Life        -eq $true       -and `
    $_.SuperEmpire -eq 'Microsoft'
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

(Get-Job).Where({$_.State -ne 'NotStarted'}) | Select-Object -Property 'Id','Name','State','Location','Command' | Format-Table -AutoSize
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Wait-Job | Out-Null
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Remove-Job

#region | Deliver and Enact meta.mof on ${DSC Authoring Station Mgmt Cname} |
Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $lcmHT['OutputPath'] -Force
#endregion
#region | Deliver and Enact meta.mof on ${AD Forest Creator Mgmt Cname} |
$ConfigTargetMgmtCname = ${AD Forest Creator Mgmt Cname}
$DSC_CFG_ROOT = Import-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\DSC_CFG_ROOT.clixml"
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
$VirtualMachineName = [QuickMgmtCnameConversion]::VM($ConfigTargetMgmtCname)
$RemotingSessionUserName = [QuickMgmtCnameConversion]::UN($ConfigTargetMgmtCname)
${%ComputerName%.meta.mof File} = Get-ChildItem -Path $lcmHT['OutputPath'] -Filter "$ComputerName.meta.mof"
${PowerShell Remoting Session Name} = "$ConfigTargetMgmtCname $RemotingSessionUserName (non-Domain) (vm)"
${PowerShell Remoting Session} = Get-PSSession | Where-Object -FilterScript {$_.Name -eq ${PowerShell Remoting Session Name}}
if ($null -ne ${PowerShell Remoting Session}) {
  ${%ComputerName%.meta.mof File}.FullName | Copy-Item -ToSession ${PowerShell Remoting Session} -Destination $lcmHT['OutputPath'] -Force
  $ConfigLcmHT = @{
    AsJob       = $true
    JobName     = "$ConfigTargetMgmtCname $LCM_InstanceName"
    Verbose     = $false
    Session     = ${PowerShell Remoting Session}
    ScriptBlock = {Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $using:lcmHT['OutputPath'] -Force -Verbose:$false}
  }
  Invoke-Command @ConfigLcmHT | Out-Null # Select-Object -Property 'Id','Name','Location','PSJobTypeName','State' | Format-Table -AutoSize
}
#endregion
#region | Deliver and Enact meta.mof on ${DHCP Server 00 Mgmt Cname} |
$ConfigTargetMgmtCname = ${DHCP Server 00 Mgmt Cname}
$DSC_CFG_ROOT = Import-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\DSC_CFG_ROOT.clixml"
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
$VirtualMachineName = [QuickMgmtCnameConversion]::VM($ConfigTargetMgmtCname)
$RemotingSessionUserName = [QuickMgmtCnameConversion]::UN($ConfigTargetMgmtCname)
${%ComputerName%.meta.mof File} = Get-ChildItem -Path $lcmHT['OutputPath'] -Filter "$ComputerName.meta.mof"
${PowerShell Remoting Session Name} = "$ConfigTargetMgmtCname $RemotingSessionUserName (non-Domain) (vm)"
${PowerShell Remoting Session} = Get-PSSession | Where-Object -FilterScript {$_.Name -eq ${PowerShell Remoting Session Name}}
if ($null -ne ${PowerShell Remoting Session}) {
  ${%ComputerName%.meta.mof File}.FullName | Copy-Item -ToSession ${PowerShell Remoting Session} -Destination $lcmHT['OutputPath'] -Force
  $ConfigLcmHT = @{
    AsJob       = $true
    JobName     = "$ConfigTargetMgmtCname $LCM_InstanceName"
    Verbose     = $false
    Session     = ${PowerShell Remoting Session}
    ScriptBlock = {Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $using:lcmHT['OutputPath'] -Force -Verbose:$false}
  }
  Invoke-Command @ConfigLcmHT | Out-Null # Select-Object -Property 'Id','Name','Location','PSJobTypeName','State' | Format-Table -AutoSize
}
#endregion
#region | Deliver and Enact meta.mof on ${Root CA Server Mgmt Cname} |
$ConfigTargetMgmtCname = ${Root CA Server Mgmt Cname}
$DSC_CFG_ROOT = Import-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\DSC_CFG_ROOT.clixml"
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
$VirtualMachineName = [QuickMgmtCnameConversion]::VM($ConfigTargetMgmtCname)
$RemotingSessionUserName = [QuickMgmtCnameConversion]::UN($ConfigTargetMgmtCname)
${%ComputerName%.meta.mof File} = Get-ChildItem -Path $lcmHT['OutputPath'] -Filter "$ComputerName.meta.mof"
${PowerShell Remoting Session Name} = "$ConfigTargetMgmtCname $RemotingSessionUserName (non-Domain) (vm)"
${PowerShell Remoting Session} = Get-PSSession | Where-Object -FilterScript {$_.Name -eq ${PowerShell Remoting Session Name}}
if ($null -ne ${PowerShell Remoting Session}) {
  ${%ComputerName%.meta.mof File}.FullName | Copy-Item -ToSession ${PowerShell Remoting Session} -Destination $lcmHT['OutputPath'] -Force
  $ConfigLcmHT = @{
    AsJob       = $true
    JobName     = "$ConfigTargetMgmtCname $LCM_InstanceName"
    Verbose     = $false
    Session     = ${PowerShell Remoting Session}
    ScriptBlock = {Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $using:lcmHT['OutputPath'] -Force -Verbose:$false}
  }
  Invoke-Command @ConfigLcmHT | Out-Null # Select-Object -Property 'Id','Name','Location','PSJobTypeName','State' | Format-Table -AutoSize
}
#endregion
#region | Deliver and Enact meta.mof on ${DSC WebServer Mgmt Cname} |
$ConfigTargetMgmtCname = ${DSC WebServer Mgmt Cname}
$DSC_CFG_ROOT = Import-CliXml -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname\CliXmls\DSC_CFG_ROOT.clixml"
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
$VirtualMachineName = [QuickMgmtCnameConversion]::VM($ConfigTargetMgmtCname)
$RemotingSessionUserName = [QuickMgmtCnameConversion]::UN($ConfigTargetMgmtCname)
${%ComputerName%.meta.mof File} = Get-ChildItem -Path $lcmHT['OutputPath'] -Filter "$ComputerName.meta.mof"
${PowerShell Remoting Session Name} = "$ConfigTargetMgmtCname $RemotingSessionUserName (non-Domain) (vm)"
${PowerShell Remoting Session} = Get-PSSession | Where-Object -FilterScript {$_.Name -eq ${PowerShell Remoting Session Name}}
if ($null -ne ${PowerShell Remoting Session}) {
  ${%ComputerName%.meta.mof File}.FullName | Copy-Item -ToSession ${PowerShell Remoting Session} -Destination $lcmHT['OutputPath'] -Force
  $ConfigLcmHT = @{
    AsJob       = $true
    JobName     = "$ConfigTargetMgmtCname $LCM_InstanceName"
    Verbose     = $false
    Session     = ${PowerShell Remoting Session}
    ScriptBlock = {Set-DscLocalConfigurationManager -ComputerName $env:ComputerName -Path $using:lcmHT['OutputPath'] -Force -Verbose:$false}
  }
  Invoke-Command @ConfigLcmHT | Out-Null # Select-Object -Property 'Id','Name','Location','PSJobTypeName','State' | Format-Table -AutoSize
}
#endregion

(Get-Job).Where({$_.State -ne 'NotStarted'}) | Select-Object -Property 'Id','Name','State','Location','Command' | Format-Table -AutoSize
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Wait-Job | Out-Null
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Remove-Job

${time_end LCM} = [System.DateTime]::Now
$ts = ${time_end LCM} - ${time_begin LCM}; Write-Host -Object "  LCM $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion

#region | PreConfigurations |
#region | "Local Accounts and Group Membership.ps1" |
${Here-String Precursor} = Get-Content -Path "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
${Here-String} = ${Here-String Precursor} `
  -replace '\s#PsDscRunAsCredential',' PsDscRunAsCredential' `
  -replace '\s#Credential',' Credential'
$path = "${.s}\Local Accounts and Group Membership.ps1"
Set-Content -Path $path -ErrorAction 'SilentlyContinue' -Value ${Here-String}
Set-ItemProperty -Path $path -Name 'IsReadOnly' -Value $true
Remove-Variable -Name 'Here-String Precursor','Here-String'
#endregion

#endregion





#region | Cleanup |
<# sdelete these items!! |
  'C:\Windows\Panther\unattend.xml';
  'C:\Windows\Panther\unattend-original.xml';
  'C:\Windows\Setup\Scripts\Wifi.xml';
#>
#endregion
#region | Wait4LCM + import private Key |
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
  Import-DSCResource -ModuleName 'DhcpServerDsc'                -ModuleVersion 4.0.1
  Import-DSCResource -ModuleName 'DnsServerDsc'                 -ModuleVersion 3.0.3
  Import-DscResource -ModuleName 'cDhcpServerDynamicUpdate'     -ModuleVersion 1.3
  Import-DscResource -ModuleName 'ActiveDirectoryCSDsc'         -ModuleVersion 5.1.0
  Import-DscResource -ModuleName 'ActiveDirectoryDsc'           -ModuleVersion 6.7.2
  #endregion

  Node $AllNodes.Where({ # All Windows Server VMs |
    $_.Life           -eq       $true            -and `
    $_.SuperEmpire    -eq       'Microsoft'      -and `
    $_.Empire         -match    'VM'             -and `
    $_.SubEmpire      -eq       'Windows Server'
  }).NodeName {
    . "${.s}\IL-System\Local Accounts and Group Membership with System account.ps1"
    . "${.s}\Security Logging PowerShell 5.1-Strict.ps1"
    . "${.s}\Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider.ps1"
  }
  
  
  #region | **ONLY** the DSC Authoring Station / Primordial Hyper-V Host **ONLY** |
  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
    $_.SuperEmpire   -eq 'Microsoft'          -and `
    $_.Empire        -eq 'PM'                 -and `
    $_.SubEmpire     -eq 'Windows Server'     -and `
    $_.SuperDominion -match '^Yes'            -and `
    $_.Dominion      -eq 'Hyper-V'            -and `
    $_.Kingdom       -eq 'Non-HA'             -and `
    $_.Species       -eq 'Primordial Hyper-V Host'
  }).NodeName {

  }
  #endregion
  #region | All Instances of Windows Server, but at different times |
  Node $AllNodes.Where({ # All Instances of Windows Server |
    $_.Life           -eq       $false            -and `
    $_.SuperEmpire    -eq       'Microsoft'      -and `
    $_.Empire         -match    'PM|VM'          -and `
    $_.SubEmpire      -eq       'Windows Server'
  }).NodeName {

  }
  #endregion

  Node $AllNodes.Where({
    $_.Life          -eq $false                -and `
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
    ${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Mgmt Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #endregion
    #region | Integrate if/when reboot of HvH becomes necessary |
    #. "${.s}\WinPE 2026-09-Archive Extraction.ps1"
    #. "${.s}\WinPE 2026-09-Offline Installation.ps1"
    #endregion
  }
  Node $AllNodes.Where({$_.Life -eq $false}).NodeName {}
}
#endregion

#region | Compile-Sign-Deliver-Publish-Cleanup-Enact |
#region | Compile the in-memory Configuration Document to produce the .MOF file-system object |
${time_begin Compile-Sign-Deliver-Publish-Cleanup-Enact} = [System.DateTime]::Now
$InputHT = @{
  InstanceName      = $InstanceName
  OutputPath        = $lcmHT['OutputPath']
  ConfigurationData = $ConfigurationData
  Verbose           = $true
}
${time_begin Compile} = [System.DateTime]::Now
Invoke-Expression -Verbose:$true -Command "$InstanceName @InputHT"
${time_end Compile} = [System.DateTime]::Now
$ts = ${time_end Compile} - ${time_begin Compile}; Write-Host -Object "  Compile $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc)
#endregion
#region | Sign the .MOF with the pre-PKI Global Code Signer |
# Digitally sign the .MOF with the code signing cert. Performed on the DSC Authoring Station. 
${pre-PKI Code Signing Certificate} = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {$_.FriendlyName -eq 'Pre-PKI Global Code Signer'}

(Get-Job).Where({$_.State -ne 'NotStarted'}) | Select-Object -Property 'Id','Name','State','Location','Command' | Format-Table -AutoSize
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Wait-Job | Out-Null
(Get-Job).Where({$_.State -ne 'NotStarted'}) | Remove-Job

#region | Digitally Sign the .MOF file for ${AD Forest Creator Mgmt Cname} with the pre-PKI Code Signing Certificate |
$ConfigTargetMgmtCname = ${AD Forest Creator Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
${.mof File Path} = Join-Path -Path ($lcmHT['OutputPath']) -ChildPath ("$ComputerName.mof")
${Is .mof File Present?} = Test-Path -Path ${.mof File Path}
if (${Is .mof File Present?}) {
  $InputHT = @{
    Certificate     = ${pre-PKI Code Signing Certificate}
    FilePath        = ${.mof File Path}
    IncludeChain    = 'All'
    Confirm         = $false
    HashAlgorithm   = ${Global CNG CHA}
    Verbose         = $false
  }
  ${Object Instance of type Signature} = Set-AuthenticodeSignature @InputHT
}
#endregion
#region | Digitally Sign the .MOF file for ${DHCP Server 00 Mgmt Cname} with the pre-PKI Code Signing Certificate |
$ConfigTargetMgmtCname = ${DHCP Server 00 Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
${.mof File Path} = Join-Path -Path ($lcmHT['OutputPath']) -ChildPath ("$ComputerName.mof")
${Is .mof File Present?} = Test-Path -Path ${.mof File Path}
if (${Is .mof File Present?}) {
  $InputHT = @{
    Certificate     = ${pre-PKI Code Signing Certificate}
    FilePath        = ${.mof File Path}
    IncludeChain    = 'All'
    Confirm         = $false
    HashAlgorithm   = ${Global CNG CHA}
    Verbose         = $false
  }
  ${Object Instance of type Signature} = Set-AuthenticodeSignature @InputHT
}
#endregion
#region | Digitally Sign the .MOF file for ${Root CA Server Mgmt Cname} with the pre-PKI Code Signing Certificate |
$ConfigTargetMgmtCname = ${Root CA Server Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
${.mof File Path} = Join-Path -Path ($lcmHT['OutputPath']) -ChildPath ("$ComputerName.mof")
${Is .mof File Present?} = Test-Path -Path ${.mof File Path}
if (${Is .mof File Present?}) {
  $InputHT = @{
    Certificate     = ${pre-PKI Code Signing Certificate}
    FilePath        = ${.mof File Path}
    IncludeChain    = 'All'
    Confirm         = $false
    HashAlgorithm   = ${Global CNG CHA}
    Verbose         = $false
  }
  ${Object Instance of type Signature} = Set-AuthenticodeSignature @InputHT
}
#endregion
#region | Digitally Sign the .MOF file for ${DSC WebServer Mgmt Cname} with the pre-PKI Code Signing Certificate |
$ConfigTargetMgmtCname = ${DSC WebServer Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
${.mof File Path} = Join-Path -Path ($lcmHT['OutputPath']) -ChildPath ("$ComputerName.mof")
${Is .mof File Present?} = Test-Path -Path ${.mof File Path}
if (${Is .mof File Present?}) {
  $InputHT = @{
    Certificate     = ${pre-PKI Code Signing Certificate}
    FilePath        = ${.mof File Path}
    IncludeChain    = 'All'
    Confirm         = $false
    HashAlgorithm   = ${Global CNG CHA}
    Verbose         = $false
  }
  ${Object Instance of type Signature} = Set-AuthenticodeSignature @InputHT
}
#endregion
#region | Digitally Sign the .MOF file for ${DSC Authoring Station Mgmt Cname} with the pre-PKI Code Signing Certificate |
$ConfigTargetMgmtCname = ${DSC Authoring Station Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
${.mof File Path} = Join-Path -Path ($lcmHT['OutputPath']) -ChildPath ("$ComputerName.mof")
${Is .mof File Present?} = Test-Path -Path ${.mof File Path}
if (${Is .mof File Present?}) {
  $InputHT = @{
    Certificate     = ${pre-PKI Code Signing Certificate}
    FilePath        = ${.mof File Path}
    IncludeChain    = 'All'
    Confirm         = $false
    HashAlgorithm   = ${Global CNG CHA}
    Verbose         = $false
  }
  ${Object Instance of type Signature} = Set-AuthenticodeSignature @InputHT
}
#endregion
#endregion
#region | Deliver the .MOF to the configuration target for enactment by the LCM on the remote machine |
#region | Deliver .MOF to ${AD Forest Creator Mgmt Cname} |
$ConfigTargetMgmtCname = ${AD Forest Creator Mgmt Cname}
$ComputerName = [QuickMgmtCnameConversion]::CN($ConfigTargetMgmtCname)
$VirtualMachineName = [QuickMgmtCnameConversion]::VM($ConfigTargetMgmtCname)
$RemotingSessionUserName = [QuickMgmtCnameConversion]::UN($ConfigTargetMgmtCname)
${.mof File} = Get-ChildItem -Path $lcmHT['OutputPath'] -Filter "$ComputerName.mof"
${PowerShell Remoting Session Name} = "$ConfigTargetMgmtCname $RemotingSessionUserName (non-Domain) (vm)"
${PowerShell Remoting Session} = Get-PSSession | Where-Object -FilterScript {$_.Name -eq ${PowerShell Remoting Session Name}}
if ($null -ne ${PowerShell Remoting Session}) {
  ${.mof File}.FullName | Copy-Item -ToSession ${PowerShell Remoting Session} -Destination $lcmHT['OutputPath'] -Force
}
#endregion


#region | Deliver .MOF to ${} |
#endregion
#endregion
#region | Publish (aka, "Stage") the .MOF to the Local Configuration Store |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Clean up remaining unpublished .MOF files |
#endregion
#region | Initiate an enactment of the Configuration by the Local Configuration Manager |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$true
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $($InstanceName): $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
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
  Import-DSCResource -ModuleName 'DhcpServerDsc'                -ModuleVersion 4.0.1
  Import-DSCResource -ModuleName 'DnsServerDsc'                 -ModuleVersion 3.0.3
  Import-DscResource -ModuleName 'cDhcpServerDynamicUpdate'     -ModuleVersion 1.3
  Import-DscResource -ModuleName 'ActiveDirectoryCSDsc'         -ModuleVersion 5.1.0
  Import-DscResource -ModuleName 'ActiveDirectoryDsc'           -ModuleVersion 6.7.2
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
    ${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DHCP Server 00 Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${DSC WebServer Mgmt Cname};     . "${.s}\Hyper-V VM + Components (Version 1).ps1"
    
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA1 Server Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Leaf CA1 Server Mgmt Cname};   . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Web PKI m0qap5 Cname};    . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
    #${Cname of Net IP Interface for Managing the VM} = ${Policy CA2 Server Mgmt Cname}; . "${.s}\Hyper-V VM + Components (Version 1).ps1" # . "${.s}\Bind Storage Controllers to New OFF Hyper-V VM.ps1"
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
  }).NodeName {
    #region |  |
    #endregion
  }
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
${pre-PKI Code Signing Certificate} = Get-ChildItem -Path 'Cert:\LocalMachine\My\' -Recurse | Where-Object -FilterScript {
  $_.FriendlyName -eq 'Pre-PKI Global Code Signer'
}
$HT = @{
  Certificate     = ${pre-PKI Code Signing Certificate}
  FilePath        = $(
    $ComputerName = Get-Content -Path "$Statics\CNs\${DSC Authoring Station Mgmt Cname} ComputerName.txt"
    $lcmHT['OutputPath'] + '\' + "$ComputerName.mof"
  )
  IncludeChain    = 'All'
  Confirm         = $false
  HashAlgorithm   = ${Global CNG CHA}
  Verbose         = $false
}
# Digitally sign the .MOF with the code signing cert | performed on the DSC Authoring Station |
${Object Instance of type Signature} = Set-AuthenticodeSignature @HT
#endregion
#region | Publish (aka, "Stage") |
# Stage the Configuration (i.e., convert the configuration into a Pending status): 
Publish-DscConfiguration -CN $env:ComputerName -Path $lcmHT['OutputPath'] -Force -Verbose:$true
#endregion
#region | Enact the Configuration |
$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
${time_begin Enact} = [System.DateTime]::Now
Start-DscConfiguration -UseExisting -Force -Wait:$true -Verbose:$true
${time_end Enact} = [System.DateTime]::Now
$ts = ${time_end Enact} - ${time_begin Enact}; Write-Host -Object "  Enact $($InstanceName): $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
${time_end Compile-Sign-Publish-Enact} = [System.DateTime]::Now
$ts = ${time_end Compile-Sign-Publish-Enact} - ${time_begin Compile-Sign-Publish-Enact}; Write-Host -Object "`tCompile-Sign-Publish-Enact $($ts.Minutes)m$($ts.Seconds)s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
#endregion
#endregion
































