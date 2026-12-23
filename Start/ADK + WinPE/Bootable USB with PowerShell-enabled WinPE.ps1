#Requires -Version 5.1
#Requires -PSEdition Desktop

param (
  ${WinPE Workspace Folder Name}
)

Set-StrictMode -Version 'Latest'

#region | Multi-script common variables |
${explorer.exe Owner} = Import-CliXml -Path "$PSScriptRoot\..\..\..\.CommonItems\explorer.exe Owner.clixml"
$ProjectTitle = Import-CliXml -Path "$PSScriptRoot\..\..\..\.CommonItems\ProjectTitle.clixml"
${WinPE Image Creation Parent Path} = "$PSScriptRoot\..\..\..\.CommonItems\WinPE"
${WinPE Image Creation Parent Folder} = try {
  Get-Item -Path ${WinPE Image Creation Parent Path} -ErrorAction 'Stop'
} catch {
  New-Item -Path ${WinPE Image Creation Parent Path} -ItemType 'Directory' -Force
}
#[System.Environment]::SetEnvironmentVariable('.CommonItems',"$PSScriptRoot\..\..\.CommonItems")
[System.Environment]::SetEnvironmentVariable(
  '.CommonItems',
  $(Resolve-Path -Path "$PSScriptRoot\..\..\..\.CommonItems" | Select-Object -ExpandProperty 'Path')
)

#${Cultures Defined} = Import-CliXml -Path "$PSScriptRoot\..\..\..\.CommonItems\Cultures Defined.clixml"
${Cultures Defined} = Import-CliXml -Path "${env:.CommonItems}\Cultures Defined.clixml"

# Import into memory the unique identifiers for the disk holding the external removable bootable media: 
. "$PSScriptRoot\..\..\output\$ProjectTitle\usbDscInstructions\$ProjectTitle\Base\5.1\External Bootable Media Drive Letters.ps1"

$__DirectoryForDscConfigs = Import-CliXml -Path "$PSScriptRoot\..\..\..\.CommonItems\__DirectoryForDscConfigs.clixml"
#endregion

#region | Write "${env:.CommonItems}\WinPE\startnet.cmd" to the file system of the technician PC |
${startnet.cmd File Contents} = $(

  #region |  |
  "`n"
  "wpeinit.exe`n"
  "powercfg.exe /SetActive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c`n"
  "`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\00-Confirm-Correct-Hardware.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\04v1-DiskPartClean.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\08v1-OsDiskPart1-FourPartitions.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\16v1-DismLoad-ApplyImage.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\20v1-MultiDrive-Prep.ps1$([System.Char]39)$([System.Char]34)`n"
  "powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\24v1-x2cCopyOps.ps1$([System.Char]39)$([System.Char]34)`n"
  "`n"
  "REM powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\04v2-DiskPartClean.ps1$([System.Char]39)$([System.Char]34)`n"
  "REM powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\08v2-OsDisk.ps1$([System.Char]39)$([System.Char]34)`n"
  "REM powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\16v2-DismLoad-ApplyImage.ps1$([System.Char]39)$([System.Char]34)`n"
  "REM powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)iex $([System.Char]39)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\24v2-x2cCopyOps.ps1$([System.Char]39)$([System.Char]34)`n"
  "`n"
  "REM powershell.exe -WindowStyle $([System.Char]34)Maximized$([System.Char]34) -Command $([System.Char]34)Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; iex $([System.Char]39)& X:\Scriptoids\28-Firmware-Level-Settings.ps1$([System.Char]39)$([System.Char]34)`n"
  "bcdedit.exe /set {default} device partition=D:`n"
  "wpeutil.exe reboot`n"
  "REM powershell.exe`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    wpeinit.exe
    powercfg.exe /SetActive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c

    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\00-Confirm-Correct-Hardware.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\04v1-DiskPartClean.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\08v1-OsDiskPart1-FourPartitions.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\16v1-DismLoad-ApplyImage.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\20v1-MultiDrive-Prep.ps1'"
    powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\24v1-x2cCopyOps.ps1'"

    REM powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\04v2-DiskPartClean.ps1'"
    REM powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\08v2-OsDisk.ps1'"
    REM powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\16v2-DismLoad-ApplyImage.ps1'"
    REM powershell.exe -WindowStyle "Maximized" -Command "iex 'Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; & X:\Scriptoids\24v2-x2cCopyOps.ps1'"

    REM powershell.exe -WindowStyle "Maximized" -Command "Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope Process; iex '& X:\Scriptoids\28-Firmware-Level-Settings.ps1'"
    bcdedit.exe /set {default} device partition=D:
    wpeutil.exe reboot
    REM powershell.exe
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${startnet.cmd File Path} = "${WinPE Image Creation Parent Folder}\startnet.cmd"
Set-Content -Path ${startnet.cmd File Path} -Value (${startnet.cmd File Contents})
#endregion

#region | Write "${env:.CommonItems}\WinPE\00-Confirm-Correct-Hardware.ps1" to the file system of the technician PC |
${00-Confirm-Correct-Hardware Command Here-String Precursor} = $(


  #region |  |
  "`n"
  "& {`n"
  "  Write-Host -Object $([System.Char]34)`n  Detecting value of BIOS serial number...$([System.Char]34)`n"
  "  `${EXPECTED BIOS SerialNo. of HvH} = Import-CliXml -Path $([System.Char]39)X:\Scriptoids\BIOS SerialNo. of HvH.clixml$([System.Char]39)`n"
  "  Write-Host -Object $([System.Char]34)`n  EXPECTED BIOS serial number = $([System.Char]39)`${EXPECTED BIOS SerialNo. of HvH}$([System.Char]39)$([System.Char]34)`n"
  "  `${DETECTED BIOS SerialNo. of HvH} = Get-CimInstance -ClassName $([System.Char]39)Win32_BIOS$([System.Char]39) | Select-Object -ExpandProperty $([System.Char]39)SerialNumber$([System.Char]39)`n"
  "  Write-Host -Object $([System.Char]34)`n  DETECTED BIOS serial number = $([System.Char]39)`${DETECTED BIOS SerialNo. of HvH}$([System.Char]39)$([System.Char]34)`n"
  "  `${DANGER-THIS IS THE WRONG MACHINE} = `$true`n"
  "  if (`${EXPECTED BIOS SerialNo. of HvH} -ne `${DETECTED BIOS SerialNo. of HvH}) {`n"
  "    Write-Host -Object $([System.Char]34)`n  WARNING!`n  Did you intend to install Windows Server on this machine?`n  Verify whether the deployment USB is connected to the correct computer.$([System.Char]34)`n"
  "    Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]34) -InputObject (`${DANGER-THIS IS THE WRONG MACHINE})`n"
  "    pause`n"
  "    Write-Host -Object $([System.Char]34)`n  Reattempt on the correct device.`n  Disconnect the 3 USB drives and press the ENTER key to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  } else {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = `$false`n"
  "    Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]34) -InputObject (`${DANGER-THIS IS THE WRONG MACHINE})`n"
  "  }`n"
  "  # Wait for the .clixml file to be written to the X: drive`n"
  "  while (`$true) {`n"
  "    `${Wait Duration Seconds} = 1`n"
  "    Write-Host -Object $([System.Char]34)Waiting `${Wait Duration Seconds} seconds before attempting to detect $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)$([System.Char]34)`n"
  "    Start-Sleep `${Wait Duration Seconds}`n"
  "    `${Is Signal File Present} = `$false`n"
  "    `${Is Signal File Present} = Test-Path -Path $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "    if (`${Is Signal File Present}) {`n"
  "      Write-Host -Object $([System.Char]34)Signal file detected.$([System.Char]34)`n"
  "      Start-Sleep `${Wait Duration Seconds}`n"
  "      break`n"
  "    }`n"
  "  }`n"
  "}`n"
  "`t`t"
  #endregion


  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      Write-Host -Object "`n  Detecting value of BIOS serial number..."
      ${EXPECTED BIOS SerialNo. of HvH} = Import-CliXml -Path 'X:\Scriptoids\BIOS SerialNo. of HvH.clixml'
      Write-Host -Object "`n  EXPECTED BIOS serial number = '${EXPECTED BIOS SerialNo. of HvH}'"
      ${DETECTED BIOS SerialNo. of HvH} = Get-CimInstance -ClassName 'Win32_BIOS' | Select-Object -ExpandProperty 'SerialNumber'
      Write-Host -Object "`n  DETECTED BIOS serial number = '${DETECTED BIOS SerialNo. of HvH}'"
      ${DANGER-THIS IS THE WRONG MACHINE} = $true
      if (${EXPECTED BIOS SerialNo. of HvH} -ne ${DETECTED BIOS SerialNo. of HvH}) {
        Write-Host -Object "`n  WARNING!`n  Did you intend to install Windows Server on this machine?`n  Verify whether the deployment USB is connected to the correct computer."
        Export-CliXml -Path "X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml" -InputObject (${DANGER-THIS IS THE WRONG MACHINE})
        pause
        Write-Host -Object "`n  Reattempt on the correct device.`n  Disconnect the 3 USB drives and press the ENTER key to execute 'Stop-Computer'."
        pause
        #~#Stop-Computer
      } else {
        ${DANGER-THIS IS THE WRONG MACHINE} = $false
        Export-CliXml -Path "X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml" -InputObject (${DANGER-THIS IS THE WRONG MACHINE})
      }
      # Wait for the .clixml file to be written to the X: drive
      while ($true) {
        ${Wait Duration Seconds} = 1
        Write-Host -Object "Waiting ${Wait Duration Seconds} seconds before attempting to detect 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'"
        Start-Sleep ${Wait Duration Seconds}
        ${Is Signal File Present} = $false
        ${Is Signal File Present} = Test-Path -Path 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
        if (${Is Signal File Present}) {
          Write-Host -Object "Signal file detected."
          Start-Sleep ${Wait Duration Seconds}
          break
        }
      }
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${00-Confirm-Correct-Hardware Command Here-String} = ${00-Confirm-Correct-Hardware Command Here-String Precursor}
${00-Confirm-Correct-Hardware Command} = [ScriptBlock]::Create(${00-Confirm-Correct-Hardware Command Here-String})
${00-Confirm-Correct-Hardware Script Path} = "${WinPE Image Creation Parent Folder}\00-Confirm-Correct-Hardware.ps1"
Set-Content -Path ${00-Confirm-Correct-Hardware Script Path} -Value (${00-Confirm-Correct-Hardware Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1" to the file system of the technician PC |
${02-MachineScopeExecPol-FwCheck-PreDiskOps Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  Write-Host -Object $([System.Char]34)Setting ExecutionPolicy to $([System.Char]39)RemoteSigned$([System.Char]39) for LocalMachine scope...$([System.Char]34)`n"
  "  Set-ExecutionPolicy -ExecutionPolicy $([System.Char]39)RemoteSigned$([System.Char]39) -Scope $([System.Char]39)LocalMachine$([System.Char]39) -Force`n"
  "  `n"
  "  # https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/boot-to-uefi-mode-or-legacy-bios-mode?view=windows-11#detect-if-winpe-is-booted-into-bios-or-uefi-mode`n"
  "  `$PEFirmwareType = Get-ItemProperty -Path $([System.Char]34)HKLM:\System\CurrentControlSet\Control$([System.Char]34) -Name $([System.Char]39)PEFirmwareType$([System.Char]39) | Select-Object -ExpandProperty $([System.Char]39)PEFirmwareType$([System.Char]39)      `n"
  "  Write-Host -Object $([System.Char]34)Return Code $([System.Char]39)0x2$([System.Char]39) means the instance of Windows PE was booted via the UEFI$([System.Char]34)`n"
  "  Write-Host -Object $([System.Char]34)PEFirmwareType = `$PEFirmwareType$([System.Char]34)`n"
  "`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  Get-VirtualDisk | Remove-VirtualDisk -Confirm:`$false -Verbose`n"
  "  Get-StoragePool | Where-Object -FilterScript {`$_.IsPrimordial -eq `$false} | Remove-StoragePool -Confirm:`$false -Verbose`n"
  "  Get-PhysicalDisk | Where-Object -FilterScript {`$_.BusType -match $([System.Char]39)SATA|NVMe$([System.Char]39)} | Reset-PhysicalDisk -Verbose`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      Write-Host -Object "Setting ExecutionPolicy to 'RemoteSigned' for LocalMachine scope..."
      Set-ExecutionPolicy -ExecutionPolicy 'RemoteSigned' -Scope 'LocalMachine' -Force
      
      # https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/boot-to-uefi-mode-or-legacy-bios-mode?view=windows-11#detect-if-winpe-is-booted-into-bios-or-uefi-mode
      $PEFirmwareType = Get-ItemProperty -Path "HKLM:\System\CurrentControlSet\Control" -Name 'PEFirmwareType' | Select-Object -ExpandProperty 'PEFirmwareType'      
      Write-Host -Object "Return Code '0x2' means the instance of Windows PE was booted via the UEFI"
      Write-Host -Object "PEFirmwareType = $PEFirmwareType"

      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      Get-VirtualDisk | Remove-VirtualDisk -Confirm:$false -Verbose
      Get-StoragePool | Where-Object -FilterScript {$_.IsPrimordial -eq $false} | Remove-StoragePool -Confirm:$false -Verbose
      Get-PhysicalDisk | Where-Object -FilterScript {$_.BusType -match 'SATA|NVMe'} | Reset-PhysicalDisk -Verbose
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${02-MachineScopeExecPol-FwCheck-PreDiskOps Command Here-String} = ${02-MachineScopeExecPol-FwCheck-PreDiskOps Command Here-String Precursor}
${02-MachineScopeExecPol-FwCheck-PreDiskOps Command} = [ScriptBlock]::Create(${02-MachineScopeExecPol-FwCheck-PreDiskOps Command Here-String})
${02-MachineScopeExecPol-FwCheck-PreDiskOps Script Path} = "${WinPE Image Creation Parent Folder}\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1"
Set-Content -Path ${02-MachineScopeExecPol-FwCheck-PreDiskOps Script Path} -Value (${02-MachineScopeExecPol-FwCheck-PreDiskOps Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\04v1-DiskPartClean.ps1" to the file system of the technician PC |
${04v1-DiskPartClean Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "`n"
  "  foreach (`${non-USB disk} in `${non-USB disks}) {`n"
  "    `${DiskPartClean Here-String Precursor} = $([System.Char]34)select disk %_DISK_NUMBER_%$([System.Char]34)`n"
  "    `${DiskPartClean Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "    `${DiskPartClean Here-String Precursor} += $([System.Char]34)clean$([System.Char]34)`n"
  "    `${DiskPartClean Here-String} = `${DiskPartClean Here-String Precursor} -replace $([System.Char]39)%_DISK_NUMBER_%$([System.Char]39),`${non-USB disk}.Number`n"
  "    `$ContentPath = $([System.Char]34)X:\Scriptoids\DiskPartClean`$(`${non-USB disk}.Number).txt$([System.Char]34)`n"
  "    Set-Content -Path `$ContentPath -Value (`${DiskPartClean Here-String})`n"
  "    `$ArgumentList = @(`n"
  "      $([System.Char]39)/s$([System.Char]39)`n"
  "      `$ContentPath`n"
  "    )`n"
  "    Start-Process diskpart.exe -ArgumentList `$ArgumentList # -NoNewWindow`n"
  "    `${Post-diskpart.exe Pause Seconds} = 5`n"
  "    Write-Host -Object $([System.Char]34)diskpart.exe completed for disk number `$(`${non-USB disk}.Number). Pausing for `${Post-diskpart.exe Pause Seconds} seconds...$([System.Char]34)`n"
  "    Start-Sleep `${Post-diskpart.exe Pause Seconds}`n"
  "  }`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force

      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }

      foreach (${non-USB disk} in ${non-USB disks}) {
        ${DiskPartClean Here-String Precursor} = "select disk %_DISK_NUMBER_%"
        ${DiskPartClean Here-String Precursor} += "`n"
        ${DiskPartClean Here-String Precursor} += "clean"
        ${DiskPartClean Here-String} = ${DiskPartClean Here-String Precursor} -replace '%_DISK_NUMBER_%',${non-USB disk}.Number
        $ContentPath = "X:\Scriptoids\DiskPartClean$(${non-USB disk}.Number).txt"
        Set-Content -Path $ContentPath -Value (${DiskPartClean Here-String})
        $ArgumentList = @(
          '/s'
          $ContentPath
        )
        Start-Process diskpart.exe -ArgumentList $ArgumentList # -NoNewWindow
        ${Post-diskpart.exe Pause Seconds} = 5
        Write-Host -Object "diskpart.exe completed for disk number $(${non-USB disk}.Number). Pausing for ${Post-diskpart.exe Pause Seconds} seconds..."
        Start-Sleep ${Post-diskpart.exe Pause Seconds}
      }
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${04v1-DiskPartClean Command Here-String} = ${04v1-DiskPartClean Command Here-String Precursor}
${04v1-DiskPartClean Command} = [ScriptBlock]::Create(${04v1-DiskPartClean Command Here-String})
${04v1-DiskPartClean Script Path} = "${WinPE Image Creation Parent Folder}\04v1-DiskPartClean.ps1"
Set-Content -Path ${04v1-DiskPartClean Script Path} -Value (${04v1-DiskPartClean Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\08v1-OsDiskPart1-FourPartitions.ps1" to the file system of the technician PC |
${08v1-OsDiskPart1-FourPartitions Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "`n"
  "  #region | Initialize All SATA/NVMe Disks |`n"
  "  `${Initialized non-USB Disk CIM Instances} = foreach (`${non-USB disk} in `${non-USB disks}) {`n"
  "    do {`n"
  "      try {`n"
  "        `$InputHT = @{`n"
  "          #UniqueId      = `${non-USB disk}.UniqueId`n"
  "          # Problems might arise when specifying disks by UniqueId. `n"
  "          # Possibly because the disk$([System.Char]39)s UniqueId changes after a clean ---> initialization`n"
  "          # Regardless of the underlying explanation, indicate a disk by disk Number attribute. `n"
  "          Number         = `${non-USB disk}.Number`n"
  "          PartitionStyle = $([System.Char]39)GPT$([System.Char]39)`n"
  "          Confirm        = `$false`n"
  "          Verbose        = `$true`n"
  "          #PassThru       = `$true`n"
  "          ErrorAction    = $([System.Char]39)Stop$([System.Char]39)`n"
  "          ErrorVariable  = $([System.Char]39)RedirectedErr0rs$([System.Char]39)`n"
  "        }`n"
  "        Initialize-Disk @InputHT`n"
  "      } `n"
  "      catch {`n"
  "        Write-Host -Object $([System.Char]34)Initialize-Disk for disk number `$(`${non-USB disk}.Number) failed. Reattempting DiskPart ---> clean$([System.Char]34)`n"
  "        `${DiskPartClean Here-String Precursor} = $([System.Char]34)select disk %_DISK_NUMBER_%$([System.Char]34)`n"
  "        `${DiskPartClean Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "        `${DiskPartClean Here-String Precursor} += $([System.Char]34)clean$([System.Char]34)`n"
  "        `${DiskPartClean Here-String} = `${DiskPartClean Here-String Precursor} -replace $([System.Char]39)%_DISK_NUMBER_%$([System.Char]39),`${non-USB disk}.Number`n"
  "        `$ContentPath = $([System.Char]34)X:\Scriptoids\DiskPartClean`$(`${non-USB disk}.Number).txt$([System.Char]34)`n"
  "        Set-Content -Path `$ContentPath -Value (`${DiskPartClean Here-String})`n"
  "        `$ArgumentList = @(`n"
  "          $([System.Char]39)/s$([System.Char]39)`n"
  "          `$ContentPath`n"
  "        )`n"
  "        Start-Process diskpart.exe -ArgumentList `$ArgumentList # -NoNewWindow`n"
  "`n"
  "        `${Post-diskpart.exe Pause Seconds} = 10`n"
  "        Write-Host -Object $([System.Char]34)Pausing for `${Post-diskpart.exe Pause Seconds} seconds.$([System.Char]34)`n"
  "        Start-Sleep `${Post-diskpart.exe Pause Seconds}`n"
  "      }`n"
  "    } while (`$RedirectedErr0rs.Count -ne 0)`n"
  "  }`n"
  "  #endregion`n"
  "`n"
  "  #region | OS Disk |`n"
  "  `${OS Disk CIM Instance} = `${non-USB disks}[0]`n"
  "  Set-Disk -Number `${OS Disk CIM Instance}.Number -PartitionStyle $([System.Char]39)GPT$([System.Char]39)`n"
  "  #region | EFI System Partition |`n"
  "  `${EFI System Partition OS Disk CIM Instance} = `${OS Disk CIM Instance} | New-Partition -GptType $([System.Char]39){c12a7328-f81f-11d2-ba4b-00a0c93ec93b}$([System.Char]39) -Size 628MB -AssignDriveLetter`n"
  "  # The entirety of the EFI System Partition must contain a FAT32-formatted volume:`n"
  "  #`$NewFileSystemLabel = $([System.Char]39)EFI_SP$([System.Char]39)`n"
  "  `$NewFileSystemLabel = $([System.Char]39)System$([System.Char]39)`n"
  "  #`${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Format-Volume -FileSystem $([System.Char]39)FAT32$([System.Char]39) -NewFileSystemLabel `$NewFileSystemLabel # -DriveLetter `${EFI System Partition OS Disk CIM Instance}.DriveLetter`n"
  "  `${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = `${EFI System Partition OS Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)FAT32$([System.Char]39) -NewFileSystemLabel `$NewFileSystemLabel # -DriveLetter `${EFI System Partition OS Disk CIM Instance}.DriveLetter`n"
  "  #`${EFI_SP Volume Letter} = `${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${FAT32 Volume on EFI System Partition OS Disk CIM Instance})`n"
  "  #endregion`n"
  "  #region | Microsoft Reserved Partition |`n"
  "  `${MS Reserved Partition OS Disk CIM Instance} = `${OS Disk CIM Instance} | New-Partition -GptType $([System.Char]39){e3c9e316-0b5c-4db8-817d-f92df00215ae}$([System.Char]39) -Size 20MB # -AssignDriveLetter`n"
  "  #endregion`n"
  "  #region | OS Partition |`n"
  "  `${OS Partition Size} = `${OS Disk CIM Instance}.Size - (`${EFI System Partition OS Disk CIM Instance}.Size + `${MS Reserved Partition OS Disk CIM Instance}.Size + 888MB)`n"
  "  `${OS Partition OS Disk CIM Instance} = `${OS Disk CIM Instance} | New-Partition -GptType $([System.Char]39){ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}$([System.Char]39) -Size (`${OS Partition Size}) -AssignDriveLetter   # -UseMaximumSize`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Partition OS Disk CIM Instance})`n"
  "  `${OS Volume OS Partition OS Disk CIM Instance} = `${OS Partition OS Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel $([System.Char]39)LocalOS$([System.Char]39)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Volume OS Partition OS Disk CIM Instance})`n"
  "  #endregion`n"
  "  #region | Recovery Partition |`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Disk CIM Instance})`n"
  "  `${Recovery Partition OS Disk CIM Instance} = `${OS Disk CIM Instance} | New-Partition -GptType $([System.Char]39){de94bba4-06d1-4d40-a16a-bfd50179d6ac}$([System.Char]39) -UseMaximumSize`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Recovery Partition OS Disk CIM Instance})`n"
  "  `${Recovery Volume OS Disk CIM Instance} = `${Recovery Partition OS Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel $([System.Char]39)Recovery$([System.Char]39)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Recovery Volume OS Disk CIM Instance})`n"
  "  #endregion`n"
  "  #endregion`n"
  "  # Values of Disk/Partition/Volume attributes seem to change whenever operations are performed on `n"
  "  # storage-related objects (which makes sense), so do not rely on .clixml files of exported CIM instances`n"
  "  # of Disk/Partition/Volume objects unless the .clixml was created within the script.`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }

      #region | Initialize All SATA/NVMe Disks |
      ${Initialized non-USB Disk CIM Instances} = foreach (${non-USB disk} in ${non-USB disks}) {
        do {
          try {
            $InputHT = @{
              #UniqueId      = ${non-USB disk}.UniqueId
              # Problems might arise when specifying disks by UniqueId. 
              # Possibly because the disk's UniqueId changes after a clean ---> initialization
              # Regardless of the underlying explanation, indicate a disk by disk Number attribute. 
              Number         = ${non-USB disk}.Number
              PartitionStyle = 'GPT'
              Confirm        = $false
              Verbose        = $true
              #PassThru       = $true
              ErrorAction    = 'Stop'
              ErrorVariable  = 'RedirectedErr0rs'
            }
            Initialize-Disk @InputHT
          } 
          catch {
            Write-Host -Object "Initialize-Disk for disk number $(${non-USB disk}.Number) failed. Reattempting DiskPart ---> clean"
            ${DiskPartClean Here-String Precursor} = "select disk %_DISK_NUMBER_%"
            ${DiskPartClean Here-String Precursor} += "`n"
            ${DiskPartClean Here-String Precursor} += "clean"
            ${DiskPartClean Here-String} = ${DiskPartClean Here-String Precursor} -replace '%_DISK_NUMBER_%',${non-USB disk}.Number
            $ContentPath = "X:\Scriptoids\DiskPartClean$(${non-USB disk}.Number).txt"
            Set-Content -Path $ContentPath -Value (${DiskPartClean Here-String})
            $ArgumentList = @(
              '/s'
              $ContentPath
            )
            Start-Process diskpart.exe -ArgumentList $ArgumentList # -NoNewWindow

            ${Post-diskpart.exe Pause Seconds} = 10
            Write-Host -Object "Pausing for ${Post-diskpart.exe Pause Seconds} seconds."
            Start-Sleep ${Post-diskpart.exe Pause Seconds}
          }
        } while ($RedirectedErr0rs.Count -ne 0)
      }
      #endregion

      #region | OS Disk |
      ${OS Disk CIM Instance} = ${non-USB disks}[0]
      Set-Disk -Number ${OS Disk CIM Instance}.Number -PartitionStyle 'GPT'
      #region | EFI System Partition |
      ${EFI System Partition OS Disk CIM Instance} = ${OS Disk CIM Instance} | New-Partition -GptType '{c12a7328-f81f-11d2-ba4b-00a0c93ec93b}' -Size 628MB -AssignDriveLetter
      # The entirety of the EFI System Partition must contain a FAT32-formatted volume:
      #$NewFileSystemLabel = 'EFI_SP'
      $NewFileSystemLabel = 'System'
      #${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Format-Volume -FileSystem 'FAT32' -NewFileSystemLabel $NewFileSystemLabel # -DriveLetter ${EFI System Partition OS Disk CIM Instance}.DriveLetter
      ${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = ${EFI System Partition OS Disk CIM Instance} | Format-Volume -FileSystem 'FAT32' -NewFileSystemLabel $NewFileSystemLabel # -DriveLetter ${EFI System Partition OS Disk CIM Instance}.DriveLetter
      #${EFI_SP Volume Letter} = ${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + ':'
      Export-CliXml -Path "X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml" -InputObject (${FAT32 Volume on EFI System Partition OS Disk CIM Instance})
      #endregion
      #region | Microsoft Reserved Partition |
      ${MS Reserved Partition OS Disk CIM Instance} = ${OS Disk CIM Instance} | New-Partition -GptType '{e3c9e316-0b5c-4db8-817d-f92df00215ae}' -Size 20MB # -AssignDriveLetter
      #endregion
      #region | OS Partition |
      ${OS Partition Size} = ${OS Disk CIM Instance}.Size - (${EFI System Partition OS Disk CIM Instance}.Size + ${MS Reserved Partition OS Disk CIM Instance}.Size + 888MB)
      ${OS Partition OS Disk CIM Instance} = ${OS Disk CIM Instance} | New-Partition -GptType '{ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}' -Size (${OS Partition Size}) -AssignDriveLetter   # -UseMaximumSize
      Export-CliXml -Path "X:\Scriptoids\OS Partition OS Disk CIM Instance.clixml" -InputObject (${OS Partition OS Disk CIM Instance})
      ${OS Volume OS Partition OS Disk CIM Instance} = ${OS Partition OS Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel 'LocalOS'
      Export-CliXml -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml" -InputObject (${OS Volume OS Partition OS Disk CIM Instance})
      #endregion
      #region | Recovery Partition |
      Export-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml" -InputObject (${OS Disk CIM Instance})
      ${Recovery Partition OS Disk CIM Instance} = ${OS Disk CIM Instance} | New-Partition -GptType '{de94bba4-06d1-4d40-a16a-bfd50179d6ac}' -UseMaximumSize
      Export-CliXml -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml" -InputObject (${Recovery Partition OS Disk CIM Instance})
      ${Recovery Volume OS Disk CIM Instance} = ${Recovery Partition OS Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel 'Recovery'
      Export-CliXml -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml" -InputObject (${Recovery Volume OS Disk CIM Instance})
      #endregion
      #endregion
      # Values of Disk/Partition/Volume attributes seem to change whenever operations are performed on 
      # storage-related objects (which makes sense), so do not rely on .clixml files of exported CIM instances
      # of Disk/Partition/Volume objects unless the .clixml was created within the script.
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${08v1-OsDiskPart1-FourPartitions Command Here-String} = ${08v1-OsDiskPart1-FourPartitions Command Here-String Precursor}
${08v1-OsDiskPart1-FourPartitions Command} = [ScriptBlock]::Create(${08v1-OsDiskPart1-FourPartitions Command Here-String})
${08v1-OsDiskPart1-FourPartitions Script Path} = "${WinPE Image Creation Parent Folder}\08v1-OsDiskPart1-FourPartitions.ps1"
Set-Content -Path ${08v1-OsDiskPart1-FourPartitions Script Path} -Value (${08v1-OsDiskPart1-FourPartitions Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1" to the file system of the technician PC |
${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34) -InputObject (`${non-USB disks})`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region |  |`n"
  "  `${OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} = $([System.Char]34)select disk %_DISK_NUMBER_%$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)select partition %_PARTITION_NUMBER_%$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)gpt attributes=0x8000000000000001$([System.Char]34)`n"
  "`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String} = `${Apply GPT Attributes to Recovery Partition Here-String Precursor} $([System.Char]96)`n"
  "    -replace $([System.Char]39)%_DISK_NUMBER_%$([System.Char]39),`${OS Disk CIM Instance}.Number $([System.Char]96)`n"
  "    -replace $([System.Char]39)%_PARTITION_NUMBER_%$([System.Char]39),`${Recovery Partition OS Disk CIM Instance}.PartitionNumber`n"
  "  `$ContentPath = $([System.Char]34)X:\Scriptoids\ApplyGptAttributesToRecoveryPartition.txt$([System.Char]34)`n"
  "  Set-Content -Path `$ContentPath -Value (`${Apply GPT Attributes to Recovery Partition Here-String})`n"
  "  `$ArgumentList = @(`n"
  "    $([System.Char]39)/s$([System.Char]39)`n"
  "    `$ContentPath`n"
  "  )`n"
  "  Start-Process diskpart.exe -ArgumentList `$ArgumentList -NoNewWindow`n"
  "  #     $([System.Char]34)echo CREATE PARTITION PRIMARY$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo FORMAT QUICK FS=NTFS LABEL=`$([System.Char]34)Recovery`$([System.Char]34)$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo SET ID=`$([System.Char]34)DE94BBA4-06D1-4D40-A16A-BFD50179D6AC`$([System.Char]34)$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo GPT ATTRIBUTES=0x8000000000000001$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }
      Export-CliXml -Path "X:\Scriptoids\non-USB disks.clixml" -InputObject (${non-USB disks})
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region |  |
      ${OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml"
      ${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml"
      ${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml"

      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} = "select disk %_DISK_NUMBER_%"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "`n"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "select partition %_PARTITION_NUMBER_%"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "`n"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "gpt attributes=0x8000000000000001"

      ${Apply GPT Attributes to Recovery Partition Here-String} = ${Apply GPT Attributes to Recovery Partition Here-String Precursor} `
        -replace '%_DISK_NUMBER_%',${OS Disk CIM Instance}.Number `
        -replace '%_PARTITION_NUMBER_%',${Recovery Partition OS Disk CIM Instance}.PartitionNumber
      $ContentPath = "X:\Scriptoids\ApplyGptAttributesToRecoveryPartition.txt"
      Set-Content -Path $ContentPath -Value (${Apply GPT Attributes to Recovery Partition Here-String})
      $ArgumentList = @(
        '/s'
        $ContentPath
      )
      Start-Process diskpart.exe -ArgumentList $ArgumentList -NoNewWindow
      #     "echo CREATE PARTITION PRIMARY"
      #     "&echo FORMAT QUICK FS=NTFS LABEL=$([System.Char]34)Recovery$([System.Char]34)"
      #     "&echo SET ID=$([System.Char]34)DE94BBA4-06D1-4D40-A16A-BFD50179D6AC$([System.Char]34)"
      #     "&echo GPT ATTRIBUTES=0x8000000000000001"
      Remove-Item -Path "X:\Scriptoids\non-USB disks.clixml"
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command Here-String} = ${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command Here-String Precursor}
${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command} = [ScriptBlock]::Create(${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command Here-String})
${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Script Path} = "${WinPE Image Creation Parent Folder}\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1"
Set-Content -Path ${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Script Path} -Value (${12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\16v1-DismLoad-ApplyImage.ps1" to the file system of the technician PC |
${16v1-DismLoad-ApplyImage Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34) -InputObject (`${non-USB disks})`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region | Precursor Variable Series I |`n"
  "  `${Pattern UniqueId Raw} = $([System.Char]39)^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?`$$([System.Char]39)`n"
  "`n"
  "  # Yes, we need these underscores left of $([System.Char]39)FriendlyName$([System.Char]39), $([System.Char]39)SerialNumber$([System.Char]39), and $([System.Char]39)UniqueId Raw$([System.Char]39) in the variable name`n"
  "  `${usbDeployOS_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDeployOS_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "`n"
  "  `$usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDeployOS_FriendlyName}                                             -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(`${usbDeployOS_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDeployOS_SerialNumber}`n"
  "  }`n"
  "`n"
  "  if (`$null -ne `$usbDeployOSDisk) {`n"
  "    `${Volume DriveLetters Precursor} = Get-Partition -DiskNumber `$usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    foreach (`${Volume DriveLetter Precursor} in `${Volume DriveLetters Precursor}) {`n"
  "      `${Volume DriveLetter} = [System.String]`${Volume DriveLetter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "      `$IsWindowsOS = Test-Path -Path $([System.Char]34)`${Volume DriveLetter}\setup.exe$([System.Char]34)`n"
  "      if (`$IsWindowsOS) {`n"
  "        `$usbDeployOS = `${Volume DriveLetter}`n"
  "      }`n"
  "    }`n"
  "  }`n"
  "`n"
  "  `${usbImagesApps_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbImagesApps_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbImagesApps_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbImagesApps_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbImagesApps_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbImagesApps = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${usbDscInstructions_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDscInstructions_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDscInstructions_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbDscInstructions_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDscInstructions_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbDscInstructions = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "`n"
  "  `${LocalOS Volume Letter} = [System.String]`${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  `${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${EFI System Partition Volume Letter} = [System.String]`${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `$__DirectoryForDscConfigs = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\__DirectoryForDscConfigs.clixml$([System.Char]34)`n"
  "  `$ProjectTitle = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\ProjectTitle.clixml$([System.Char]34)`n"
  "  `${non-USB disks} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  #region | Activate New Version of DISM |`n"
  "  . $([System.Char]39)X:\DISM\WimMountAdkSetupAmd64.exe$([System.Char]39) /Install /q`n"
  "  #endregion`n"
  "  #region | Apply ImageIndex 4 |`n"
  "  #. $([System.Char]39)X:\DISM\dism.exe$([System.Char]39) /Apply-Image /ImageFile:$([System.Char]34)`$usbDeployOS\sources\install.wim$([System.Char]34) /Index:2 /ApplyDir:`${LocalOS Volume Letter} /CheckIntegrity /Verify`n"
  "  . $([System.Char]39)X:\DISM\dism.exe$([System.Char]39) /Apply-Image /ImageFile:$([System.Char]34)`$usbDeployOS\sources\install.wim$([System.Char]34) /Index:4 /ApplyDir:`${LocalOS Volume Letter} /Compact`n"
  "  #endregion`n"
  "  #region | Make the EFI System Partition (the EFS) bootable |`n"
  "  . $([System.Char]39)X:\Windows\System32\bcdboot.exe$([System.Char]39) $([System.Char]34)`${LocalOS Volume Letter}\Windows$([System.Char]34) /l $([System.Char]34)en-us$([System.Char]34) /s $([System.Char]34)`${EFI System Partition Volume Letter}$([System.Char]34) /f $([System.Char]34)UEFI$([System.Char]34)`n"
  "  #endregion`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34)`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }
      Export-CliXml -Path "X:\Scriptoids\non-USB disks.clixml" -InputObject (${non-USB disks})
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region | Precursor Variable Series I |
      ${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'

      # Yes, we need these underscores left of 'FriendlyName', 'SerialNumber', and 'UniqueId Raw' in the variable name
      ${usbDeployOS_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS FriendlyName.clixml') -replace "'",""
      ${usbDeployOS_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS SerialNumber.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS UniqueId Raw.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDeployOS_UniqueId} = $Matches['Unique_ID']

      $usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDeployOS_FriendlyName}                                             -and `
        $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDeployOS_SerialNumber}
      }

      if ($null -ne $usbDeployOSDisk) {
        ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber $usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
        foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
          ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
          $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
          if ($IsWindowsOS) {
            $usbDeployOS = ${Volume DriveLetter}
          }
        }
      }

      ${usbImagesApps_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps FriendlyName.clixml') -replace "'",""
      ${usbImagesApps_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps SerialNumber.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps UniqueId Raw.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbImagesApps_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${usbDscInstructions_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions FriendlyName.clixml') -replace "'",""
      ${usbDscInstructions_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions SerialNumber.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDscInstructions_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDscInstructions_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbDscInstructions_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDscInstructions_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbDscInstructions = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml"
      ${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml"
      ${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml"
      ${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml"

      ${LocalOS Volume Letter} = [System.String]${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + ':'
      ${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml"
      ${EFI System Partition Volume Letter} = [System.String]${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + ':'

      $__DirectoryForDscConfigs = Import-CliXml -Path "X:\Scriptoids\__DirectoryForDscConfigs.clixml"
      $ProjectTitle = Import-CliXml -Path "X:\Scriptoids\ProjectTitle.clixml"
      ${non-USB disks} = Import-CliXml -Path "X:\Scriptoids\non-USB disks.clixml"
      #endregion
      #region | Activate New Version of DISM |
      . 'X:\DISM\WimMountAdkSetupAmd64.exe' /Install /q
      #endregion
      #region | Apply ImageIndex 4 |
      #. 'X:\DISM\dism.exe' /Apply-Image /ImageFile:"$usbDeployOS\sources\install.wim" /Index:2 /ApplyDir:${LocalOS Volume Letter} /CheckIntegrity /Verify
      . 'X:\DISM\dism.exe' /Apply-Image /ImageFile:"$usbDeployOS\sources\install.wim" /Index:4 /ApplyDir:${LocalOS Volume Letter} /Compact
      #endregion
      #region | Make the EFI System Partition (the EFS) bootable |
      . 'X:\Windows\System32\bcdboot.exe' "${LocalOS Volume Letter}\Windows" /l "en-us" /s "${EFI System Partition Volume Letter}" /f "UEFI"
      #endregion
      Remove-Item -Path "X:\Scriptoids\non-USB disks.clixml"
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${16v1-DismLoad-ApplyImage Command Here-String} = ${16v1-DismLoad-ApplyImage Command Here-String Precursor}
${16v1-DismLoad-ApplyImage Command} = [ScriptBlock]::Create(${16v1-DismLoad-ApplyImage Command Here-String})
${16v1-DismLoad-ApplyImage Script Path} = "${WinPE Image Creation Parent Folder}\16v1-DismLoad-ApplyImage.ps1"
Set-Content -Path ${16v1-DismLoad-ApplyImage Script Path} -Value (${16v1-DismLoad-ApplyImage Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\20v1-MultiDrive-Prep.ps1" to the file system of the technician PC |
${20v1-MultiDrive-Prep Command Here-String Precursor} = $(
  #region |  |

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region | Precursor Variable Series I |`n"
  "  #region | Removable Storage |`n"
  "  `${Pattern UniqueId Raw} = $([System.Char]39)^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?`$$([System.Char]39)`n"
  "`n"
  "  # Yes, we need these underscores left of $([System.Char]39)FriendlyName$([System.Char]39), $([System.Char]39)SerialNumber$([System.Char]39), and $([System.Char]39)UniqueId Raw$([System.Char]39) in the variable name`n"
  "  `${usbDeployOS_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDeployOS_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "`n"
  "  `$usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDeployOS_FriendlyName}                                             -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(`${usbDeployOS_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDeployOS_SerialNumber}`n"
  "  }`n"
  "`n"
  "  if (`$null -ne `$usbDeployOSDisk) {`n"
  "    `${Volume DriveLetters Precursor} = Get-Partition -DiskNumber `$usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    foreach (`${Volume DriveLetter Precursor} in `${Volume DriveLetters Precursor}) {`n"
  "      `${Volume DriveLetter} = [System.String]`${Volume DriveLetter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "      `$IsWindowsOS = Test-Path -Path $([System.Char]34)`${Volume DriveLetter}\setup.exe$([System.Char]34)`n"
  "      if (`$IsWindowsOS) {`n"
  "        `$usbDeployOS = `${Volume DriveLetter}`n"
  "      }`n"
  "    }`n"
  "  }`n"
  "`n"
  "  `${usbImagesApps_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbImagesApps_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbImagesApps_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbImagesApps_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbImagesApps_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbImagesApps = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${usbDscInstructions_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDscInstructions_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDscInstructions_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbDscInstructions_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDscInstructions_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbDscInstructions = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Fixed Disks |`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34) -InputObject (`${non-USB disks})`n"
  "`n"
  "  #`${OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${OS Disk CIM Instance} = Get-Disk -SerialNumber (`${non-USB disks}[0].SerialNumber)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Disk CIM Instance})`n"
  "  `${OS Partition OS Disk CIM Instance} = Get-Partition -DiskNumber (`${OS Disk CIM Instance}.Number) | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)}`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Partition OS Disk CIM Instance})`n"
  "  `${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel $([System.Char]39)LocalOS$([System.Char]39)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Volume OS Partition OS Disk CIM Instance})`n"
  "  #`${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  #`${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  #`${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "`n"
  "  `${LocalOS Volume Letter} = [System.String]`${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  #`${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Remove-Item -Path $([System.Char]34)X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  #`${EFI System Partition Volume Letter} = [System.String]`${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  #`${non-USB disks} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  `$__DirectoryForDscConfigs = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\__DirectoryForDscConfigs.clixml$([System.Char]34)`n"
  "  `$ProjectTitle = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\ProjectTitle.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  #region | switch keyword |`n"
  "  switch (`${non-USB disks}.Count) {`n"
  "    1 {`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Disk CIM Instance}) # <--- YES, THIS IS CORRECT!`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Partition OS Disk CIM Instance})`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Volume OS Partition OS Disk CIM Instance})`n"
  "`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Disk CIM Instance}) # <--- YES, THIS IS CORRECT!`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Partition OS Disk CIM Instance})`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Volume OS Partition OS Disk CIM Instance})`n"
  "    }`n"
  "    2 {`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Disk CIM Instance})`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Partition OS Disk CIM Instance})`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${OS Volume OS Partition OS Disk CIM Instance})`n"
  "`n"
  "      `${HvH Disk SerialNumber} = `${non-USB disks}[-1].SerialNumber`n"
  "      `${HvH Disk UniqueId}     = `${non-USB disks}[-1].UniqueId`n"
  "      `${HvH Disk FriendlyName} = `${non-USB disks}[-1].FriendlyName`n"
  "      `${HvH Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "        `$_.SerialNumber -eq `${HvH Disk SerialNumber} -and $([System.Char]96)`n"
  "        `$_.UniqueId     -eq `${HvH Disk UniqueId}     -and $([System.Char]96)`n"
  "        `$_.FriendlyName -eq `${HvH Disk FriendlyName}`n"
  "      }`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Disk CIM Instance})`n"
  "      Set-Disk -UniqueId `${HvH Disk CIM Instance}.UniqueId -PartitionStyle $([System.Char]39)GPT$([System.Char]39)`n"
  "      `${HvH Partition HvH Disk CIM Instance} = `${HvH Disk CIM Instance} | New-Partition -GptType $([System.Char]39){ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}$([System.Char]39) -UseMaximumSize -AssignDriveLetter`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Partition HvH Disk CIM Instance})`n"
  "      `${HvH Volume HvH Partition HvH Disk CIM Instance} = `${HvH Partition HvH Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel $([System.Char]39)HvH$([System.Char]39)`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Volume HvH Partition HvH Disk CIM Instance})`n"
  "    }`n"
  "    3 {`n"
  "      `${DSC Disk SerialNumber} = `${non-USB disks}[1].SerialNumber`n"
  "      `${DSC Disk UniqueId}     = `${non-USB disks}[1].UniqueId`n"
  "      `${DSC Disk FriendlyName} = `${non-USB disks}[1].FriendlyName`n"
  "      `${DSC Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "        `$_.SerialNumber -eq `${DSC Disk SerialNumber} -and $([System.Char]96)`n"
  "        `$_.UniqueId     -eq `${DSC Disk UniqueId}     -and $([System.Char]96)`n"
  "        `$_.FriendlyName -eq `${DSC Disk FriendlyName}`n"
  "      }`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${DSC Disk CIM Instance})`n"
  "      Set-Disk -UniqueId `${DSC Disk CIM Instance}.UniqueId -PartitionStyle $([System.Char]39)GPT$([System.Char]39)`n"
  "      `${DSC Partition DSC Disk CIM Instance} = `${DSC Disk CIM Instance} | New-Partition -GptType $([System.Char]39){ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}$([System.Char]39) -UseMaximumSize -AssignDriveLetter`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${DSC Partition DSC Disk CIM Instance})`n"
  "      `${DSC Volume DSC Partition DSC Disk CIM Instance} = `${DSC Partition DSC Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel $([System.Char]39)DSC Alpha$([System.Char]39)`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${DSC Volume DSC Partition DSC Disk CIM Instance})`n"
  "`n"
  "      `${HvH Disk SerialNumber} = `${non-USB disks}[-1].SerialNumber`n"
  "      `${HvH Disk UniqueId}     = `${non-USB disks}[-1].UniqueId`n"
  "      `${HvH Disk FriendlyName} = `${non-USB disks}[-1].FriendlyName`n"
  "      `${HvH Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "        `$_.SerialNumber -eq `${HvH Disk SerialNumber} -and $([System.Char]96)`n"
  "        `$_.UniqueId     -eq `${HvH Disk UniqueId}     -and $([System.Char]96)`n"
  "        `$_.FriendlyName -eq `${HvH Disk FriendlyName}`n"
  "      }`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Disk CIM Instance})`n"
  "      Set-Disk -UniqueId `${HvH Disk CIM Instance}.UniqueId -PartitionStyle $([System.Char]39)GPT$([System.Char]39)`n"
  "      `${HvH Partition HvH Disk CIM Instance} = `${HvH Disk CIM Instance} | New-Partition -GptType $([System.Char]39){ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}$([System.Char]39) -UseMaximumSize -AssignDriveLetter`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Partition HvH Disk CIM Instance})`n"
  "      `${HvH Volume HvH Partition HvH Disk CIM Instance} = `${HvH Partition HvH Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel $([System.Char]39)HvH$([System.Char]39)`n"
  "      Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Volume HvH Partition HvH Disk CIM Instance})`n"
  "    }`n"
  "    default {`n"
  "      Write-Host -Object $([System.Char]34)Storage Spaces is the best option for the non-system disks if 4 or more SATA/NVMe devices have been installed?$([System.Char]34)`n"
  "    }`n"
  "  }`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #endregion
  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region | Precursor Variable Series I |
      #region | Removable Storage |
      ${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'

      # Yes, we need these underscores left of 'FriendlyName', 'SerialNumber', and 'UniqueId Raw' in the variable name
      ${usbDeployOS_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS FriendlyName.clixml') -replace "'",""
      ${usbDeployOS_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS SerialNumber.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS UniqueId Raw.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDeployOS_UniqueId} = $Matches['Unique_ID']

      $usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDeployOS_FriendlyName}                                             -and `
        $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDeployOS_SerialNumber}
      }

      if ($null -ne $usbDeployOSDisk) {
        ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber $usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
        foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
          ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
          $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
          if ($IsWindowsOS) {
            $usbDeployOS = ${Volume DriveLetter}
          }
        }
      }

      ${usbImagesApps_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps FriendlyName.clixml') -replace "'",""
      ${usbImagesApps_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps SerialNumber.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps UniqueId Raw.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbImagesApps_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${usbDscInstructions_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions FriendlyName.clixml') -replace "'",""
      ${usbDscInstructions_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions SerialNumber.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDscInstructions_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDscInstructions_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbDscInstructions_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDscInstructions_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbDscInstructions = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }
      #endregion
      #region | Fixed Disks |
      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }
      Export-CliXml -Path "X:\Scriptoids\non-USB disks.clixml" -InputObject (${non-USB disks})

      #${OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml"
      Remove-Item -Path "X:\Scriptoids\OS Disk CIM Instance.clixml"
      ${OS Disk CIM Instance} = Get-Disk -SerialNumber (${non-USB disks}[0].SerialNumber)
      Export-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml" -InputObject (${OS Disk CIM Instance})
      ${OS Partition OS Disk CIM Instance} = Get-Partition -DiskNumber (${OS Disk CIM Instance}.Number) | Where-Object -FilterScript {$_.Type -eq 'Basic'}
      Export-CliXml -Path "X:\Scriptoids\OS Partition OS Disk CIM Instance.clixml" -InputObject (${OS Partition OS Disk CIM Instance})
      ${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel 'LocalOS'
      Export-CliXml -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml" -InputObject (${OS Volume OS Partition OS Disk CIM Instance})
      #${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml"
      Remove-Item -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml"
      #${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml"
      Remove-Item -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml"
      #${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml"
      Remove-Item -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml"

      ${LocalOS Volume Letter} = [System.String]${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + ':'
      #${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml"
      Remove-Item -Path "X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml"
      #${EFI System Partition Volume Letter} = [System.String]${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + ':'
      #${non-USB disks} = Import-CliXml -Path "X:\Scriptoids\non-USB disks.clixml"
      #endregion
      $__DirectoryForDscConfigs = Import-CliXml -Path "X:\Scriptoids\__DirectoryForDscConfigs.clixml"
      $ProjectTitle = Import-CliXml -Path "X:\Scriptoids\ProjectTitle.clixml"
      #endregion
      #region | switch keyword |
      switch (${non-USB disks}.Count) {
        1 {
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Disk CIM Instance}) # <--- YES, THIS IS CORRECT!
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Partition OS Disk CIM Instance})
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Volume OS Partition OS Disk CIM Instance})

          Export-CliXml -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -InputObject (${OS Disk CIM Instance}) # <--- YES, THIS IS CORRECT!
          Export-CliXml -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${OS Partition OS Disk CIM Instance})
          Export-CliXml -Path "X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${OS Volume OS Partition OS Disk CIM Instance})
        }
        2 {
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Disk CIM Instance})
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Partition OS Disk CIM Instance})
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${OS Volume OS Partition OS Disk CIM Instance})

          ${HvH Disk SerialNumber} = ${non-USB disks}[-1].SerialNumber
          ${HvH Disk UniqueId}     = ${non-USB disks}[-1].UniqueId
          ${HvH Disk FriendlyName} = ${non-USB disks}[-1].FriendlyName
          ${HvH Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
            $_.SerialNumber -eq ${HvH Disk SerialNumber} -and `
            $_.UniqueId     -eq ${HvH Disk UniqueId}     -and `
            $_.FriendlyName -eq ${HvH Disk FriendlyName}
          }
          Export-CliXml -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -InputObject (${HvH Disk CIM Instance})
          Set-Disk -UniqueId ${HvH Disk CIM Instance}.UniqueId -PartitionStyle 'GPT'
          ${HvH Partition HvH Disk CIM Instance} = ${HvH Disk CIM Instance} | New-Partition -GptType '{ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}' -UseMaximumSize -AssignDriveLetter
          Export-CliXml -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${HvH Partition HvH Disk CIM Instance})
          ${HvH Volume HvH Partition HvH Disk CIM Instance} = ${HvH Partition HvH Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel 'HvH'
          Export-CliXml -Path "X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${HvH Volume HvH Partition HvH Disk CIM Instance})
        }
        3 {
          ${DSC Disk SerialNumber} = ${non-USB disks}[1].SerialNumber
          ${DSC Disk UniqueId}     = ${non-USB disks}[1].UniqueId
          ${DSC Disk FriendlyName} = ${non-USB disks}[1].FriendlyName
          ${DSC Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
            $_.SerialNumber -eq ${DSC Disk SerialNumber} -and `
            $_.UniqueId     -eq ${DSC Disk UniqueId}     -and `
            $_.FriendlyName -eq ${DSC Disk FriendlyName}
          }
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -InputObject (${DSC Disk CIM Instance})
          Set-Disk -UniqueId ${DSC Disk CIM Instance}.UniqueId -PartitionStyle 'GPT'
          ${DSC Partition DSC Disk CIM Instance} = ${DSC Disk CIM Instance} | New-Partition -GptType '{ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}' -UseMaximumSize -AssignDriveLetter
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${DSC Partition DSC Disk CIM Instance})
          ${DSC Volume DSC Partition DSC Disk CIM Instance} = ${DSC Partition DSC Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel 'DSC Alpha'
          Export-CliXml -Path "X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${DSC Volume DSC Partition DSC Disk CIM Instance})

          ${HvH Disk SerialNumber} = ${non-USB disks}[-1].SerialNumber
          ${HvH Disk UniqueId}     = ${non-USB disks}[-1].UniqueId
          ${HvH Disk FriendlyName} = ${non-USB disks}[-1].FriendlyName
          ${HvH Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
            $_.SerialNumber -eq ${HvH Disk SerialNumber} -and `
            $_.UniqueId     -eq ${HvH Disk UniqueId}     -and `
            $_.FriendlyName -eq ${HvH Disk FriendlyName}
          }
          Export-CliXml -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -InputObject (${HvH Disk CIM Instance})
          Set-Disk -UniqueId ${HvH Disk CIM Instance}.UniqueId -PartitionStyle 'GPT'
          ${HvH Partition HvH Disk CIM Instance} = ${HvH Disk CIM Instance} | New-Partition -GptType '{ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}' -UseMaximumSize -AssignDriveLetter
          Export-CliXml -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${HvH Partition HvH Disk CIM Instance})
          ${HvH Volume HvH Partition HvH Disk CIM Instance} = ${HvH Partition HvH Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel 'HvH'
          Export-CliXml -Path "X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${HvH Volume HvH Partition HvH Disk CIM Instance})
        }
        default {
          Write-Host -Object "Storage Spaces is the best option for the non-system disks if 4 or more SATA/NVMe devices have been installed?"
        }
      }
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${20v1-MultiDrive-Prep Command Here-String} = ${20v1-MultiDrive-Prep Command Here-String Precursor}
${20v1-MultiDrive-Prep Command} = [ScriptBlock]::Create(${20v1-MultiDrive-Prep Command Here-String})
${20v1-MultiDrive-Prep Script Path} = "${WinPE Image Creation Parent Folder}\20v1-MultiDrive-Prep.ps1"
Set-Content -Path ${20v1-MultiDrive-Prep Script Path} -Value (${20v1-MultiDrive-Prep Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\24v1-x2cCopyOps.ps1" to the file system of the technician PC |
${24v1-x2cCopyOps Command Here-String Precursor} = $(
  #region |  |

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  #region | Precursor Variable Series II |`n"
  "  #region | Removable Storage |`n"
  "  `${Pattern UniqueId Raw} = $([System.Char]39)^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?`$$([System.Char]39)`n"
  "`n"
  "  # Yes, we need these underscores left of $([System.Char]39)FriendlyName$([System.Char]39), $([System.Char]39)SerialNumber$([System.Char]39), and $([System.Char]39)UniqueId Raw$([System.Char]39) in the variable name`n"
  "  `${usbDeployOS_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDeployOS_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "`n"
  "  `$usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDeployOS_FriendlyName}                                             -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(`${usbDeployOS_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDeployOS_SerialNumber}`n"
  "  }`n"
  "`n"
  "  if (`$null -ne `$usbDeployOSDisk) {`n"
  "    `${Volume DriveLetters Precursor} = Get-Partition -DiskNumber `$usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    foreach (`${Volume DriveLetter Precursor} in `${Volume DriveLetters Precursor}) {`n"
  "      `${Volume DriveLetter} = [System.String]`${Volume DriveLetter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "      `$IsWindowsOS = Test-Path -Path $([System.Char]34)`${Volume DriveLetter}\setup.exe$([System.Char]34)`n"
  "      if (`$IsWindowsOS) {`n"
  "        `$usbDeployOS = `${Volume DriveLetter}`n"
  "      }`n"
  "    }`n"
  "  }`n"
  "`n"
  "  `${usbImagesApps_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbImagesApps_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbImagesApps_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbImagesApps_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbImagesApps_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbImagesApps = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${usbDscInstructions_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDscInstructions_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDscInstructions_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbDscInstructions_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDscInstructions_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbDscInstructions = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Fixed Disks |`n"
  "  # `${OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  # `${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  # `${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  # `${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "`n"
  "  `${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel $([System.Char]39)LocalOS$([System.Char]39)`n"
  "  `${LocalOS Volume Letter} = [System.String]`${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  #`${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml$([System.Char]34)`n"
  "  #`${EFI System Partition Volume Letter} = [System.String]`${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `${DSC Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${DSC Partition DSC Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${DSC Volume DSC Partition DSC Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${DSC Volume Letter} = [System.String]`${DSC Volume DSC Partition DSC Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `${HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${HvH Volume HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${HvH Volume Letter} = [System.String]`${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `${non-USB disks} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\non-USB disks.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  `$__DirectoryForDscConfigs = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\__DirectoryForDscConfigs.clixml$([System.Char]34)`n"
  "  `$ProjectTitle = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\ProjectTitle.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  #region | Copy Operations |`n"
  "  #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local OS volume. |`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -File | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -Directory | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  # But dont load profile.ps1. Eventually the profile script becomes quite burdensome.`n"
  "  # This is why profile.ps1 is built from other .ps1 files. `n"
  "  Get-Item -Path $([System.Char]34)`${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\profile.ps1$([System.Char]34) | Rename-Item -NewName $([System.Char]39)profile-DO NOT LOAD.ps1$([System.Char]39)`n"
  "`n"
  "  #region | $([System.Char]39).\ProfileAlt.ps1$([System.Char]39) experiment |`n"
  "  `$path = $([System.Char]34)`${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\ProfileAlt$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -File | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -Directory | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy autounattend.xml into root of local OS volume | Copy autounattend.xml into Panther directory and rename to unattend.xml |`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\autounattend.xml$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`${LocalOS Volume Letter}$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "`n"
  "  `$path = $([System.Char]34)`${LocalOS Volume Letter}\Windows\Panther$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\autounattend.xml$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`$folder\unattend.xml$([System.Char]34)`n"
  "    Force       = `$true`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "  #endregion`n"
  "  #region | Copy modules to local DSC volume |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\DSC Resource Modules$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\DSC Resources$([System.Char]34) -Filter $([System.Char]39)*.zip$([System.Char]39) -Recurse $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\Modules\5.1$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\Modules\5.1$([System.Char]34) -Filter $([System.Char]39)*.zip$([System.Char]39) -Recurse $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Copy lockscreen.png into root of local OS volume + into $([System.Char]39)DSC_CFG_ROOT\Preboots$([System.Char]39) directory of local DSC volume |`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\lockscreen.png$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`${LocalOS Volume Letter}\$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Preboots$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\lockscreen.png$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`$folder\$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "  #endregion`n"
  "  #region | Copy Application Installation Files into local DSC volume |`n"
  "  #region | Visual Studio Code |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\Visual Studio Code\##$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\Visual Studio Code\##$([System.Char]34) -Recurse -File $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | OneDrive |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\OneDrive\##$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\OneDrive\##$([System.Char]34) -Recurse -File $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | PowerShell 7 |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\PowerShell 7$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\PowerShell 7$([System.Char]34) -Directory $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | SysinternalsSuite | SysinternalsSuite-Nano |`n"
  "  #region | EXTRACT SysinternalsSuite into root of local DSC volume |`n"
  "  `$ZipFileBaseName = $([System.Char]39)SysinternalsSuite$([System.Char]39)`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$ZipFileBaseName$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path            = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "    DestinationPath = $([System.Char]34)`${DSC Volume Letter}\`$ZipFileBaseName$([System.Char]34)`n"
  "  }`n"
  "  Expand-Archive @HT`n"
  "  #endregion`n"
  "  #region | Copy .zip files into Installs on local DSC volume |`n"
  "  `$ZipFileBaseNames = @($([System.Char]39)SysinternalsSuite$([System.Char]39),$([System.Char]39)SysinternalsSuite-Nano$([System.Char]39))`n"
  "  foreach (`$ZipFileBaseName in `$ZipFileBaseNames) {`n"
  "    `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\`$ZipFileBaseName$([System.Char]34); `n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Windows ADK + WinPE copy into Installs on local DSC volume |`n"
  "  `$ZipFileBaseNames = @($([System.Char]39)Windows ADK 2026-09$([System.Char]39),$([System.Char]39)WinPE 2026-09$([System.Char]39))`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs$([System.Char]34)`n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  foreach (`$ZipFileBaseName in `$ZipFileBaseNames) {`n"
  "    `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Installs\`$ZipFileBaseName$([System.Char]34)`n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path            = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      DestinationPath = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Expand-Archive @HT`n"
  "    `n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy OS .iso files into Hyper-V Prep directory on local DSC volume |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Hyper-V Prep\Images$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "`n"
  "  `$ParentDirectoryNames = @($([System.Char]39)Original$([System.Char]39),$([System.Char]39)Patched$([System.Char]39))`n"
  "  foreach (`$ParentDirectoryName in `$ParentDirectoryNames) {`n"
  "    `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\Hyper-V Prep\Images$([System.Char]34); `n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\Microsoft\OS\Server 25\`$ParentDirectoryName$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Recurse     = `$true`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | On 2nd thought, just launch powershell.exe with the -NoProfile switch |`n"
  "  Get-Item -Path $([System.Char]34)`${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\profile-DO NOT LOAD.ps1$([System.Char]34) | Rename-Item -NewName $([System.Char]39)profile.ps1$([System.Char]39)`n"
  "  #endregion`n"
  "  #region | Copy .clixml Files into local DSC volume |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\CliXmls$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\clixmls$([System.Char]34) -Filter $([System.Char]34)*.clixml$([System.Char]34) -File | ForEach-Object -Process {Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true}`n"
  "`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  #endregion`n"
  "  #region | Copy the A0 tools into local DSC volume |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\`$ProjectTitle$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\A0$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Recurse -Verbose:`$true`n"
  "  #endregion`n"
  "  #region | Copy Instant-ADSC environmental data & structural data |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\`$ProjectTitle$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle$([System.Char]34) -Filter $([System.Char]34)*.ps1$([System.Char]34) -File | ForEach-Object -Process {Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Dot-Sourced Structural Data$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true -Recurse`n"
  "  #endregion`n"
  "  #region | Credential Manager backup file |`n"
  "  #`$path = $([System.Char]34)`${LocalOS Volume Letter}\`$__DirectoryForDscConfigs\`$ProjectTitle\sec$([System.Char]34); `n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs\sec$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$IsPresent = Test-Path -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\sec\`$ProjectTitle.crd$([System.Char]34)`n"
  "  if (`$IsPresent) {`n"
  "    Get-Item -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\sec\`$ProjectTitle.crd$([System.Char]34) | ForEach-Object -Process {`n"
  "      `$HT = @{`n"
  "        Path        = `$_.FullName`n"
  "        Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "        Force       = `$false`n"
  "        Verbose     = `$true`n"
  "      }`n"
  "      Copy-Item @HT`n"
  "    }`n"
  "  }`n"
  "  #endregion`n"
  "  #######`n"
  "  #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local DSC volume. |`n"
  "  `$path = $([System.Char]34)`${DSC Volume Letter}\`$__DirectoryForDscConfigs$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Recurse -Verbose`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy into hidden directory of local OS volume the .clixml files that help resolve `$env:DSC_CFG_ROOT and `${env:VM Folder Path} & `${env:VHD Folder Path} |`n"
  "  `$path = $([System.Char]34)`${LocalOS Volume Letter}\Hidden Directory Collection-DO NOT DELETE$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$folder.Attributes = `$folder.Attributes -bor [System.IO.FileAttributes]::Hidden`n"
  "`n"
  "  `$path = $([System.Char]34)`${LocalOS Volume Letter}\Hidden Directory Collection-DO NOT DELETE\Disk CliXmls$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  # \DSC Alpha Disk CIM Instance.clixml`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #endregion
  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      #region | Precursor Variable Series II |
      #region | Removable Storage |
      ${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'

      # Yes, we need these underscores left of 'FriendlyName', 'SerialNumber', and 'UniqueId Raw' in the variable name
      ${usbDeployOS_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS FriendlyName.clixml') -replace "'",""
      ${usbDeployOS_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS SerialNumber.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS UniqueId Raw.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDeployOS_UniqueId} = $Matches['Unique_ID']

      $usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDeployOS_FriendlyName}                                             -and `
        $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDeployOS_SerialNumber}
      }

      if ($null -ne $usbDeployOSDisk) {
        ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber $usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
        foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
          ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
          $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
          if ($IsWindowsOS) {
            $usbDeployOS = ${Volume DriveLetter}
          }
        }
      }

      ${usbImagesApps_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps FriendlyName.clixml') -replace "'",""
      ${usbImagesApps_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps SerialNumber.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps UniqueId Raw.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbImagesApps_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${usbDscInstructions_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions FriendlyName.clixml') -replace "'",""
      ${usbDscInstructions_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions SerialNumber.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDscInstructions_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDscInstructions_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbDscInstructions_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDscInstructions_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbDscInstructions = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }
      #endregion
      #region | Fixed Disks |
      # ${OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Disk CIM Instance.clixml"
      # ${Recovery Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Partition OS Disk CIM Instance.clixml"
      # ${Recovery Volume OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\Recovery Volume OS Disk CIM Instance.clixml"
      # ${OS Volume OS Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\OS Volume OS Partition OS Disk CIM Instance.clixml"

      ${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel 'LocalOS'
      ${LocalOS Volume Letter} = [System.String]${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + ':'
      #${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\FAT32 Volume on EFI System Partition OS Disk CIM Instance.clixml"
      #${EFI System Partition Volume Letter} = [System.String]${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + ':'

      ${DSC Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml"
      ${DSC Partition DSC Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
      ${DSC Volume DSC Partition DSC Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\DSC Alpha Volume DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml"
      ${DSC Volume Letter} = [System.String]${DSC Volume DSC Partition DSC Disk CIM Instance}.DriveLetter + ':'

      ${HvH Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml"
      ${HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml"
      ${HvH Volume HvH Partition HvH Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\HvH Volume HvH Partition HvH Disk CIM Instance.clixml"
      ${HvH Volume Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'

      ${non-USB disks} = Import-CliXml -Path "X:\Scriptoids\non-USB disks.clixml"
      #endregion
      $__DirectoryForDscConfigs = Import-CliXml -Path "X:\Scriptoids\__DirectoryForDscConfigs.clixml"
      $ProjectTitle = Import-CliXml -Path "X:\Scriptoids\ProjectTitle.clixml"
      #endregion
      #region | Copy Operations |
      #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local OS volume. |
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -File | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -Directory | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }

      # But dont load profile.ps1. Eventually the profile script becomes quite burdensome.
      # This is why profile.ps1 is built from other .ps1 files. 
      Get-Item -Path "${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\profile.ps1" | Rename-Item -NewName 'profile-DO NOT LOAD.ps1'

      #region | '.\ProfileAlt.ps1' experiment |
      $path = "${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\ProfileAlt"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -File | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -Directory | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Copy autounattend.xml into root of local OS volume | Copy autounattend.xml into Panther directory and rename to unattend.xml |
      $HT = @{
        Path        = "$usbImagesApps\autounattend.xml"
        Destination = "${LocalOS Volume Letter}"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT

      $path = "${LocalOS Volume Letter}\Windows\Panther"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path        = "$usbImagesApps\autounattend.xml"
        Destination = "$folder\unattend.xml"
        Force       = $true
        Verbose     = $true
      }
      Copy-Item @HT
      #endregion
      #region | Copy modules to local DSC volume |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\DSC Resource Modules"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\DSC Resources" -Filter '*.zip' -Recurse `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\Modules\5.1"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\Modules\5.1" -Filter '*.zip' -Recurse `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | Copy lockscreen.png into root of local OS volume + into 'DSC_CFG_ROOT\Preboots' directory of local DSC volume |
      $HT = @{
        Path        = "$usbImagesApps\lockscreen.png"
        Destination = "${LocalOS Volume Letter}\"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT

      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Preboots"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path        = "$usbImagesApps\lockscreen.png"
        Destination = "$folder\"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT
      #endregion
      #region | Copy Application Installation Files into local DSC volume |
      #region | Visual Studio Code |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\Visual Studio Code\##"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\Visual Studio Code\##" -Recurse -File `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | OneDrive |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\OneDrive\##"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\OneDrive\##" -Recurse -File `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | PowerShell 7 |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\PowerShell 7"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\PowerShell 7" -Directory `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | SysinternalsSuite | SysinternalsSuite-Nano |
      #region | EXTRACT SysinternalsSuite into root of local DSC volume |
      $ZipFileBaseName = 'SysinternalsSuite'
      $path = "${DSC Volume Letter}\$ZipFileBaseName"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path            = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
        DestinationPath = "${DSC Volume Letter}\$ZipFileBaseName"
      }
      Expand-Archive @HT
      #endregion
      #region | Copy .zip files into Installs on local DSC volume |
      $ZipFileBaseNames = @('SysinternalsSuite','SysinternalsSuite-Nano')
      foreach ($ZipFileBaseName in $ZipFileBaseNames) {
        $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\$ZipFileBaseName"; 
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          Destination = "$folder"
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Windows ADK + WinPE copy into Installs on local DSC volume |
      $ZipFileBaseNames = @('Windows ADK 2026-09','WinPE 2026-09')
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs"
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      foreach ($ZipFileBaseName in $ZipFileBaseNames) {
        $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Installs\$ZipFileBaseName"
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path            = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          DestinationPath = "$folder"
        }
        Expand-Archive @HT
        
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          Destination = "$folder"
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Copy OS .iso files into Hyper-V Prep directory on local DSC volume |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Hyper-V Prep\Images"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}

      $ParentDirectoryNames = @('Original','Patched')
      foreach ($ParentDirectoryName in $ParentDirectoryNames) {
        $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\Hyper-V Prep\Images"; 
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\Microsoft\OS\Server 25\$ParentDirectoryName"
          Destination = "$folder"
          Recurse     = $true
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | On 2nd thought, just launch powershell.exe with the -NoProfile switch |
      Get-Item -Path "${LocalOS Volume Letter}\Windows\System32\WindowsPowerShell\v1.0\profile-DO NOT LOAD.ps1" | Rename-Item -NewName 'profile.ps1'
      #endregion
      #region | Copy .clixml Files into local DSC volume |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\CliXmls"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\clixmls" -Filter "*.clixml" -File | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$folder" -Verbose:$true}

      Copy-Item -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      #endregion
      #region | Copy the A0 tools into local DSC volume |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\$ProjectTitle"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\A0" -Destination "$folder" -Recurse -Verbose:$true
      #endregion
      #region | Copy Instant-ADSC environmental data & structural data |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\$ProjectTitle"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle" -Filter "*.ps1" -File | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$folder" -Verbose:$true}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\Dot-Sourced Structural Data" -Destination "$folder" -Verbose:$true -Recurse
      #endregion
      #region | Credential Manager backup file |
      #$path = "${LocalOS Volume Letter}\$__DirectoryForDscConfigs\$ProjectTitle\sec"; 
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs\sec"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $IsPresent = Test-Path -Path "$usbImagesApps\$ProjectTitle\sec\$ProjectTitle.crd"
      if ($IsPresent) {
        Get-Item -Path "$usbImagesApps\$ProjectTitle\sec\$ProjectTitle.crd" | ForEach-Object -Process {
          $HT = @{
            Path        = $_.FullName
            Destination = "$folder"
            Force       = $false
            Verbose     = $true
          }
          Copy-Item @HT
        }
      }
      #endregion
      #######
      #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local DSC volume. |
      $path = "${DSC Volume Letter}\$__DirectoryForDscConfigs"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\Base" -Destination "$folder" -Recurse -Verbose
      #endregion
      #endregion
      #region | Copy into hidden directory of local OS volume the .clixml files that help resolve $env:DSC_CFG_ROOT and ${env:VM Folder Path} & ${env:VHD Folder Path} |
      $path = "${LocalOS Volume Letter}\Hidden Directory Collection-DO NOT DELETE"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $folder.Attributes = $folder.Attributes -bor [System.IO.FileAttributes]::Hidden

      $path = "${LocalOS Volume Letter}\Hidden Directory Collection-DO NOT DELETE\Disk CliXmls"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      # \DSC Alpha Disk CIM Instance.clixml
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true

      Copy-Item -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${24v1-x2cCopyOps Command Here-String} = ${24v1-x2cCopyOps Command Here-String Precursor}
${24v1-x2cCopyOps Command} = [ScriptBlock]::Create(${24v1-x2cCopyOps Command Here-String})
${24v1-x2cCopyOps Script Path} = "${WinPE Image Creation Parent Folder}\24v1-x2cCopyOps.ps1"
Set-Content -Path ${24v1-x2cCopyOps Script Path} -Value (${24v1-x2cCopyOps Command Here-String})
#endregion

# 'v2' is the attempt at bare-metal deployment of Windows Server OS to a Storage Spaces Virtual Disk. 
#region | Write "${env:.CommonItems}\WinPE\04v2-DiskPartClean.ps1" to the file system of the technician PC |
${04v2-DiskPartClean Command Here-String Precursor} = $(




  #region |  |
  "`n"
  "& {`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "`n"
  "  `${non-USB disks} = [System.Collections.ArrayList]::New()`n"
  "  (Get-Disk).Where({`$_.BusType -match $([System.Char]39)NVMe|SATA$([System.Char]39)}) $([System.Char]96)`n"
  "  | Sort-Object -Property $([System.Char]39)Size$([System.Char]39) $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `${non-USB disks}.Add(`n"
  "      `$_`n"
  "    ) | Out-Null`n"
  "  }`n"
  "`n"
  "  foreach (`${non-USB disk} in `${non-USB disks}) {`n"
  "    `${DiskPartClean Here-String Precursor} = $([System.Char]34)select disk %_DISK_NUMBER_%$([System.Char]34)`n"
  "    `${DiskPartClean Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "    `${DiskPartClean Here-String Precursor} += $([System.Char]34)clean$([System.Char]34)`n"
  "    `${DiskPartClean Here-String} = `${DiskPartClean Here-String Precursor} -replace $([System.Char]39)%_DISK_NUMBER_%$([System.Char]39),`${non-USB disk}.Number`n"
  "    `$ContentPath = $([System.Char]34)X:\Scriptoids\DiskPartClean`$(`${non-USB disk}.Number).txt$([System.Char]34)`n"
  "    Set-Content -Path `$ContentPath -Value (`${DiskPartClean Here-String})`n"
  "    `$ArgumentList = @(`n"
  "      $([System.Char]39)/s$([System.Char]39)`n"
  "      `$ContentPath`n"
  "    )`n"
  "    Start-Process diskpart.exe -ArgumentList `$ArgumentList # -NoNewWindow`n"
  "    Write-Host -Object $([System.Char]39)diskpart.exe completed. Pausing for 5 seconds...$([System.Char]39)`n"
  "    Start-Sleep 5`n"
  "  }`n"
  "`n"
  "  `${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {`n"
  "    `$_.BusType -match $([System.Char]39)SATA|NVMe$([System.Char]39) -and $([System.Char]96)`n"
  "    `$_.CanPool -eq    `$true`n"
  "  }`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\Physical Disks for Pooling.clixml$([System.Char]34) -InputObject (`${Physical Disks for Pooling})`n"
  "`n"
  "  `$HT = @{`n"
  "    FriendlyName                 = $([System.Char]39)Storage Pool$([System.Char]39)`n"
  "    StorageSubSystemUniqueId     = `$((Get-StorageSubSystem).UniqueId)`n"
  "    PhysicalDisks                = `${Physical Disks for Pooling}`n"
  "    ProvisioningTypeDefault      = $([System.Char]39)Thin$([System.Char]39)`n"
  "    ResiliencySettingNameDefault = $([System.Char]39)Parity$([System.Char]39)`n"
  "    Verbose                      = `$true`n"
  "  }`n"
  "  `${Storage Pool} = New-StoragePool @HT`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\Storage Pool CIM Instance.clixml$([System.Char]34) -InputObject (`${Storage Pool})`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Helium$([System.Char]39)`n"
  "  `$InputHT = @{`n"
  "    FriendlyName            = `${Virtual Disk Friendly Name}`n"
  "    ResiliencySettingName   = $([System.Char]39)Parity$([System.Char]39)`n"
  "    StoragePoolFriendlyName = $([System.Char]39)Storage Pool$([System.Char]39)`n"
  "    ProvisioningType        = $([System.Char]39)Thin$([System.Char]39)`n"
  "    Size                    = 256GB`n"
  "    Verbose                 = `$true`n"
  "  }`n"
  "  `${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Virtual Disk CIM Instance})`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Neon$([System.Char]39)`n"
  "  `$InputHT = @{`n"
  "    FriendlyName            = `${Virtual Disk Friendly Name}`n"
  "    ResiliencySettingName   = $([System.Char]39)Parity$([System.Char]39)`n"
  "    StoragePoolFriendlyName = $([System.Char]39)Storage Pool$([System.Char]39)`n"
  "    ProvisioningType        = $([System.Char]39)Thin$([System.Char]39)`n"
  "    Size                    = 384GB`n"
  "    Verbose                 = `$true`n"
  "  }`n"
  "  `${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Virtual Disk CIM Instance})`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Argon$([System.Char]39)`n"
  "  `$InputHT = @{`n"
  "    FriendlyName            = `${Virtual Disk Friendly Name}`n"
  "    ResiliencySettingName   = $([System.Char]39)Parity$([System.Char]39)`n"
  "    StoragePoolFriendlyName = $([System.Char]39)Storage Pool$([System.Char]39)`n"
  "    ProvisioningType        = $([System.Char]39)Thin$([System.Char]39)`n"
  "    Size                    = 512GB`n"
  "    Verbose                 = `$true`n"
  "  }`n"
  "  `${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Virtual Disk CIM Instance})`n"
  "}`n"
  "`t`t"
  #endregion




  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force

      ${non-USB disks} = [System.Collections.ArrayList]::New()
      (Get-Disk).Where({$_.BusType -match 'NVMe|SATA'}) `
      | Sort-Object -Property 'Size' `
      | ForEach-Object -Process {
        ${non-USB disks}.Add(
          $_
        ) | Out-Null
      }

      foreach (${non-USB disk} in ${non-USB disks}) {
        ${DiskPartClean Here-String Precursor} = "select disk %_DISK_NUMBER_%"
        ${DiskPartClean Here-String Precursor} += "`n"
        ${DiskPartClean Here-String Precursor} += "clean"
        ${DiskPartClean Here-String} = ${DiskPartClean Here-String Precursor} -replace '%_DISK_NUMBER_%',${non-USB disk}.Number
        $ContentPath = "X:\Scriptoids\DiskPartClean$(${non-USB disk}.Number).txt"
        Set-Content -Path $ContentPath -Value (${DiskPartClean Here-String})
        $ArgumentList = @(
          '/s'
          $ContentPath
        )
        Start-Process diskpart.exe -ArgumentList $ArgumentList # -NoNewWindow
        Write-Host -Object 'diskpart.exe completed. Pausing for 5 seconds...'
        Start-Sleep 5
      }

      ${Physical Disks for Pooling} = Get-PhysicalDisk | Where-Object -FilterScript {
        $_.BusType -match 'SATA|NVMe' -and `
        $_.CanPool -eq    $true
      }
      Export-CliXml -Path "X:\Scriptoids\Physical Disks for Pooling.clixml" -InputObject (${Physical Disks for Pooling})

      $HT = @{
        FriendlyName                 = 'Storage Pool'
        StorageSubSystemUniqueId     = $((Get-StorageSubSystem).UniqueId)
        PhysicalDisks                = ${Physical Disks for Pooling}
        ProvisioningTypeDefault      = 'Thin'
        ResiliencySettingNameDefault = 'Parity'
        Verbose                      = $true
      }
      ${Storage Pool} = New-StoragePool @HT
      Export-CliXml -Path "X:\Scriptoids\Storage Pool CIM Instance.clixml" -InputObject (${Storage Pool})

      ${Virtual Disk Friendly Name} = 'Helium'
      $InputHT = @{
        FriendlyName            = ${Virtual Disk Friendly Name}
        ResiliencySettingName   = 'Parity'
        StoragePoolFriendlyName = 'Storage Pool'
        ProvisioningType        = 'Thin'
        Size                    = 256GB
        Verbose                 = $true
      }
      ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
      Export-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" -InputObject (${Virtual Disk CIM Instance})

      ${Virtual Disk Friendly Name} = 'Neon'
      $InputHT = @{
        FriendlyName            = ${Virtual Disk Friendly Name}
        ResiliencySettingName   = 'Parity'
        StoragePoolFriendlyName = 'Storage Pool'
        ProvisioningType        = 'Thin'
        Size                    = 384GB
        Verbose                 = $true
      }
      ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
      Export-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" -InputObject (${Virtual Disk CIM Instance})

      ${Virtual Disk Friendly Name} = 'Argon'
      $InputHT = @{
        FriendlyName            = ${Virtual Disk Friendly Name}
        ResiliencySettingName   = 'Parity'
        StoragePoolFriendlyName = 'Storage Pool'
        ProvisioningType        = 'Thin'
        Size                    = 512GB
        Verbose                 = $true
      }
      ${Virtual Disk CIM Instance} = New-VirtualDisk @InputHT
      Export-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" -InputObject (${Virtual Disk CIM Instance})
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${04v2-DiskPartClean Command Here-String} = ${04v2-DiskPartClean Command Here-String Precursor}
${04v2-DiskPartClean Command} = [ScriptBlock]::Create(${04v2-DiskPartClean Command Here-String})
${04v2-DiskPartClean Script Path} = "${WinPE Image Creation Parent Folder}\04v2-DiskPartClean.ps1"
Set-Content -Path ${04v2-DiskPartClean Script Path} -Value (${04v2-DiskPartClean Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\08v2-OsDisk.ps1" to the file system of the technician PC |
${08v2-OsDisk Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region | Initialize/Partition/Format Virtual Disk holding Operating System |`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Helium$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) `n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsOffline `$false -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle $([System.Char]39)GPT$([System.Char]39) -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly `$false -Verbose`n"
  "`n"
  "  `${EFI System Partition Size} = 499MB`n"
  "  `${Microsoft Reserved Partition Size} = 20MB`n"
  "  `${Recovery Partition Size} = 888MB`n"
  "  `${OS Partition Size} = `${Virtual Disk CIM Instance}.Size - (`${EFI System Partition Size} + `${Microsoft Reserved Partition Size} + `${Recovery Partition Size})`n"
  "`n"
  "  `${EFI System Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -GptType $([System.Char]39){c12a7328-f81f-11d2-ba4b-00a0c93ec93b}$([System.Char]39) -Size `${EFI System Partition Size} -AssignDriveLetter -Verbose`n"
  "  # The entirety of the EFI System Partition must contain a FAT32-formatted volume:`n"
  "  `${New File-System Label} = $([System.Char]39)System$([System.Char]39)`n"
  "  `${File-System Format} = $([System.Char]39)FAT32$([System.Char]39)`n"
  "  `${FAT32 Volume on EFI System Partition Virtual Disk CIM Instance} = `${EFI System Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem `${File-System Format} -NewFileSystemLabel `${New File-System Label}`n"
  "`n"
  "  `${Microsoft Reserved Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -GptType $([System.Char]39){e3c9e316-0b5c-4db8-817d-f92df00215ae}$([System.Char]39) -Size `${Microsoft Reserved Partition Size} -Verbose`n"
  "`n"
  "  `${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -GptType $([System.Char]39){ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}$([System.Char]39) -Size (`${OS Partition Size}) -AssignDriveLetter`n"
  "  `${New File-System Label} = $([System.Char]39)LocalOS$([System.Char]39)`n"
  "  `${File-System Format} = $([System.Char]39)NTFS$([System.Char]39)`n"
  "  `${Volume PrimaryOS Partition Virtual Disk CIM Instance} = `${PrimaryOS Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem `${File-System Format} -NewFileSystemLabel `${New File-System Label}`n"
  "`n"
  "  `${Recovery Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -GptType $([System.Char]39){de94bba4-06d1-4d40-a16a-bfd50179d6ac}$([System.Char]39) -UseMaximumSize`n"
  "  `${New File-System Label} = $([System.Char]39)Recovery$([System.Char]39)`n"
  "  `${File-System Format} = $([System.Char]39)NTFS$([System.Char]39)`n"
  "  `${Volume Recovery Partition Virtual Disk CIM Instance} = `${Recovery Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem `${File-System Format} -NewFileSystemLabel `${New File-System Label}`n"
  "  #region | Apply GPT attributes to Recovery Partition |`n"
  "  # As of Feb 2026, no native PowerShell cmdlet supports applying GPT attributes to a partition. Must write a wrapper that calls diskpart.exe`n"
  "  # References: $([System.Char]39)https://learn.microsoft.com/en-us/answers/questions/5789419/if-powershell-is-so-great-why-cant-it-completely-p$([System.Char]39), $([System.Char]39)https://github.com/PowerShell/PowerShell/issues/26909$([System.Char]39)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} = $([System.Char]34)select disk %_DISK_NUMBER_%$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)select partition %_PARTITION_NUMBER_%$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)`n$([System.Char]34)`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String Precursor} += $([System.Char]34)gpt attributes=0x8000000000000001$([System.Char]34)`n"
  "`n"
  "  `${Apply GPT Attributes to Recovery Partition Here-String} = `${Apply GPT Attributes to Recovery Partition Here-String Precursor} $([System.Char]96)`n"
  "    -replace $([System.Char]39)%_DISK_NUMBER_%$([System.Char]39),`$(Get-Disk -VirtualDisk `${Virtual Disk CIM Instance}).Number $([System.Char]96)`n"
  "    -replace $([System.Char]39)%_PARTITION_NUMBER_%$([System.Char]39),`${Recovery Partition Virtual Disk CIM Instance}.PartitionNumber`n"
  "  `$ContentPath = $([System.Char]34)X:\Scriptoids\ApplyGptAttributesToRecoveryPartition.txt$([System.Char]34)`n"
  "  Set-Content -Path `$ContentPath -Value (`${Apply GPT Attributes to Recovery Partition Here-String})`n"
  "  `$ArgumentList = @(`n"
  "    $([System.Char]39)/s$([System.Char]39)`n"
  "    `$ContentPath`n"
  "  )`n"
  "  Start-Process diskpart.exe -ArgumentList `$ArgumentList -NoNewWindow`n"
  "  #     $([System.Char]34)echo CREATE PARTITION PRIMARY$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo FORMAT QUICK FS=NTFS LABEL=`$([System.Char]34)Recovery`$([System.Char]34)$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo SET ID=`$([System.Char]34)DE94BBA4-06D1-4D40-A16A-BFD50179D6AC`$([System.Char]34)$([System.Char]34)`n"
  "  #     $([System.Char]34)&echo GPT ATTRIBUTES=0x8000000000000001$([System.Char]34)`n"
  "`n"
  "`n"
  "  #endregion`n"
  "`n"
  "  #endregion`n"
  "  #region | Initialize/Partition/Format Virtual Disks holding Data |`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Neon$([System.Char]39)`n"
  "  `${New File-System Label} = $([System.Char]39)DSC$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) `n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsOffline `$false -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle $([System.Char]39)GPT$([System.Char]39) -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly `$false -Verbose`n"
  "  `${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose`n"
  "  `${Volume Virtual Disk CIM Instance} = `${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel `${New File-System Label} -Verbose`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Argon$([System.Char]39)`n"
  "  `${New File-System Label} = $([System.Char]39)HvH$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34) `n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsOffline `$false -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle $([System.Char]39)GPT$([System.Char]39) -Verbose`n"
  "  Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly `$false -Verbose`n"
  "  `${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose`n"
  "  `${Volume Virtual Disk CIM Instance} = `${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -NewFileSystemLabel `${New File-System Label} -Verbose`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region | Initialize/Partition/Format Virtual Disk holding Operating System |
      ${Virtual Disk Friendly Name} = 'Helium'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" 
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose

      ${EFI System Partition Size} = 499MB
      ${Microsoft Reserved Partition Size} = 20MB
      ${Recovery Partition Size} = 888MB
      ${PrimaryOS Partition Size} = ${Virtual Disk CIM Instance}.Size - (${EFI System Partition Size} + ${Microsoft Reserved Partition Size} + ${Recovery Partition Size})

      ${EFI System Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -GptType '{c12a7328-f81f-11d2-ba4b-00a0c93ec93b}' -Size ${EFI System Partition Size} -AssignDriveLetter -Verbose
      # The entirety of the EFI System Partition must contain a FAT32-formatted volume:
      ${New File-System Label} = 'System'
      ${File-System Format} = 'FAT32'
      ${FAT32 Volume on EFI System Partition Virtual Disk CIM Instance} = ${EFI System Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem ${File-System Format} -NewFileSystemLabel ${New File-System Label}

      ${Microsoft Reserved Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -GptType '{e3c9e316-0b5c-4db8-817d-f92df00215ae}' -Size ${Microsoft Reserved Partition Size} -Verbose

      ${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -GptType '{ebd0a0a2-b9e5-4433-87c0-68b6b72699c7}' -Size (${PrimaryOS Partition Size}) -AssignDriveLetter
      ${New File-System Label} = 'LocalOS'
      ${File-System Format} = 'NTFS'
      ${Volume PrimaryOS Partition Virtual Disk CIM Instance} = ${PrimaryOS Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem ${File-System Format} -NewFileSystemLabel ${New File-System Label}

      ${Recovery Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -GptType '{de94bba4-06d1-4d40-a16a-bfd50179d6ac}' -UseMaximumSize
      ${New File-System Label} = 'Recovery'
      ${File-System Format} = 'NTFS'
      ${Volume Recovery Partition Virtual Disk CIM Instance} = ${Recovery Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem ${File-System Format} -NewFileSystemLabel ${New File-System Label}
      #region | Apply GPT attributes to Recovery Partition |
      # As of Feb 2026, no native PowerShell cmdlet supports applying GPT attributes to a partition. Must write a wrapper that calls diskpart.exe
      # References: 'https://learn.microsoft.com/en-us/answers/questions/5789419/if-powershell-is-so-great-why-cant-it-completely-p', 'https://github.com/PowerShell/PowerShell/issues/26909'
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} = "select disk %_DISK_NUMBER_%"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "`n"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "select partition %_PARTITION_NUMBER_%"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "`n"
      ${Apply GPT Attributes to Recovery Partition Here-String Precursor} += "gpt attributes=0x8000000000000001"

      ${Apply GPT Attributes to Recovery Partition Here-String} = ${Apply GPT Attributes to Recovery Partition Here-String Precursor} `
        -replace '%_DISK_NUMBER_%',$(Get-Disk -VirtualDisk ${Virtual Disk CIM Instance}).Number `
        -replace '%_PARTITION_NUMBER_%',${Recovery Partition Virtual Disk CIM Instance}.PartitionNumber
      $ContentPath = "X:\Scriptoids\ApplyGptAttributesToRecoveryPartition.txt"
      Set-Content -Path $ContentPath -Value (${Apply GPT Attributes to Recovery Partition Here-String})
      $ArgumentList = @(
        '/s'
        $ContentPath
      )
      Start-Process diskpart.exe -ArgumentList $ArgumentList -NoNewWindow
      #     "echo CREATE PARTITION PRIMARY"
      #     "&echo FORMAT QUICK FS=NTFS LABEL=$([System.Char]34)Recovery$([System.Char]34)"
      #     "&echo SET ID=$([System.Char]34)DE94BBA4-06D1-4D40-A16A-BFD50179D6AC$([System.Char]34)"
      #     "&echo GPT ATTRIBUTES=0x8000000000000001"
      #endregion

      #endregion
      #region | Initialize/Partition/Format Virtual Disks holding Data |
      ${Virtual Disk Friendly Name} = 'Neon'
      ${New File-System Label} = 'DSC'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" 
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose
      ${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose
      ${Volume Virtual Disk CIM Instance} = ${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel ${New File-System Label} -Verbose

      ${Virtual Disk Friendly Name} = 'Argon'
      ${New File-System Label} = 'HvH'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml" 
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsOffline $false -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Initialize-Disk -PartitionStyle 'GPT' -Verbose
      Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Set-Disk -IsReadOnly $false -Verbose
      ${Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | New-Partition -UseMaximumSize -AssignDriveLetter -Verbose
      ${Volume Virtual Disk CIM Instance} = ${Partition Virtual Disk CIM Instance} | Format-Volume -FileSystem 'NTFS' -NewFileSystemLabel ${New File-System Label} -Verbose
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${08v2-OsDisk Command Here-String} = ${08v2-OsDisk Command Here-String Precursor}
${08v2-OsDisk Command} = [ScriptBlock]::Create(${08v2-OsDisk Command Here-String})
${08v2-OsDisk Script Path} = "${WinPE Image Creation Parent Folder}\08v2-OsDisk.ps1"
Set-Content -Path ${08v2-OsDisk Script Path} -Value (${08v2-OsDisk Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\16v2-DismLoad-ApplyImage.ps1" to the file system of the technician PC |
${16v2-DismLoad-ApplyImage Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region | Precursor Variable Series I |`n"
  "  `${Pattern UniqueId Raw} = $([System.Char]39)^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?`$$([System.Char]39)`n"
  "  #region | External Removable Media |`n"
  "  # YES WE NEED THESE underscores left of $([System.Char]39)FriendlyName$([System.Char]39), $([System.Char]39)SerialNumber$([System.Char]39), and $([System.Char]39)UniqueId Raw$([System.Char]39) in the variable name! `n"
  "  `${usbDeployOS_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDeployOS_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "`n"
  "  `$usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDeployOS_FriendlyName}                                             -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(`${usbDeployOS_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDeployOS_SerialNumber}`n"
  "  }`n"
  "`n"
  "  if (`$null -ne `$usbDeployOSDisk) {`n"
  "    `${Volume DriveLetters Precursor} = Get-Partition -DiskNumber `$usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    foreach (`${Volume DriveLetter Precursor} in `${Volume DriveLetters Precursor}) {`n"
  "      `${Volume DriveLetter} = [System.String]`${Volume DriveLetter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "      `$IsWindowsOS = Test-Path -Path $([System.Char]34)`${Volume DriveLetter}\setup.exe$([System.Char]34)`n"
  "      if (`$IsWindowsOS) {`n"
  "        `$usbDeployOS = `${Volume DriveLetter}`n"
  "      }`n"
  "    }`n"
  "  }`n"
  "`n"
  "  `${usbImagesApps_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbImagesApps_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbImagesApps_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbImagesApps_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbImagesApps_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbImagesApps = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${usbDscInstructions_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDscInstructions_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDscInstructions_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbDscInstructions_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDscInstructions_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbDscInstructions = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Local Virtual Disk |`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Helium$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)}`n"
  "  `${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} = [System.String](`${PrimaryOS Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
  "  `${EFI System Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)System$([System.Char]39)}`n"
  "  `${Volume Letter EFI System Partition Virtual Disk CIM Instance} = [System.String](`${EFI System Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
  "  #endregion`n"
  "  #endregion`n"
  "`n"
  "  #region | Activate New Version of DISM |`n"
  "  . $([System.Char]39)X:\DISM\WimMountAdkSetupAmd64.exe$([System.Char]39) /Install /q`n"
  "  #endregion`n"
  "  #region | Apply ImageIndex 4 |`n"
  "  #. $([System.Char]39)X:\DISM\dism.exe$([System.Char]39) /Apply-Image /ImageFile:$([System.Char]34)`$usbDeployOS\sources\install.wim$([System.Char]34) /Index:4 /ApplyDir:`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} /CheckIntegrity /Verify`n"
  "  . $([System.Char]39)X:\DISM\dism.exe$([System.Char]39) /Apply-Image /ImageFile:$([System.Char]34)`$usbDeployOS\sources\install.wim$([System.Char]34) /Index:4 /ApplyDir:`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} /Compact`n"
  "  #endregion`n"
  "  #region | Make the EFI System Partition (the EFS) bootable |`n"
  "  . $([System.Char]39)X:\Windows\System32\bcdboot.exe$([System.Char]39) $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows$([System.Char]34) /l $([System.Char]34)en-us$([System.Char]34) /s $([System.Char]34)`${Volume Letter EFI System Partition Virtual Disk CIM Instance}$([System.Char]34) /f $([System.Char]34)UEFI$([System.Char]34)`n"
  "  #   . $([System.Char]39)X:\Windows\System32\bcdedit.exe$([System.Char]39) /set {fwbootmgr} bootsequence {bootmgr}`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region | Precursor Variable Series I |
      ${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'
      #region | External Removable Media |
      # YES WE NEED THESE underscores left of 'FriendlyName', 'SerialNumber', and 'UniqueId Raw' in the variable name! 
      ${usbDeployOS_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS FriendlyName.clixml') -replace "'",""
      ${usbDeployOS_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS SerialNumber.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS UniqueId Raw.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDeployOS_UniqueId} = $Matches['Unique_ID']

      $usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDeployOS_FriendlyName}                                             -and `
        $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDeployOS_SerialNumber}
      }

      if ($null -ne $usbDeployOSDisk) {
        ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber $usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
        foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
          ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
          $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
          if ($IsWindowsOS) {
            $usbDeployOS = ${Volume DriveLetter}
          }
        }
      }

      ${usbImagesApps_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps FriendlyName.clixml') -replace "'",""
      ${usbImagesApps_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps SerialNumber.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps UniqueId Raw.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbImagesApps_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${usbDscInstructions_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions FriendlyName.clixml') -replace "'",""
      ${usbDscInstructions_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions SerialNumber.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDscInstructions_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDscInstructions_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbDscInstructions_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDscInstructions_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbDscInstructions = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }
      #endregion
      #region | Local Virtual Disk |
      ${Virtual Disk Friendly Name} = 'Helium'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml"
      ${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {$_.Type -eq 'Basic'}
      ${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} = [System.String](${PrimaryOS Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty 'DriveLetter') + ':'
      ${EFI System Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {$_.Type -eq 'System'}
      ${Volume Letter EFI System Partition Virtual Disk CIM Instance} = [System.String](${EFI System Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty 'DriveLetter') + ':'
      #endregion
      #endregion

      #region | Activate New Version of DISM |
      . 'X:\DISM\WimMountAdkSetupAmd64.exe' /Install /q
      #endregion
      #region | Apply ImageIndex 4 |
      #. 'X:\DISM\dism.exe' /Apply-Image /ImageFile:"$usbDeployOS\sources\install.wim" /Index:4 /ApplyDir:${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} /CheckIntegrity /Verify
      . 'X:\DISM\dism.exe' /Apply-Image /ImageFile:"$usbDeployOS\sources\install.wim" /Index:4 /ApplyDir:${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} /Compact
      #endregion
      #region | Make the EFI System Partition (the EFS) bootable |
      . 'X:\Windows\System32\bcdboot.exe' "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows" /l "en-us" /s "${Volume Letter EFI System Partition Virtual Disk CIM Instance}" /f "UEFI"
      #   . 'X:\Windows\System32\bcdedit.exe' /set {fwbootmgr} bootsequence {bootmgr}
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${16v2-DismLoad-ApplyImage Command Here-String} = ${16v2-DismLoad-ApplyImage Command Here-String Precursor}
${16v2-DismLoad-ApplyImage Command} = [ScriptBlock]::Create(${16v2-DismLoad-ApplyImage Command Here-String})
${16v2-DismLoad-ApplyImage Script Path} = "${WinPE Image Creation Parent Folder}\16v2-DismLoad-ApplyImage.ps1"
Set-Content -Path ${16v2-DismLoad-ApplyImage Script Path} -Value (${16v2-DismLoad-ApplyImage Command Here-String})
#endregion
#region | Write "${env:.CommonItems}\WinPE\24v2-x2cCopyOps.ps1" to the file system of the technician PC |
${24v2-x2cCopyOps Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  `$PSModuleInfo = Import-Module $([System.Char]39)Storage$([System.Char]39) -PassThru -Force`n"
  "  #region | Precursor Variable Series I |`n"
  "  `${Pattern UniqueId Raw} = $([System.Char]39)^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?`$$([System.Char]39)`n"
  "  #region | External Removable Media |`n"
  "  # YES WE NEED THESE underscores left of $([System.Char]39)FriendlyName$([System.Char]39), $([System.Char]39)SerialNumber$([System.Char]39), and $([System.Char]39)UniqueId Raw$([System.Char]39) in the variable name! `n"
  "  `${usbDeployOS_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDeployOS UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDeployOS_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDeployOS_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "`n"
  "  `$usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDeployOS_FriendlyName}                                             -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(`${usbDeployOS_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDeployOS_SerialNumber}`n"
  "  }`n"
  "`n"
  "  if (`$null -ne `$usbDeployOSDisk) {`n"
  "    `${Volume DriveLetters Precursor} = Get-Partition -DiskNumber `$usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    foreach (`${Volume DriveLetter Precursor} in `${Volume DriveLetters Precursor}) {`n"
  "      `${Volume DriveLetter} = [System.String]`${Volume DriveLetter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "      `$IsWindowsOS = Test-Path -Path $([System.Char]34)`${Volume DriveLetter}\setup.exe$([System.Char]34)`n"
  "      if (`$IsWindowsOS) {`n"
  "        `$usbDeployOS = `${Volume DriveLetter}`n"
  "      }`n"
  "    }`n"
  "  }`n"
  "`n"
  "  `${usbImagesApps_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbImagesApps UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbImagesApps_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbImagesApps_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbImagesApps_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbImagesApps_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbImagesApps_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbImagesApps = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  `${usbDscInstructions_FriendlyName} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions FriendlyName.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_SerialNumber} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions SerialNumber.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path $([System.Char]39)X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml$([System.Char]39)) -replace $([System.Char]34)$([System.Char]39)$([System.Char]34),$([System.Char]34)$([System.Char]34)`n"
  "  `${usbDscInstructions_UniqueId Raw} -match `${Pattern UniqueId Raw} | Out-Null`n"
  "  `${usbDscInstructions_UniqueId} = `$Matches[$([System.Char]39)Unique_ID$([System.Char]39)]`n"
  "  `${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq    `${usbDscInstructions_FriendlyName}              -and $([System.Char]96)`n"
  "    `$_.UniqueId     -match [Regex]::Escape(`${usbDscInstructions_UniqueId}) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq    `${usbDscInstructions_SerialNumber}`n"
  "  }`n"
  "  if (`$null -ne `${Removable External Storage Media Disk CIM Instance}) {`n"
  "    `${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber `${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1`n"
  "    `$usbDscInstructions = [System.String]`${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + $([System.Char]34):$([System.Char]34)`n"
  "  }`n"
  "  #endregion`n"
  "  `$__DirectoryForDscConfigs = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\__DirectoryForDscConfigs.clixml$([System.Char]34)`n"
  "  `$ProjectTitle = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\ProjectTitle.clixml$([System.Char]34)`n"
  "  #endregion`n"
  "  #region | Local Virtual Disks | Export of CIM Instance objects to .clixml |`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Helium$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34)`n"
  "  `${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)}`n"
  "  `${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} = [System.String](`${PrimaryOS Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Neon$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Virtual Disk CIM Instance})`n"
  "  `${DSC Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)}`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${DSC Partition Virtual Disk CIM Instance})`n"
  "  `${Volume Letter DSC Partition Virtual Disk CIM Instance} = [System.String](`${DSC Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  `${Virtual Disk Friendly Name} = $([System.Char]39)Argon$([System.Char]39)`n"
  "  `${Virtual Disk CIM Instance} = Import-CliXml -Path $([System.Char]34)X:\Scriptoids\`${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml$([System.Char]34)`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${Virtual Disk CIM Instance})`n"
  "  `${HvH Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk `${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {`$_.Type -eq $([System.Char]39)Basic$([System.Char]39)}`n"
  "  Export-CliXml -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -InputObject (`${HvH Partition Virtual Disk CIM Instance})`n"
  "  `${Volume Letter HvH Partition Virtual Disk CIM Instance} = [System.String](`${HvH Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)) + $([System.Char]39):$([System.Char]39)`n"
  "  #endregion`n"
  "  #region | Copy Operations |`n"
  "  #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local OS volume. |`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -File | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -Directory | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  #region | $([System.Char]39).\ProfileAlt.ps1$([System.Char]39) experiment |`n"
  "  `$path = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0\ProfileAlt$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -File | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base\5.1$([System.Char]34) -Directory | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy autounattend.xml into root of local OS volume | Copy autounattend.xml into Panther directory and rename to unattend.xml |`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\autounattend.xml$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "`n"
  "  `$path = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\Panther$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\autounattend.xml$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`$folder\unattend.xml$([System.Char]34)`n"
  "    Force       = `$true`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "  #endregion`n"
  "  #region | Copy modules to local DSC volume |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\DSC Resource Modules$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\DSC Resources$([System.Char]34) -Filter $([System.Char]39)*.zip$([System.Char]39) -Recurse $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\Modules\5.1$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\Modules\5.1$([System.Char]34) -Filter $([System.Char]39)*.zip$([System.Char]39) -Recurse $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Copy lockscreen.png into root of local OS volume + into $([System.Char]39)DSC_CFG_ROOT\Preboots$([System.Char]39) directory of local DSC volume |`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\lockscreen.png$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Preboots$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path        = $([System.Char]34)`$usbImagesApps\lockscreen.png$([System.Char]34)`n"
  "    Destination = $([System.Char]34)`$folder\$([System.Char]34)`n"
  "    Force       = `$false`n"
  "    Verbose     = `$true`n"
  "  }`n"
  "  Copy-Item @HT`n"
  "  #endregion`n"
  "  #region | Copy Application Installation Files into local DSC volume |`n"
  "  #region | Visual Studio Code |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\Visual Studio Code\##$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\Visual Studio Code\##$([System.Char]34) -Recurse -File $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | OneDrive |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\OneDrive\##$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\OneDrive\##$([System.Char]34) -Recurse -File $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | PowerShell 7 |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\PowerShell 7$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\PowerShell 7$([System.Char]34) -Directory $([System.Char]96)`n"
  "  | ForEach-Object -Process {`n"
  "    `$HT = @{`n"
  "      Path        = `$_.FullName`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "      Verbose     = `$true`n"
  "      Recurse     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | SysinternalsSuite | SysinternalsSuite-Nano |`n"
  "  #region | EXTRACT SysinternalsSuite into root of local DSC volume |`n"
  "  `$ZipFileBaseName = $([System.Char]39)SysinternalsSuite$([System.Char]39)`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$ZipFileBaseName$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$HT = @{`n"
  "    Path            = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "    DestinationPath = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$ZipFileBaseName$([System.Char]34)`n"
  "  }`n"
  "  Expand-Archive @HT`n"
  "  #endregion`n"
  "  #region | Copy .zip files into Installs on local DSC volume |`n"
  "  `$ZipFileBaseNames = @($([System.Char]39)SysinternalsSuite$([System.Char]39),$([System.Char]39)SysinternalsSuite-Nano$([System.Char]39))`n"
  "  foreach (`$ZipFileBaseName in `$ZipFileBaseNames) {`n"
  "    `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\`$ZipFileBaseName$([System.Char]34); `n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Windows ADK + WinPE copy into Installs on local DSC volume |`n"
  "  `$ZipFileBaseNames = @($([System.Char]39)Windows ADK 2026-09$([System.Char]39),$([System.Char]39)WinPE 2026-09$([System.Char]39))`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs$([System.Char]34)`n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  foreach (`$ZipFileBaseName in `$ZipFileBaseNames) {`n"
  "    `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Installs\`$ZipFileBaseName$([System.Char]34)`n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path            = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      DestinationPath = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Expand-Archive @HT`n"
  "    `n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\cfg\installs\`$ZipFileBaseName\`$ZipFileBaseName.zip$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy OS .iso files into Hyper-V Prep directory on local DSC volume |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Hyper-V Prep\Images$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "`n"
  "  `$ParentDirectoryNames = @($([System.Char]39)Original$([System.Char]39),$([System.Char]39)Patched$([System.Char]39))`n"
  "  foreach (`$ParentDirectoryName in `$ParentDirectoryNames) {`n"
  "    `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\Hyper-V Prep\Images$([System.Char]34); `n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$HT = @{`n"
  "      Path        = $([System.Char]34)`$usbImagesApps\`$ProjectTitle\Microsoft\OS\Server 25\`$ParentDirectoryName$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Recurse     = `$true`n"
  "      Verbose     = `$true`n"
  "    }`n"
  "    Copy-Item @HT`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Copy .clixml Files into local DSC volume |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\CliXmls$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\clixmls$([System.Char]34) -Filter $([System.Char]34)*.clixml$([System.Char]34) -File | ForEach-Object -Process {Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true}`n"
  "`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true`n"
  "  #endregion`n"
  "  #region | Copy the A0 tools into local DSC volume |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\`$ProjectTitle$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\A0$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Recurse -Verbose:`$true`n"
  "  #endregion`n"
  "  #region | Copy Instant-ADSC environmental data & structural data |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\`$ProjectTitle$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "`n"
  "  Get-ChildItem -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle$([System.Char]34) -Filter $([System.Char]34)*.ps1$([System.Char]34) -File | ForEach-Object -Process {Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Dot-Sourced Structural Data$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Verbose:`$true -Recurse`n"
  "  #endregion`n"
  "  #region | Credential Manager backup file |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs\sec$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  `$IsPresent = Test-Path -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\sec\`$ProjectTitle.crd$([System.Char]34)`n"
  "  if (`$IsPresent) {`n"
  "    Get-Item -Path $([System.Char]34)`$usbImagesApps\`$ProjectTitle\sec\`$ProjectTitle.crd$([System.Char]34) | ForEach-Object -Process {`n"
  "      `$HT = @{`n"
  "        Path        = `$_.FullName`n"
  "        Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "        Force       = `$false`n"
  "        Verbose     = `$true`n"
  "      }`n"
  "      Copy-Item @HT`n"
  "    }`n"
  "  }`n"
  "  #endregion`n"
  "  #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local DSC volume. |`n"
  "  `$path = $([System.Char]34)`${Volume Letter DSC Partition Virtual Disk CIM Instance}\`$__DirectoryForDscConfigs$([System.Char]34); `n"
  "  `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "  Copy-Item -Path $([System.Char]34)`$usbDscInstructions\`$ProjectTitle\Base$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34) -Recurse -Verbose`n"
  "  #endregion`n"
  "  #endregion`n"
  "  #region | Copy into root of local OS volume the .clixml files that help resolve `$env:DSC_CFG_ROOT and `${env:VM Folder Path} & `${env:VHD Folder Path} |`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\$([System.Char]34) -Verbose:`$true`n"
  "`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\$([System.Char]34) -Verbose:`$true`n"
  "  Copy-Item -Path $([System.Char]34)X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml$([System.Char]34) -Destination $([System.Char]34)`${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\$([System.Char]34) -Verbose:`$true`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      $PSModuleInfo = Import-Module 'Storage' -PassThru -Force
      #region | Precursor Variable Series I |
      ${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'
      #region | External Removable Media |
      # YES WE NEED THESE underscores left of 'FriendlyName', 'SerialNumber', and 'UniqueId Raw' in the variable name! 
      ${usbDeployOS_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS FriendlyName.clixml') -replace "'",""
      ${usbDeployOS_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS SerialNumber.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDeployOS UniqueId Raw.clixml') -replace "'",""
      ${usbDeployOS_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDeployOS_UniqueId} = $Matches['Unique_ID']

      $usbDeployOSDisk = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDeployOS_FriendlyName}                                             -and `
        $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDeployOS_SerialNumber}
      }

      if ($null -ne $usbDeployOSDisk) {
        ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber $usbDeployOSDisk.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
        foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
          ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
          $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
          if ($IsWindowsOS) {
            $usbDeployOS = ${Volume DriveLetter}
          }
        }
      }

      ${usbImagesApps_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps FriendlyName.clixml') -replace "'",""
      ${usbImagesApps_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps SerialNumber.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbImagesApps UniqueId Raw.clixml') -replace "'",""
      ${usbImagesApps_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbImagesApps_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }

      ${usbDscInstructions_FriendlyName} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions FriendlyName.clixml') -replace "'",""
      ${usbDscInstructions_SerialNumber} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions SerialNumber.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} = (Import-CliXml -Path 'X:\Scriptoids\usbDscInstructions UniqueId Raw.clixml') -replace "'",""
      ${usbDscInstructions_UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
      ${usbDscInstructions_UniqueId} = $Matches['Unique_ID']
      ${Removable External Storage Media Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbDscInstructions_FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbDscInstructions_UniqueId}) -and `
        $_.SerialNumber -eq    ${usbDscInstructions_SerialNumber}
      }
      if ($null -ne ${Removable External Storage Media Disk CIM Instance}) {
        ${Partition on Removable External Storage Media Disk CIM Instance} = Get-Partition -DiskNumber ${Removable External Storage Media Disk CIM Instance}.Number | Select-Object -First 1
        $usbDscInstructions = [System.String]${Partition on Removable External Storage Media Disk CIM Instance}.DriveLetter + ":"
      }
      #endregion
      $__DirectoryForDscConfigs = Import-CliXml -Path "X:\Scriptoids\__DirectoryForDscConfigs.clixml"
      $ProjectTitle = Import-CliXml -Path "X:\Scriptoids\ProjectTitle.clixml"
      #endregion
      #region | Local Virtual Disks | Export of CIM Instance objects to .clixml |
      ${Virtual Disk Friendly Name} = 'Helium'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml"
      ${PrimaryOS Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {$_.Type -eq 'Basic'}
      ${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance} = [System.String](${PrimaryOS Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty 'DriveLetter') + ':'

      ${Virtual Disk Friendly Name} = 'Neon'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml"
      Export-CliXml -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -InputObject (${Virtual Disk CIM Instance})
      ${DSC Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {$_.Type -eq 'Basic'}
      Export-CliXml -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -InputObject (${DSC Partition Virtual Disk CIM Instance})
      ${Volume Letter DSC Partition Virtual Disk CIM Instance} = [System.String](${DSC Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty 'DriveLetter') + ':'

      ${Virtual Disk Friendly Name} = 'Argon'
      ${Virtual Disk CIM Instance} = Import-CliXml -Path "X:\Scriptoids\${Virtual Disk Friendly Name} Virtual Disk CIM Instance.clixml"
      Export-CliXml -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -InputObject (${Virtual Disk CIM Instance})
      ${HvH Partition Virtual Disk CIM Instance} = Get-Disk -VirtualDisk ${Virtual Disk CIM Instance} | Get-Partition | Where-Object -FilterScript {$_.Type -eq 'Basic'}
      Export-CliXml -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -InputObject (${HvH Partition Virtual Disk CIM Instance})
      ${Volume Letter HvH Partition Virtual Disk CIM Instance} = [System.String](${HvH Partition Virtual Disk CIM Instance} | Get-Volume | Select-Object -ExpandProperty 'DriveLetter') + ':'
      #endregion
      #region | Copy Operations |
      #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local OS volume. |
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -File | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -Directory | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }

      #region | '.\ProfileAlt.ps1' experiment |
      $path = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\System32\WindowsPowerShell\v1.0\ProfileAlt"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -File | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\Base\5.1" -Directory | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Copy autounattend.xml into root of local OS volume | Copy autounattend.xml into Panther directory and rename to unattend.xml |
      $HT = @{
        Path        = "$usbImagesApps\autounattend.xml"
        Destination = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT

      $path = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\Windows\Panther"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path        = "$usbImagesApps\autounattend.xml"
        Destination = "$folder\unattend.xml"
        Force       = $true
        Verbose     = $true
      }
      Copy-Item @HT
      #endregion
      #region | Copy modules to local DSC volume |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\DSC Resource Modules"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\DSC Resources" -Filter '*.zip' -Recurse `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }

      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\Modules\5.1"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\Modules\5.1" -Filter '*.zip' -Recurse `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | Copy lockscreen.png into root of local OS volume + into 'DSC_CFG_ROOT\Preboots' directory of local DSC volume |
      $HT = @{
        Path        = "$usbImagesApps\lockscreen.png"
        Destination = "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT

      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Preboots"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path        = "$usbImagesApps\lockscreen.png"
        Destination = "$folder\"
        Force       = $false
        Verbose     = $true
      }
      Copy-Item @HT
      #endregion
      #region | Copy Application Installation Files into local DSC volume |
      #region | Visual Studio Code |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\Visual Studio Code\##"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\Visual Studio Code\##" -Recurse -File `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | OneDrive |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\OneDrive\##"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\OneDrive\##" -Recurse -File `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | PowerShell 7 |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\PowerShell 7"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbImagesApps\$ProjectTitle\cfg\installs\PowerShell 7" -Directory `
      | ForEach-Object -Process {
        $HT = @{
          Path        = $_.FullName
          Destination = "$folder"
          Force       = $false
          Verbose     = $true
          Recurse     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | SysinternalsSuite | SysinternalsSuite-Nano |
      #region | EXTRACT SysinternalsSuite into root of local DSC volume |
      $ZipFileBaseName = 'SysinternalsSuite'
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$ZipFileBaseName"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $HT = @{
        Path            = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
        DestinationPath = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$ZipFileBaseName"
      }
      Expand-Archive @HT
      #endregion
      #region | Copy .zip files into Installs on local DSC volume |
      $ZipFileBaseNames = @('SysinternalsSuite','SysinternalsSuite-Nano')
      foreach ($ZipFileBaseName in $ZipFileBaseNames) {
        $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\$ZipFileBaseName"; 
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          Destination = "$folder"
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Windows ADK + WinPE copy into Installs on local DSC volume |
      $ZipFileBaseNames = @('Windows ADK 2026-09','WinPE 2026-09')
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs"
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      foreach ($ZipFileBaseName in $ZipFileBaseNames) {
        $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Installs\$ZipFileBaseName"
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path            = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          DestinationPath = "$folder"
        }
        Expand-Archive @HT
        
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\cfg\installs\$ZipFileBaseName\$ZipFileBaseName.zip"
          Destination = "$folder"
        }
        Copy-Item @HT
      }
      #endregion
      #endregion
      #region | Copy OS .iso files into Hyper-V Prep directory on local DSC volume |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Hyper-V Prep\Images"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}

      $ParentDirectoryNames = @('Original','Patched')
      foreach ($ParentDirectoryName in $ParentDirectoryNames) {
        $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\Hyper-V Prep\Images"; 
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $HT = @{
          Path        = "$usbImagesApps\$ProjectTitle\Microsoft\OS\Server 25\$ParentDirectoryName"
          Destination = "$folder"
          Recurse     = $true
          Verbose     = $true
        }
        Copy-Item @HT
      }
      #endregion
      #region | Copy .clixml Files into local DSC volume |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\CliXmls"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle\clixmls" -Filter "*.clixml" -File | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$folder" -Verbose:$true}

      Copy-Item -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -Destination "$folder" -Verbose:$true
      #endregion
      #region | Copy the A0 tools into local DSC volume |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\$ProjectTitle"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\A0" -Destination "$folder" -Recurse -Verbose:$true
      #endregion
      #region | Copy Instant-ADSC environmental data & structural data |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\$ProjectTitle"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}

      Get-ChildItem -Path "$usbDscInstructions\$ProjectTitle" -Filter "*.ps1" -File | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$folder" -Verbose:$true}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\Dot-Sourced Structural Data" -Destination "$folder" -Verbose:$true -Recurse
      #endregion
      #region | Credential Manager backup file |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs\sec"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      $IsPresent = Test-Path -Path "$usbImagesApps\$ProjectTitle\sec\$ProjectTitle.crd"
      if ($IsPresent) {
        Get-Item -Path "$usbImagesApps\$ProjectTitle\sec\$ProjectTitle.crd" | ForEach-Object -Process {
          $HT = @{
            Path        = $_.FullName
            Destination = "$folder"
            Force       = $false
            Verbose     = $true
          }
          Copy-Item @HT
        }
      }
      #endregion
      #region | Copy the All Users All Hosts profile.ps1 file (and all components) from external storage to local DSC volume. |
      $path = "${Volume Letter DSC Partition Virtual Disk CIM Instance}\$__DirectoryForDscConfigs"; 
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Copy-Item -Path "$usbDscInstructions\$ProjectTitle\Base" -Destination "$folder" -Recurse -Verbose
      #endregion
      #endregion
      #region | Copy into root of local OS volume the .clixml files that help resolve $env:DSC_CFG_ROOT and ${env:VM Folder Path} & ${env:VHD Folder Path} |
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Disk CIM Instance.clixml" -Destination "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\DSC Alpha Partition DSC Alpha Disk CIM Instance.clixml" -Destination "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\" -Verbose:$true

      Copy-Item -Path "X:\Scriptoids\HvH Disk CIM Instance.clixml" -Destination "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\" -Verbose:$true
      Copy-Item -Path "X:\Scriptoids\HvH Partition HvH Disk CIM Instance.clixml" -Destination "${Volume Letter PrimaryOS Partition Virtual Disk CIM Instance}\" -Verbose:$true
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${24v2-x2cCopyOps Command Here-String} = ${24v2-x2cCopyOps Command Here-String Precursor}
${24v2-x2cCopyOps Command} = [ScriptBlock]::Create(${24v2-x2cCopyOps Command Here-String})
${24v2-x2cCopyOps Script Path} = "${WinPE Image Creation Parent Folder}\24v2-x2cCopyOps.ps1"
Set-Content -Path ${24v2-x2cCopyOps Script Path} -Value (${24v2-x2cCopyOps Command Here-String})
#endregion

#region | Write "${env:.CommonItems}\WinPE\28-Firmware-Level-Settings.ps1" to the file system of the technician PC |
${28-Firmware-Level-Settings Command Here-String Precursor} = $(

  #region |  |
  "`n"
  "& {`n"
  "  #region | In-code validation of correct hardware |`n"
  "  # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)`n"
  "  # (1) File $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39) does not exist`n"
  "  # (2) .clixml exists but imports to a non-Boolean value`n"
  "  # (3) .clixml exists, but imports a boolean `$true`n"
  "  `${Signal File Path} = $([System.Char]39)X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml$([System.Char]39)`n"
  "  `${Is Signal File Present} = Test-Path -Path `${Signal File Path}`n"
  "  if (`${Is Signal File Present}) {`n"
  "    `${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path `${Signal File Path}`n"
  "    if (`${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {`n"
  "      if (`${DANGER-THIS IS THE WRONG MACHINE}) {`n"
  "        Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but imports to Boolean TRUE.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "        Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "        pause`n"
  "        #~#Stop-Computer`n"
  "      } else {`n"
  "        Write-Host -Object $([System.Char]34)Correct hardware confirmed. Proceeding with script $([System.Char]39)`$(`$(Split-Path -Leaf `$PSCommandPath))$([System.Char]39)$([System.Char]34)`n"
  "      }`n"
  "    } else {`n"
  "      Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed present but does not import a boolean object.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "      Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "      pause`n"
  "      #~#Stop-Computer`n"
  "    }`n"
  "  } else {`n"
  "    Write-Host -Object $([System.Char]34)File $([System.Char]39)`${Signal File Path}$([System.Char]39) confirmed absent.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Remove all USB flash drives and reattempt on correct machine.$([System.Char]34)`n"
  "    Write-Host -Object $([System.Char]34)Press Enter to execute $([System.Char]39)Stop-Computer$([System.Char]39).$([System.Char]34)`n"
  "`n"
  "    pause`n"
  "    #~#Stop-Computer`n"
  "  }`n"
  "  # Rationale for inserting above compound conditional statement into code (as `n"
  "  # opposed to referencing via script) is to avoid writing validations for the `n"
  "  # existence of that very script! `n"
  "  #endregion`n"
  "  `${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel $([System.Char]39)LocalOS$([System.Char]39)`n"
  "  `${LocalOS Volume Letter} = [System.String]`${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  `${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel $([System.Char]39)System$([System.Char]39)`n"
  "  `${EFI System Partition Volume Letter} = [System.String]`${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "  .\bcdedit.exe /store $([System.Char]34)`${EFI System Partition Volume Letter}\EFI\Microsoft\Boot\BCD$([System.Char]34) /set $([System.Char]34){default}$([System.Char]34) device $([System.Char]34)partition=`${LocalOS Volume Letter}$([System.Char]34)`n"
  "}`n"
  "`t`t"
  #endregion

  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    & {
      #region | In-code validation of correct hardware |
      # Exit if checks below signal that WinPE is NOT running on Hyper-V Host (aka, the DSC Authoring Station.)
      # (1) File 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml' does not exist
      # (2) .clixml exists but imports to a non-Boolean value
      # (3) .clixml exists, but imports a boolean $true
      ${Signal File Path} = 'X:\Scriptoids\DANGER-THIS IS THE WRONG MACHINE.clixml'
      ${Is Signal File Present} = Test-Path -Path ${Signal File Path}
      if (${Is Signal File Present}) {
        ${DANGER-THIS IS THE WRONG MACHINE} = Import-CliXml -Path ${Signal File Path}
        if (${DANGER-THIS IS THE WRONG MACHINE} -is [System.Boolean]) {
          if (${DANGER-THIS IS THE WRONG MACHINE}) {
            Write-Host -Object "File '${Signal File Path}' confirmed present but imports to Boolean TRUE."
            Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
            Write-Host -Object "Press Enter to execute 'Stop-Computer'."
            pause
            #~#Stop-Computer
          } else {
            Write-Host -Object "Correct hardware confirmed. Proceeding with script '$($(Split-Path -Leaf $PSCommandPath))'"
          }
        } else {
          Write-Host -Object "File '${Signal File Path}' confirmed present but does not import a boolean object."
          Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
          Write-Host -Object "Press Enter to execute 'Stop-Computer'."
          pause
          #~#Stop-Computer
        }
      } else {
        Write-Host -Object "File '${Signal File Path}' confirmed absent."
        Write-Host -Object "Remove all USB flash drives and reattempt on correct machine."
        Write-Host -Object "Press Enter to execute 'Stop-Computer'."

        pause
        #~#Stop-Computer
      }
      # Rationale for inserting above compound conditional statement into code (as 
      # opposed to referencing via script) is to avoid writing validations for the 
      # existence of that very script! 
      #endregion
      ${OS Volume OS Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel 'LocalOS'
      ${LocalOS Volume Letter} = [System.String]${OS Volume OS Partition OS Disk CIM Instance}.DriveLetter + ':'
      ${FAT32 Volume on EFI System Partition OS Disk CIM Instance} = Get-Volume -FileSystemLabel 'System'
      ${EFI System Partition Volume Letter} = [System.String]${FAT32 Volume on EFI System Partition OS Disk CIM Instance}.DriveLetter + ':'

      .\bcdedit.exe /store "${EFI System Partition Volume Letter}\EFI\Microsoft\Boot\BCD" /set "{default}" device "partition=${LocalOS Volume Letter}"
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${28-Firmware-Level-Settings Command Here-String} = ${28-Firmware-Level-Settings Command Here-String Precursor}
${28-Firmware-Level-Settings Command} = [ScriptBlock]::Create(${28-Firmware-Level-Settings Command Here-String})
${28-Firmware-Level-Settings Script Path} = "${WinPE Image Creation Parent Folder}\28-Firmware-Level-Settings.ps1"
Set-Content -Path ${28-Firmware-Level-Settings Script Path} -Value (${28-Firmware-Level-Settings Command Here-String})
#endregion

#region | Write "${env:.CommonItems}\WinPE\Bootable USB with PowerShell-enabled WinPE Script.ps1" to the file system of the technician PC |
${Bootable USB with PowerShell-enabled WinPE Command Here-String Precursor} = $(
  #region | requires params and strict mode |
  "#Requires -Version 5.1`n"
  "#Requires -PSEdition Desktop`n"
  "#Requires -RunAsAdministrator`n"
  "Set-StrictMode -Version $([System.Char]39)Latest$([System.Char]39)`n"
  "`n"
  "`n"
  "`n"
  #endregion
  #region | New Precursor Volume for eventual WinPE | Custom WinPE image written to USB Flash Drive |

  #region |  |
  "`n"
  "#region | Script-wide Variables |`n"
  "`${WinPE Workspace Folder Name}      = $([System.Char]39)%_WinPE Workspace Folder Name_%$([System.Char]39)`n"
  "`${explorer.exe Owner}               = $([System.Char]39)%_explorer_owner_%$([System.Char]39)`n"
  "`${WinPE Image Creation Parent Path} = $([System.Char]39)%_WinPE Image Creation Parent Path_%$([System.Char]39)`n"
  "`$ProjectTitle                          = $([System.Char]39)%_ProjectTitle_%$([System.Char]39)`n"
  "`$__DirectoryForDscConfigs           = $([System.Char]39)%___DirectoryForDscConfigs_%$([System.Char]39)`n"
  "`${.CommonItems}                     = $([System.Char]39)%_.CommonItems_%$([System.Char]39)`n"
  "`n"
  "Set-ExecutionPolicy -ExecutionPolicy $([System.Char]39)RemoteSigned$([System.Char]39) -Scope $([System.Char]39)Process$([System.Char]39) -Force`n"
  ". $([System.Char]34)`${.CommonItems}\..\`$ProjectTitle\output\`$ProjectTitle\usbDscInstructions\`$ProjectTitle\Base\5.1\Computer Info Lite.ps1$([System.Char]34)`n"
  ". $([System.Char]34)`${.CommonItems}\..\`$ProjectTitle\output\`$ProjectTitle\usbDscInstructions\`$ProjectTitle\Base\5.1\Location - Culture - Geography.ps1$([System.Char]34)`n"
  "`${Cultures Defined} = Import-CliXml -Path $([System.Char]34)`${.CommonItems}\Cultures Defined.clixml$([System.Char]34)`n"
  "`${Cultures Excluded} = `${Cultures Defined}.Where({`$_ -ne `${UserLocale}})`n"
  "#endregion`n"
  "& {`n"
  "  #region | New Precursor Volume for eventual WinPE |`n"
  "  `${Uncleared usbDeployOS Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    `$_.FriendlyName -eq $([System.Char]34)${usbDeployOS FriendlyName}$([System.Char]34) -and $([System.Char]96)`n"
  "    `$_.SerialNumber -eq $([System.Char]34)${usbDeployOS SerialNumber}$([System.Char]34) -and $([System.Char]96)`n"
  "    `$_.UniqueId     -eq $([System.Char]34)${usbDeployOS UniqueId Raw}$([System.Char]34)`n"
  "  }`n"
  "`n"
  "  #`${usbDeployOS Disk CIM Instance} = `${Uncleared usbDeployOS Disk CIM Instance} | Clear-Disk -RemoveData -RemoveOEM -Confirm:`$false -Verbose:`$true -PassThru`n"
  "  `${Uncleared usbDeployOS Disk CIM Instance} | ForEach-Object -Process {`n"
  "    `$DiskNumber = `$_.Number`n"
  "    try {`n"
  "      `$InputHT = @{`n"
  "        Number      = `$DiskNumber`n"
  "        RemoveData  = `$true`n"
  "        RemoveOEM   = `$true`n"
  "        Confirm     = `$false`n"
  "        Verbose     = `$true`n"
  "        PassThru    = `$true`n"
  "        ErrorAction = $([System.Char]39)Stop$([System.Char]39)`n"
  "      }`n"
  "      `${Cleared usbDeployOS Disk CIM Instance} = Clear-Disk @InputHT`n"
  "      Set-Disk -Number `${Cleared usbDeployOS Disk CIM Instance}.Number -PartitionStyle $([System.Char]39)MBR$([System.Char]39) -Verbose:`$true -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
  "    } catch {`n"
  "      `$InputHT = @{`n"
  "        Number         = `$DiskNumber`n"
  "        PartitionStyle = $([System.Char]39)MBR$([System.Char]39)`n"
  "        Confirm        = `$false`n"
  "        Verbose        = `$true`n"
  "        PassThru       = `$true`n"
  "        ErrorAction    = $([System.Char]39)Stop$([System.Char]39)`n"
  "      }`n"
  "      `${Cleared usbDeployOS Disk CIM Instance} = Initialize-Disk @InputHT`n"
  "    }`n"
  "  }`n"
  "  `${usbDeployOS Disk CIM Instance} = Get-Disk -Number `${Cleared usbDeployOS Disk CIM Instance}.Number`n"
  "`n"
  "  #`${usbDeployOS Disk CIM Instance} | Set-Disk -PartitionStyle $([System.Char]39)MBR$([System.Char]39) -Verbose:`$true`n"
  "  `${WinPE Partition Size} = 1GB`n"
  "  `${MBR Partition 1 on usbDeployOS Disk CIM Instance} = `${usbDeployOS Disk CIM Instance} | New-Partition -Size (`${WinPE Partition Size}) -AssignDriveLetter -MbrType $([System.Char]39)FAT32$([System.Char]39) -Verbose:`$true`n"
  "`n"
  "  # The volume on the WinPE partition must be FAT32-formatted: `n"
  "  `$NewFileSystemLabel = $([System.Char]39)PRE_WINPE$([System.Char]39)`n"
  "  `${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance} = Format-Volume -FileSystem $([System.Char]39)FAT32$([System.Char]39) -DriveLetter `${MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter -NewFileSystemLabel `$NewFileSystemLabel -Verbose:`$true`n"
  "  `${WinPE Volume Drive Letter} = [System.String]`${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  <# NOTE! |`n"
  "    # The indented code directly below does not resolve any volume letters because at this point $([System.Char]39)PRE_WINPE$([System.Char]39) is a partition, and not a volume: `n"
  "      `${WinPE Volume} = Get-Volume -FriendlyName `$NewFileSystemLabel -Verbose:`$true; `n"
  "      `${WinPE Bootable USB Volume Letter} = `${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  #>`n"
  "  #endregion`n"
  "  #region | New volume for eventual Server25 |`n"
  "  # The remaining space can be NTFS. It will hold an extracted iso with setup.exe at the root. `n"
  "  `${MBR Partition 2 on usbDeployOS Disk CIM Instance} = `${usbDeployOS Disk CIM Instance} | New-Partition -Size 14GB -AssignDriveLetter -MbrType $([System.Char]39)IFS$([System.Char]39) -Verbose:`$true`n"
  "  `$NewFileSystemLabel = $([System.Char]39)Server25$([System.Char]39)`n"
  "  `${Server25 Volume on MBR Partition 2 on usbDeployOS Disk CIM Instance} = Format-Volume -FileSystem $([System.Char]39)NTFS$([System.Char]39) -DriveLetter `${MBR Partition 2 on usbDeployOS Disk CIM Instance}.DriveLetter -NewFileSystemLabel `$NewFileSystemLabel -Verbose:`$true`n"
  "  `${usbDeployOS Volume Drive Letter} = [System.String]`${Server25 Volume on MBR Partition 2 on usbDeployOS Disk CIM Instance}.DriveLetter + $([System.Char]39):$([System.Char]39)`n"
  "  #endregion`n"
  "  #region | Unmodified WinPE |`n"
  "  `${WinPE x64 Tools Path} = $([System.Char]34)`${env:ProgramFiles(x86)}\Windows Kits\10\Assessment and Deployment Kit\Windows Preinstallation Environment\amd64$([System.Char]34)`n"
  "  `${ADK x64 Tools Path} = Resolve-Path -Path $([System.Char]34)`${WinPE x64 Tools Path}\..\..\Deployment Tools\amd64$([System.Char]34) | Select-Object -ExpandProperty $([System.Char]39)Path$([System.Char]39)`n"
  "`n"
  "  # Define directory that contains unmodified files for WinPE ISO file generation`n"
  "  `${WinPE Image Creation Parent Folder} = try {`n"
  "    Get-Item -Path `${WinPE Image Creation Parent Path} -ErrorAction $([System.Char]39)Stop$([System.Char]39)`n"
  "  } catch {`n"
  "    New-Item -Path `${WinPE Image Creation Parent Path} -ItemType $([System.Char]39)Directory$([System.Char]39) -Force`n"
  "  }`n"
  "  `${WinPE Image Creation Path} = $([System.Char]34)`${WinPE Image Creation Parent Path}\`${WinPE Workspace Folder Name}$([System.Char]34)`n"
  "  `${WinPE Default boot.wim Extracted Folder Path} = $([System.Char]34)`${WinPE Image Creation Path}\.Default boot.wim File Extracted$([System.Char]34)`n"
  "`n"
  "  <# Do what copype.cmd does, but with PowerShell |`n"
  "    `$KitsRoot      = $([System.Char]34)C:\Program Files (x86)\Windows Kits\10$([System.Char]34)`n"
  "    `$TEMPL         = $([System.Char]39)media$([System.Char]39)`n"
  "    `$BOOTBINS      = $([System.Char]39)bootbins$([System.Char]39)`n"
  "    `$WINPE_ARCH    = `$env:PROCESSOR_ARCHITECTURE`n"
  "    `$WinPERoot     = $([System.Char]34)`$KitsRoot\Assessment and Deployment Kit\Windows Preinstallation Environment$([System.Char]34)`n"
  "    `$SOURCE        = $([System.Char]34)`$WinPERoot\`$WINPE_ARCH$([System.Char]34)`n"
  "    `$DandIRoot     = $([System.Char]34)`$KitsRoot\Assessment and Deployment Kit\Deployment Tools$([System.Char]34)`n"
  "    `$OSCDImgRoot   = $([System.Char]34)`$DandIRoot\`$WINPE_ARCH\Oscdimg$([System.Char]34)`n"
  "    `$FWFILESROOT   = Resolve-Path -Path $([System.Char]34)`$OSCDImgRoot\..\..\`$WINPE_ARCH\Oscdimg$([System.Char]34) | Select-Object -ExpandProperty $([System.Char]39)Path$([System.Char]39)`n"
  "    `$DEST          = `${WinPE Default boot.wim Extracted Folder Path}`n"
  "    `$WIMSOURCEPATH = $([System.Char]34)`$SOURCE\en-us\winpe.wim$([System.Char]34)`n"
  "    `$DISMRoot      = $([System.Char]34)`$DandIRoot\`$WINPE_ARCH\DISM$([System.Char]34)`n"
  "`n"
  "    `$path = $([System.Char]34)`$DEST\`$TEMPL$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$path = $([System.Char]34)`$DEST\mount$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$path = $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    echo $([System.Char]39)Staging media files...$([System.Char]39)`n"
  "    # Copy the boot files and WinPE WIM to the destination location.`n"
  "    # /h Hidden and system files.`n"
  "    # /e Copy dirs and subdirs, including empty ones.`n"
  "    # /r Overwrite read-only files.`n"
  "    # /k Copies attributes. xcopy.exe without /k will reset read-only attributes.`n"
  "    # /y Suppresses prompt for confirmation to overwrite an existing destination file.`n"
  "    xcopy.exe /herky $([System.Char]34)`$SOURCE\Media$([System.Char]34) $([System.Char]34)`$DEST\`$TEMPL\$([System.Char]34)`n"
  "    `$path = $([System.Char]34)`$DEST\`$TEMPL\sources$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    copy `$WIMSOURCEPATH $([System.Char]34)`$folder\boot.wim$([System.Char]34) `n"
  "`n"
  "    echo $([System.Char]34)Mount the WinPE WIM file:$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Mount-Image /ImageFile:$([System.Char]34)`$folder\boot.wim$([System.Char]34) /Index:1 /MountDir:$([System.Char]34)`$DEST\mount$([System.Char]34) /ReadOnly`n"
  "`n"
  "    #echo $([System.Char]34)Copy 2011 signed boot manager for later use$([System.Char]34)`n"
  "    #copy $([System.Char]34)`$DEST\mount\Windows\Boot\EFI\bootmgfw.efi$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "`n"
  "    echo $([System.Char]34)Copy 2023 signed BOOT MANAGER for later use$([System.Char]34)`n"
  "    copy $([System.Char]34)`$DEST\mount\Windows\Boot\EFI\bootmgfw_EX.efi$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "`n"
  "    echo $([System.Char]39)Copy the BOOT SECTOR files from mounted .wim to enable booting & ISO creation:$([System.Char]39)`n"
  "    # UEFI boot uses efisys.bin and efisys_EX.bin`n"
  "    copy $([System.Char]34)`$FWFILESROOT\efisys.bin$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "    copy $([System.Char]34)`$FWFILESROOT\efisys_noprompt.bin$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "    copy $([System.Char]34)`$FWFILESROOT\efisys_EX.bin$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "    copy $([System.Char]34)`$FWFILESROOT\efisys_noprompt_EX.bin$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "`n"
  "    # BIOS boot uses etfsboot.com`n"
  "    #copy $([System.Char]34)`$FWFILESROOT\etfsboot.com$([System.Char]34) $([System.Char]34)`$DEST\`$BOOTBINS$([System.Char]34)`n"
  "    echo $([System.Char]34)Unmounting $([System.Char]39)`$DEST\`$TEMPL\sources\boot.wim$([System.Char]39)$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Unmount-Image /MountDir:$([System.Char]34)`$DEST\mount$([System.Char]34) /Discard`n"
  "  #>`n"
  "`n"
  "  <# No need to create this folder of the extracted WinPE.wim file |`n"
  "    # Extracts boot.wim (the WinPE image file) and copies into $([System.Char]39).\.Default boot.wim File Extracted\$([System.Char]39). `n"
  "    copype.cmd .\amd64\ `${WinPE Default boot.wim Extracted Folder Path}`n"
  "  #>`n"
  "  `n"
  "  #region | Deprecated |`n"
  "  <#`n"
  "    `${CopyPE Amd64 Folder Path} = Join-Path -Path (Split-Path -Path `${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath $([System.Char]39)amd64$([System.Char]39)`n"
  "    copype.cmd .\amd64\ `${CopyPE Amd64 Folder Path}`n"
  "    `${CopyPE arm64 Folder Path} = Join-Path -Path (Split-Path -Path `${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath $([System.Char]39)arm64$([System.Char]39)`n"
  "    copype.cmd .\arm64\ `${CopyPE arm64 Folder Path}`n"
  "  #>`n"
  "`n"
  "  <#`n"
  "    `${CopyPE x86 Folder Path} = Join-Path -Path (Split-Path -Path `${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath $([System.Char]39)x86$([System.Char]39)`n"
  "    copype.cmd .\x86\ `${CopyPE x86 Folder Path}`n"
  "    `${CopyPE arm Folder Path} = Join-Path -Path (Split-Path -Path `${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath $([System.Char]39)arm$([System.Char]39)`n"
  "    copype.cmd .\arm\ `${CopyPE arm Folder Path}`n"
  "  #>`n"
  "  #endregion`n"
  "`n"
  "  <# No need to create this .iso file of WinPE |`n"
  "    # Write to disk an .iso file of an original, unmodified instance of WinPE`n"
  "    `$path = $([System.Char]34)`${WinPE Image Creation Path}\Default$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    MakeWinPeMedia.cmd /ISO `${WinPE Default boot.wim Extracted Folder Path} $([System.Char]34)`$folder\WinPE.iso$([System.Char]34) /bootex`n"
  "  #>`n"
  "  #endregion`n"
  "  #region | Custom WinPE |`n"
  "  `${WinPE Updated boot.wim Extracted Folder Path} = $([System.Char]34)`${WinPE Image Creation Parent Folder}\`${WinPE Workspace Folder Name}\.Updated boot.wim File Extracted$([System.Char]34)`n"
  "  `$IsPresent = Test-Path -Path `${WinPE Updated boot.wim Extracted Folder Path}`n"
  "  if (-not `$IsPresent) {`n"
  "    copype.cmd .\amd64\ `${WinPE Updated boot.wim Extracted Folder Path}`n"
  "    `${Mount Directory Path} = $([System.Char]34)`${WinPE Image Creation Parent Folder}\`${WinPE Workspace Folder Name}\Outside Mount$([System.Char]34)`n"
  "    `$path = `${Mount Directory Path}; `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$lang = $([System.Char]34)`${UserLocale}$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Mount-Image /ImageFile:$([System.Char]34)`${WinPE Updated boot.wim Extracted Folder Path}\media\sources\boot.wim$([System.Char]34) /Index:1 /MountDir:$([System.Char]34)`${Mount Directory Path}$([System.Char]34)`n"
  "`n"
  "    #region | Enable Windows PowerShell support in the WinPE operating system |`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\Canary 00.txt$([System.Char]34); `$file = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)File$([System.Char]39) -Force}`n"
  "    #region | WinPE Optional Components (OCs) |`n"
  "    # start msedge.exe $([System.Char]39)https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/winpe-add-packages--optional-components-reference?view=windows-11#winpe-optional-components$([System.Char]39)`n"
  "    `$PackagePath = $([System.Char]34)`${WinPE x64 Tools Path}\WinPE_OCs$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-WMI.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-WMI_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-NetFX.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-NetFX_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-Scripting.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-Scripting_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-PowerShell.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-PowerShell_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-StorageWMI.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-StorageWMI_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-DismCmdlets.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-DismCmdlets_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-SecureStartup.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-SecureStartup_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-EnhancedStorage.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-EnhancedStorage_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-PmemCmdlets.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\`$lang\WinPE-PmemCmdlets_`$lang.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-PlatformId.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-SecureBootCmdlets.cab$([System.Char]34)`n"
  "    .\amd64\DISM\dism.exe /Add-Package /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /PackagePath:$([System.Char]34)`$PackagePath\WinPE-HSP-Driver.cab$([System.Char]34)`n"
  "    #endregion`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\Canary 05.txt$([System.Char]34); `$file = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)File$([System.Char]39) -Force}`n"
  "    #endregion`n"
  "`n"
  "    #region | Scriptoids |`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\Scriptoids$([System.Char]34)`n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    Get-ChildItem -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\..\*.clixml$([System.Char]34) | ForEach-Object -Process {Copy-Item -Path `$_.FullName -Destination $([System.Char]34)`$folder$([System.Char]34)}`n"
  "`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\00-Confirm-Correct-Hardware.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\04v1-DiskPartClean.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\04v2-DiskPartClean.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\08v2-OsDisk.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\08v1-OsDiskPart1-FourPartitions.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\16v1-DismLoad-ApplyImage.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\16v2-DismLoad-ApplyImage.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\20v1-MultiDrive-Prep.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\24v1-x2cCopyOps.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\24v2-x2cCopyOps.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\28-Firmware-Level-Settings.ps1$([System.Char]34) -Destination $([System.Char]34)`$folder$([System.Char]34)`n"
  "`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\Scriptoids\5.1$([System.Char]34)`n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$InputHT = @{`n"
  "      Path        = $([System.Char]34)`${WinPE Image Creation Parent Folder}\..\..\`$ProjectTitle\output\`$ProjectTitle\usbDscInstructions\`$ProjectTitle\Base\5.1\profile.ps1$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "    }`n"
  "    Copy-Item @InputHT`n"
  "`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\Scriptoids$([System.Char]34)`n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    `$InputHT = @{`n"
  "      Path        = $([System.Char]34)`${WinPE Image Creation Parent Folder}\..\..\`$ProjectTitle\output\`$ProjectTitle\usbDscInstructions\autounattend.xml$([System.Char]34)`n"
  "      Destination = $([System.Char]34)`$folder$([System.Char]34)`n"
  "      Force       = `$false`n"
  "    }`n"
  "    Copy-Item @InputHT`n"
  "    #endregion`n"
  "`n"
  "    #region | Use newer version of DISM in WinPE | Update Startup script to load drivers for DISM |`n"
  "    #Copy-Item -Path $([System.Char]34)`${ADK x64 Tools Path}\DISM$([System.Char]34) -Destination $([System.Char]34)`${Mount Directory Path}$([System.Char]34) -Recurse`n"
  "    `$path = $([System.Char]34)`${Mount Directory Path}\DISM$([System.Char]34); `n"
  "    `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "    robocopy $([System.Char]34)C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\DISM$([System.Char]34) $([System.Char]34)`$folder$([System.Char]34)`n"
  "    #endregion`n"
  "`n"
  "    #region | startnet.cmd > Startup Script |`n"
  "    # Best performed separately. $([System.Char]34)`${Mount Directory Path}\Windows\System32\startnet.cmd$([System.Char]34) begins with a call to wpeinit`n"
  "    # Syntax for wpeinit is simple: `n"
  "    #     Wpeinit [-unattend:<path_to_answer_file>]`n"
  "    # Example of wpeinit in action: `n"
  "    #     Wpeinit -unattend:$([System.Char]34)C:\Unattend-PE.xml$([System.Char]34)`n"
  "    # So can Startnet.cmd launch a PowerShell script? `n"
  "    # I think it can. See the Unattend setting titled Microsoft-Windows-Setup/RunSynchronous.`n"
  "    # That$([System.Char]39)s probably how the PowerShell script is going to launch.`n"
  "`n"
  "    Get-Item -Path $([System.Char]34)`${Mount Directory Path}\Windows\System32\startnet.cmd$([System.Char]34) | Rename-Item -NewName $([System.Char]39)startnet.cmd.old$([System.Char]39)`n"
  "    Move-Item -Path $([System.Char]34)`${WinPE Image Creation Parent Folder}\startnet.cmd$([System.Char]34) -Destination $([System.Char]34)`${Mount Directory Path}\Windows\System32$([System.Char]34)`n"
  "    #endregion`n"
  "`n"
  "    #region | Increase temporary storage on the RAMDisk (scratch space) | Probably not necessary |`n"
  "    .\amd64\DISM\dism.exe /Set-ScratchSpace:512 /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34)`n"
  "    #endregion`n"
  "`n"
  "    #region | Load WinPE Driver Pack Contents |`n"
  "    #`${Extracted Dell A11 folder path} = $([System.Char]34)`${WinPE Image Creation Parent Folder}\ADK + WinPE (2026-09)\WinPE Driver Packs\Dell A11$([System.Char]34)`n"
  "    `${Extracted WinPE Driver Pack Dell A11 Folder} = [System.IO.FileInfo]$([System.Char]34)`${WinPE Image Creation Parent Folder}\ADK + WinPE (2026-09)\WinPE Driver Packs\Dell A11$([System.Char]34)`n"
  "    #.\amd64\DISM\dism.exe /Add-Driver /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /Driver:`${Extracted Dell A11 folder path} /Recurse`n"
  "    .\amd64\DISM\dism.exe /Add-Driver /Image:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /Driver:$([System.Char]34)`${Extracted WinPE Driver Pack Dell A11 Folder}$([System.Char]34) /Recurse`n"
  "    #endregion`n"
  "`n"
  "    #region | Unmount the WinPE image and create media |`n"
  "    .\amd64\DISM\dism.exe /Unmount-Image /MountDir:$([System.Char]34)`${Mount Directory Path}$([System.Char]34) /Commit`n"
  "`n"
  "    # `${Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {`n"
  "    #   `$_.FriendlyName -eq $([System.Char]34)${usbDeployOS FriendlyName}$([System.Char]34) -and $([System.Char]96)`n"
  "    #   `$_.SerialNumber -eq $([System.Char]34)${usbDeployOS SerialNumber}$([System.Char]34) -and $([System.Char]96)`n"
  "    #   `$_.UniqueId     -eq $([System.Char]34)${usbDeployOS UniqueId Raw}$([System.Char]34)`n"
  "    # }`n"
  "    #`${WinPE Partition Drive Letter Precursor} = `${Disk CIM Instance} | Get-Partition | Select-Object -ExpandProperty $([System.Char]39)DriveLetter$([System.Char]39)`n"
  "    #`${WinPE Volume Drive Letter} = [System.String]`${WinPE Partition Drive Letter Precursor} + $([System.Char]39):$([System.Char]39)`n"
  "`n"
  "    MakeWinPeMedia.cmd /UFD /f `${WinPE Updated boot.wim Extracted Folder Path} `${WinPE Volume Drive Letter} /bootex`n"
  "    <# No need to create this .iso file of WinPE either |`n"
  "      `$path = $([System.Char]34)`${WinPE Image Creation Path}\Updated$([System.Char]34); `$folder = try {Get-Item -Path `$path -ErrorAction $([System.Char]39)Stop$([System.Char]39)} catch {New-Item -Path `$path -ItemType $([System.Char]39)Directory$([System.Char]39) -Force}`n"
  "      MakeWinPeMedia.cmd /ISO `${WinPE Updated boot.wim Extracted Folder Path} $([System.Char]34)`$folder\WinPE.iso$([System.Char]34) /bootex`n"
  "    #>`n"
  "    `n"
  "    Remove-Item -Path $([System.Char]34)`${Mount Directory Path}$([System.Char]34)`n"
  "    #endregion`n"
  "  }`n"
  "  #endregion`n"
  "}`n"
  "`t`t"
  #endregion

  #endregion
  #########################################-BOUNDARY-#########################################
  { # Create with ConvertTo-HereStringPrecursor |
    #region | Script-wide Variables |
    ${WinPE Workspace Folder Name}      = '%_WinPE Workspace Folder Name_%'
    ${explorer.exe Owner}               = '%_explorer_owner_%'
    ${WinPE Image Creation Parent Path} = '%_WinPE Image Creation Parent Path_%'
    $ProjectTitle                          = '%_ProjectTitle_%'
    $__DirectoryForDscConfigs           = '%___DirectoryForDscConfigs_%'
    ${.CommonItems}                     = '%_.CommonItems_%'

    Set-ExecutionPolicy -ExecutionPolicy 'RemoteSigned' -Scope 'Process' -Force
    . "${.CommonItems}\..\$ProjectTitle\output\$ProjectTitle\usbDscInstructions\$ProjectTitle\Base\5.1\Computer Info Lite.ps1"
    . "${.CommonItems}\..\$ProjectTitle\output\$ProjectTitle\usbDscInstructions\$ProjectTitle\Base\5.1\Location - Culture - Geography.ps1"
    ${Cultures Defined} = Import-CliXml -Path "${.CommonItems}\Cultures Defined.clixml"
    ${Cultures Excluded} = ${Cultures Defined}.Where({$_ -ne ${UserLocale}})
    #endregion
    & {
      #region | New Precursor Volume for eventual WinPE |
      ${Uncleared usbDeployOS Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq "${usbDeployOS FriendlyName}" -and `
        $_.SerialNumber -eq "${usbDeployOS SerialNumber}" -and `
        $_.UniqueId     -eq "${usbDeployOS UniqueId Raw}"
      }

      #${usbDeployOS Disk CIM Instance} = ${Uncleared usbDeployOS Disk CIM Instance} | Clear-Disk -RemoveData -RemoveOEM -Confirm:$false -Verbose:$true -PassThru
      ${Uncleared usbDeployOS Disk CIM Instance} | ForEach-Object -Process {
        $DiskNumber = $_.Number
        try {
          $InputHT = @{
            Number      = $DiskNumber
            RemoveData  = $true
            RemoveOEM   = $true
            Confirm     = $false
            Verbose     = $true
            PassThru    = $true
            ErrorAction = 'Stop'
          }
          ${Cleared usbDeployOS Disk CIM Instance} = Clear-Disk @InputHT
          Set-Disk -Number ${Cleared usbDeployOS Disk CIM Instance}.Number -PartitionStyle 'MBR' -Verbose:$true -ErrorAction 'Stop'
        } catch {
          $InputHT = @{
            Number         = $DiskNumber
            PartitionStyle = 'MBR'
            Confirm        = $false
            Verbose        = $true
            PassThru       = $true
            ErrorAction    = 'Stop'
          }
          ${Cleared usbDeployOS Disk CIM Instance} = Initialize-Disk @InputHT
        }
      }
      ${usbDeployOS Disk CIM Instance} = Get-Disk -Number ${Cleared usbDeployOS Disk CIM Instance}.Number

      #${usbDeployOS Disk CIM Instance} | Set-Disk -PartitionStyle 'MBR' -Verbose:$true
      ${WinPE Partition Size} = 1GB
      ${MBR Partition 1 on usbDeployOS Disk CIM Instance} = ${usbDeployOS Disk CIM Instance} | New-Partition -Size (${WinPE Partition Size}) -AssignDriveLetter -MbrType 'FAT32' -Verbose:$true

      # The volume on the WinPE partition must be FAT32-formatted: 
      $NewFileSystemLabel = 'PRE_WINPE'
      ${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance} = Format-Volume -FileSystem 'FAT32' -DriveLetter ${MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter -NewFileSystemLabel $NewFileSystemLabel -Verbose:$true
      ${WinPE Volume Drive Letter} = [System.String]${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter + ':'
      <# NOTE! |
        # The indented code directly below does not resolve any volume letters because at this point 'PRE_WINPE' is a partition, and not a volume: 
          ${WinPE Volume} = Get-Volume -FriendlyName $NewFileSystemLabel -Verbose:$true; 
          ${WinPE Bootable USB Volume Letter} = ${WinPE Volume on MBR Partition 1 on usbDeployOS Disk CIM Instance}.DriveLetter + ':'
      #>
      #endregion
      #region | New volume for eventual Server25 |
      # The remaining space can be NTFS. It will hold an extracted iso with setup.exe at the root. 
      ${MBR Partition 2 on usbDeployOS Disk CIM Instance} = ${usbDeployOS Disk CIM Instance} | New-Partition -Size 14GB -AssignDriveLetter -MbrType 'IFS' -Verbose:$true
      $NewFileSystemLabel = 'Server25'
      ${Server25 Volume on MBR Partition 2 on usbDeployOS Disk CIM Instance} = Format-Volume -FileSystem 'NTFS' -DriveLetter ${MBR Partition 2 on usbDeployOS Disk CIM Instance}.DriveLetter -NewFileSystemLabel $NewFileSystemLabel -Verbose:$true
      ${usbDeployOS Volume Drive Letter} = [System.String]${Server25 Volume on MBR Partition 2 on usbDeployOS Disk CIM Instance}.DriveLetter + ':'
      #endregion
      #region | Unmodified WinPE |
      ${WinPE x64 Tools Path} = "${env:ProgramFiles(x86)}\Windows Kits\10\Assessment and Deployment Kit\Windows Preinstallation Environment\amd64"
      ${ADK x64 Tools Path} = Resolve-Path -Path "${WinPE x64 Tools Path}\..\..\Deployment Tools\amd64" | Select-Object -ExpandProperty 'Path'

      # Define directory that contains unmodified files for WinPE ISO file generation
      ${WinPE Image Creation Parent Folder} = try {
        Get-Item -Path ${WinPE Image Creation Parent Path} -ErrorAction 'Stop'
      } catch {
        New-Item -Path ${WinPE Image Creation Parent Path} -ItemType 'Directory' -Force
      }
      ${WinPE Image Creation Path} = "${WinPE Image Creation Parent Path}\${WinPE Workspace Folder Name}"
      ${WinPE Default boot.wim Extracted Folder Path} = "${WinPE Image Creation Path}\.Default boot.wim File Extracted"

      <# Do what copype.cmd does, but with PowerShell |
        $KitsRoot      = "C:\Program Files (x86)\Windows Kits\10"
        $TEMPL         = 'media'
        $BOOTBINS      = 'bootbins'
        $WINPE_ARCH    = $env:PROCESSOR_ARCHITECTURE
        $WinPERoot     = "$KitsRoot\Assessment and Deployment Kit\Windows Preinstallation Environment"
        $SOURCE        = "$WinPERoot\$WINPE_ARCH"
        $DandIRoot     = "$KitsRoot\Assessment and Deployment Kit\Deployment Tools"
        $OSCDImgRoot   = "$DandIRoot\$WINPE_ARCH\Oscdimg"
        $FWFILESROOT   = Resolve-Path -Path "$OSCDImgRoot\..\..\$WINPE_ARCH\Oscdimg" | Select-Object -ExpandProperty 'Path'
        $DEST          = ${WinPE Default boot.wim Extracted Folder Path}
        $WIMSOURCEPATH = "$SOURCE\en-us\winpe.wim"
        $DISMRoot      = "$DandIRoot\$WINPE_ARCH\DISM"

        $path = "$DEST\$TEMPL"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $path = "$DEST\mount"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $path = "$DEST\$BOOTBINS"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        echo 'Staging media files...'
        # Copy the boot files and WinPE WIM to the destination location.
        # /h Hidden and system files.
        # /e Copy dirs and subdirs, including empty ones.
        # /r Overwrite read-only files.
        # /k Copies attributes. xcopy.exe without /k will reset read-only attributes.
        # /y Suppresses prompt for confirmation to overwrite an existing destination file.
        xcopy.exe /herky "$SOURCE\Media" "$DEST\$TEMPL\"
        $path = "$DEST\$TEMPL\sources"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        copy $WIMSOURCEPATH "$folder\boot.wim" 

        echo "Mount the WinPE WIM file:"
        .\amd64\DISM\dism.exe /Mount-Image /ImageFile:"$folder\boot.wim" /Index:1 /MountDir:"$DEST\mount" /ReadOnly

        #echo "Copy 2011 signed boot manager for later use"
        #copy "$DEST\mount\Windows\Boot\EFI\bootmgfw.efi" "$DEST\$BOOTBINS"

        echo "Copy 2023 signed BOOT MANAGER for later use"
        copy "$DEST\mount\Windows\Boot\EFI\bootmgfw_EX.efi" "$DEST\$BOOTBINS"

        echo 'Copy the BOOT SECTOR files from mounted .wim to enable booting & ISO creation:'
        # UEFI boot uses efisys.bin and efisys_EX.bin
        copy "$FWFILESROOT\efisys.bin" "$DEST\$BOOTBINS"
        copy "$FWFILESROOT\efisys_noprompt.bin" "$DEST\$BOOTBINS"
        copy "$FWFILESROOT\efisys_EX.bin" "$DEST\$BOOTBINS"
        copy "$FWFILESROOT\efisys_noprompt_EX.bin" "$DEST\$BOOTBINS"

        # BIOS boot uses etfsboot.com
        #copy "$FWFILESROOT\etfsboot.com" "$DEST\$BOOTBINS"
        echo "Unmounting '$DEST\$TEMPL\sources\boot.wim'"
        .\amd64\DISM\dism.exe /Unmount-Image /MountDir:"$DEST\mount" /Discard
      #>

      <# No need to create this folder of the extracted WinPE.wim file |
        # Extracts boot.wim (the WinPE image file) and copies into '.\.Default boot.wim File Extracted\'. 
        copype.cmd .\amd64\ ${WinPE Default boot.wim Extracted Folder Path}
      #>
      
      #region | Deprecated |
      <#
        ${CopyPE Amd64 Folder Path} = Join-Path -Path (Split-Path -Path ${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath 'amd64'
        copype.cmd .\amd64\ ${CopyPE Amd64 Folder Path}
        ${CopyPE arm64 Folder Path} = Join-Path -Path (Split-Path -Path ${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath 'arm64'
        copype.cmd .\arm64\ ${CopyPE arm64 Folder Path}
      #>

      <#
        ${CopyPE x86 Folder Path} = Join-Path -Path (Split-Path -Path ${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath 'x86'
        copype.cmd .\x86\ ${CopyPE x86 Folder Path}
        ${CopyPE arm Folder Path} = Join-Path -Path (Split-Path -Path ${WinPE Default boot.wim Extracted Folder Path} -Parent) -ChildPath 'arm'
        copype.cmd .\arm\ ${CopyPE arm Folder Path}
      #>
      #endregion

      <# No need to create this .iso file of WinPE |
        # Write to disk an .iso file of an original, unmodified instance of WinPE
        $path = "${WinPE Image Creation Path}\Default"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        MakeWinPeMedia.cmd /ISO ${WinPE Default boot.wim Extracted Folder Path} "$folder\WinPE.iso" /bootex
      #>
      #endregion
      #region | Custom WinPE |
      ${WinPE Updated boot.wim Extracted Folder Path} = "${WinPE Image Creation Parent Folder}\${WinPE Workspace Folder Name}\.Updated boot.wim File Extracted"
      $IsPresent = Test-Path -Path ${WinPE Updated boot.wim Extracted Folder Path}
      if (-not $IsPresent) {
        copype.cmd .\amd64\ ${WinPE Updated boot.wim Extracted Folder Path}
        ${Mount Directory Path} = "${WinPE Image Creation Parent Folder}\${WinPE Workspace Folder Name}\Outside Mount"
        $path = ${Mount Directory Path}; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $lang = "${UserLocale}"
        .\amd64\DISM\dism.exe /Mount-Image /ImageFile:"${WinPE Updated boot.wim Extracted Folder Path}\media\sources\boot.wim" /Index:1 /MountDir:"${Mount Directory Path}"

        #region | Enable Windows PowerShell support in the WinPE operating system |
        $path = "${Mount Directory Path}\Canary 00.txt"; $file = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'File' -Force}
        #region | WinPE Optional Components (OCs) |
        # start msedge.exe 'https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/winpe-add-packages--optional-components-reference?view=windows-11#winpe-optional-components'
        $PackagePath = "${WinPE x64 Tools Path}\WinPE_OCs"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-WMI.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-WMI_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-NetFX.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-NetFX_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-Scripting.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-Scripting_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-PowerShell.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-PowerShell_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-StorageWMI.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-StorageWMI_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-DismCmdlets.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-DismCmdlets_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-SecureStartup.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-SecureStartup_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-EnhancedStorage.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-EnhancedStorage_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-PmemCmdlets.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\$lang\WinPE-PmemCmdlets_$lang.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-PlatformId.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-SecureBootCmdlets.cab"
        .\amd64\DISM\dism.exe /Add-Package /Image:"${Mount Directory Path}" /PackagePath:"$PackagePath\WinPE-HSP-Driver.cab"
        #endregion
        $path = "${Mount Directory Path}\Canary 05.txt"; $file = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'File' -Force}
        #endregion

        #region | Scriptoids |
        $path = "${Mount Directory Path}\Scriptoids"
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        Get-ChildItem -Path "${WinPE Image Creation Parent Folder}\..\*.clixml" | ForEach-Object -Process {Copy-Item -Path $_.FullName -Destination "$folder"}

        Move-Item -Path "${WinPE Image Creation Parent Folder}\00-Confirm-Correct-Hardware.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\02-MachineScopeExecPol-FwCheck-PreDiskOps.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\04v1-DiskPartClean.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\04v2-DiskPartClean.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\08v2-OsDisk.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\08v1-OsDiskPart1-FourPartitions.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\12v1-OsDiskPart2-Recovery-Partition-GPT-Attributes.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\16v1-DismLoad-ApplyImage.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\16v2-DismLoad-ApplyImage.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\20v1-MultiDrive-Prep.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\24v1-x2cCopyOps.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\24v2-x2cCopyOps.ps1" -Destination "$folder"
        Move-Item -Path "${WinPE Image Creation Parent Folder}\28-Firmware-Level-Settings.ps1" -Destination "$folder"

        $path = "${Mount Directory Path}\Scriptoids\5.1"
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $InputHT = @{
          Path        = "${WinPE Image Creation Parent Folder}\..\..\$ProjectTitle\output\$ProjectTitle\usbDscInstructions\$ProjectTitle\Base\5.1\profile.ps1"
          Destination = "$folder"
          Force       = $false
        }
        Copy-Item @InputHT

        $path = "${Mount Directory Path}\Scriptoids"
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        $InputHT = @{
          Path        = "${WinPE Image Creation Parent Folder}\..\..\$ProjectTitle\output\$ProjectTitle\usbDscInstructions\autounattend.xml"
          Destination = "$folder"
          Force       = $false
        }
        Copy-Item @InputHT
        #endregion

        #region | Use newer version of DISM in WinPE | Update Startup script to load drivers for DISM |
        #Copy-Item -Path "${ADK x64 Tools Path}\DISM" -Destination "${Mount Directory Path}" -Recurse
        $path = "${Mount Directory Path}\DISM"; 
        $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
        robocopy "C:\Program Files (x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\DISM" "$folder"
        #endregion

        #region | startnet.cmd > Startup Script |
        # Best performed separately. "${Mount Directory Path}\Windows\System32\startnet.cmd" begins with a call to wpeinit
        # Syntax for wpeinit is simple: 
        #     Wpeinit [-unattend:<path_to_answer_file>]
        # Example of wpeinit in action: 
        #     Wpeinit -unattend:"C:\Unattend-PE.xml"
        # So can Startnet.cmd launch a PowerShell script? 
        # I think it can. See the Unattend setting titled Microsoft-Windows-Setup/RunSynchronous.
        # That's probably how the PowerShell script is going to launch.

        Get-Item -Path "${Mount Directory Path}\Windows\System32\startnet.cmd" | Rename-Item -NewName 'startnet.cmd.old'
        Move-Item -Path "${WinPE Image Creation Parent Folder}\startnet.cmd" -Destination "${Mount Directory Path}\Windows\System32"
        #endregion

        #region | Increase temporary storage on the RAMDisk (scratch space) | Probably not necessary |
        .\amd64\DISM\dism.exe /Set-ScratchSpace:512 /Image:"${Mount Directory Path}"
        #endregion

        #region | Load WinPE Driver Pack Contents |
        #${Extracted Dell A11 folder path} = "${WinPE Image Creation Parent Folder}\ADK + WinPE (2026-09)\WinPE Driver Packs\Dell A11"
        ${Extracted WinPE Driver Pack Dell A11 Folder} = [System.IO.FileInfo]"${WinPE Image Creation Parent Folder}\ADK + WinPE (2026-09)\WinPE Driver Packs\Dell A11"
        #.\amd64\DISM\dism.exe /Add-Driver /Image:"${Mount Directory Path}" /Driver:${Extracted Dell A11 folder path} /Recurse
        .\amd64\DISM\dism.exe /Add-Driver /Image:"${Mount Directory Path}" /Driver:"${Extracted WinPE Driver Pack Dell A11 Folder}" /Recurse
        #endregion

        #region | Unmount the WinPE image and create media |
        .\amd64\DISM\dism.exe /Unmount-Image /MountDir:"${Mount Directory Path}" /Commit

        # ${Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        #   $_.FriendlyName -eq "${usbDeployOS FriendlyName}" -and `
        #   $_.SerialNumber -eq "${usbDeployOS SerialNumber}" -and `
        #   $_.UniqueId     -eq "${usbDeployOS UniqueId Raw}"
        # }
        #${WinPE Partition Drive Letter Precursor} = ${Disk CIM Instance} | Get-Partition | Select-Object -ExpandProperty 'DriveLetter'
        #${WinPE Volume Drive Letter} = [System.String]${WinPE Partition Drive Letter Precursor} + ':'

        MakeWinPeMedia.cmd /UFD /f ${WinPE Updated boot.wim Extracted Folder Path} ${WinPE Volume Drive Letter} /bootex
        <# No need to create this .iso file of WinPE either |
          $path = "${WinPE Image Creation Path}\Updated"; $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
          MakeWinPeMedia.cmd /ISO ${WinPE Updated boot.wim Extracted Folder Path} "$folder\WinPE.iso" /bootex
        #>
        
        Remove-Item -Path "${Mount Directory Path}"
        #endregion
      }
      #endregion
    }
  } | Out-Null
  #########################################-BOUNDARY-#########################################
) -join ''

${Bootable USB with PowerShell-enabled WinPE Command Here-String} = ${Bootable USB with PowerShell-enabled WinPE Command Here-String Precursor} `
  -replace '%_WinPE Workspace Folder Name_%',${WinPE Workspace Folder Name} `
  -replace '%_explorer_owner_%',${explorer.exe Owner} `
  -replace '%_WinPE Image Creation Parent Path_%',${WinPE Image Creation Parent Path} `
  -replace '%_ProjectTitle_%',$ProjectTitle `
  -replace '%___DirectoryForDscConfigs_%',$__DirectoryForDscConfigs `
  -replace '%_\.CommonItems_%',${env:.CommonItems}
${Bootable USB with PowerShell-enabled WinPE Command} = [ScriptBlock]::Create(${Bootable USB with PowerShell-enabled WinPE Command Here-String})
${Bootable USB with PowerShell-enabled WinPE Script Path} = "${WinPE Image Creation Parent Folder}\Bootable USB with PowerShell-enabled WinPE Script.ps1"
Set-Content -Path ${Bootable USB with PowerShell-enabled WinPE Script Path} -Value (${Bootable USB with PowerShell-enabled WinPE Command Here-String})

$WorkingDirectory = "${env:ProgramFiles(x86)}\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools"
return @{
  'Bootable USB with PowerShell-enabled WinPE Script Path' = ${Bootable USB with PowerShell-enabled WinPE Script Path}
  WorkingDirectory                                         = $WorkingDirectory
  'WinPE Image Creation Parent Folder'                     = ${WinPE Image Creation Parent Folder}
}
#endregion
