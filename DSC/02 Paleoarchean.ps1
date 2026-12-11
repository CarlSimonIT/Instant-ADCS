#Requires -Version 5.1
#Requires -PSEdition Desktop
#Requires -RunAsAdministrator

# powershell.exe -NoProfile -WindowStyle "Normal" -Command "`$ProjectTitle = Import-Clixml -Path $([System.Char]34)$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml$([System.Char]34); Set-Location -Path $env:DSC_CFG_ROOT\`$ProjectTitle; Get-Content -Raw -Path '.\02 Paleoarchean.ps1' | Invoke-Expression"

#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#
#region | Classes/Functions/Variables defined before launching a chronological unit |
Set-Location -Path \
$ProjectTitle = Import-Clixml -Path "$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml";
${.s} = "$env:DSC_CFG_ROOT\$ProjectTitle\Dot-Sourced Structural Data"
$__DirectoryForDscConfigs = Import-CliXml -Path "$env:DSC_CFG_ROOT\CliXmls\__DirectoryForDscConfigs.clixml"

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

$Host.PrivateData.DebugForegroundColor = $(rFc)
$Host.PrivateData.VerboseForegroundColor = $(rFc)
#endregion
#region | Trackers |
$InstanceIndex = '02'; $InstanceChrono = 'Paleoarchean'; $InstanceDesc = 'x'
#$InstanceDesc = 'XML Files and Bootstrap MOFs'
$InstanceName = 'x_' + $InstanceIndex + '_' + $InstanceChrono + '__' + $($InstanceDesc -replace '[^\w\.-]','_')
$InstanceFolderName = $InstanceIndex + ' ' + $InstanceChrono # + ' ' + $InstanceDesc
${DSC ReRun ID} = [System.String]::Format('{0:yyyy}-{0:MMdd}-{0:HH}{0:mm}-{0:ss}',[System.DateTime]::Now)

$Configuration_Document_Instance_Name = $InstanceName + '.' + ${DSC ReRun ID}
$LCM_InstanceName = 'LCM_' + $InstanceIndex + '_' + $InstanceChrono # + '__' + $($InstanceDesc -replace '[^\w\.-]','_') # $($InstanceDesc -replace '\W','_') 
$LCM_Configuration_Document_Instance_Name = "LCM_" + $Configuration_Document_Instance_Name

$path = "$MOFs\$InstanceFolderName"; 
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

# ${Define ConfigurationData Variable Here-String Precursor File Path} = $($parentFolder = [System.IO.DirectoryInfo](Resolve-Path -Path "${.s}\.." | Select-Object -ExpandProperty 'Path');"$parentFolder\Define ConfigurationData Variable Here-String File-System Object.ps1")
# ${Define ConfigurationData Variable Here-String Precursor} = Get-Content -Path ${Define ConfigurationData Variable Here-String Precursor File Path} -Raw
# ${Define ConfigurationData Variable Here-String} = ${Define ConfigurationData Variable Here-String Precursor} -replace '%_Configuration_Document_Instance_Name_%',$Configuration_Document_Instance_Name
# ${Define ConfigurationData Variable} = [ScriptBlock]::Create(${Define ConfigurationData Variable Here-String})
$rfc = $(rFc); $Cycle0Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle0End = [System.DateTime]::Now; Write-Host -Object "c0 $(($Cycle0End - $Cycle0Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
$rfc = $(rFc); $Cycle1Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle1End = [System.DateTime]::Now; Write-Host -Object "c1 $(($Cycle1End - $Cycle1Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
$rfc = $(rFc); $Cycle2Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle2End = [System.DateTime]::Now; Write-Host -Object "c2 $(($Cycle2End - $Cycle2Start).TotalSeconds.ToString('n3'))s $rfc" -ForegroundColor $rfc # -BackgroundColor $(rBc)
# $Cycle3Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle3End = [System.DateTime]::Now; Write-Host -Object "c3 $(($Cycle3End - $Cycle3Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle4Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle4End = [System.DateTime]::Now; Write-Host -Object "c4 $(($Cycle4End - $Cycle4Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle5Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle5End = [System.DateTime]::Now; Write-Host -Object "c5 $(($Cycle5End - $Cycle5Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle6Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle6End = [System.DateTime]::Now; Write-Host -Object "c6 $(($Cycle6End - $Cycle6Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle7Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle7End = [System.DateTime]::Now; Write-Host -Object "c7 $(($Cycle7End - $Cycle7Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle8Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle8End = [System.DateTime]::Now; Write-Host -Object "c8 $(($Cycle8End - $Cycle8Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
# $Cycle9Start = [System.DateTime]::Now; $ConfigurationData = & ${Define ConfigurationData Variable}; $Cycle9End = [System.DateTime]::Now; Write-Host -Object "c9 $(($Cycle9End - $Cycle9Start).TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
${Finish ConfigurationData Prep} = [System.DateTime]::Now
$ts = ${Finish ConfigurationData Prep} - ${Begin ConfigurationData Prep}
Write-Host -Object "  Time to define `$ConfigurationData ---> $($ts.TotalSeconds.ToString('n3'))s" -ForegroundColor $(rFc) # -BackgroundColor $(rBc)
Clear-Host
#endregion
#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#-~$~-#
# $ProjectTitle = Import-Clixml -Path "$env:DSC_CFG_ROOT\CliXmls\ProjectTitle.clixml";
# Import-Module "$env:DSC_CFG_ROOT\$ProjectTitle\A0\HereStringConversionModule.psm1"