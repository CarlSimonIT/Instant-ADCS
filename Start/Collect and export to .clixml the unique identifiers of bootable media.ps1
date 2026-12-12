#Requires -Version 5.1
#Requires -PSEdition Desktop

${usbImagesApps FriendlyName} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbImagesApps FriendlyName.clixml"
${usbImagesApps SerialNumber} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbImagesApps SerialNumber.clixml"
${usbImagesApps UniqueId Raw} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbImagesApps UniqueId Raw.clixml"

${usbDscInstructions FriendlyName} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbDscInstructions FriendlyName.clixml"
${usbDscInstructions SerialNumber} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbDscInstructions SerialNumber.clixml"
${usbDscInstructions UniqueId Raw} = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\usbDscInstructions UniqueId Raw.clixml"

${External Media Eligible for OS Deployment Here-String} = @"
  Read all subsequent steps before pressing Enter to continue: 

  1. Insert removable external storage media. 
  2. Launch another instance of Windows PowerShell. 
  3. Execute the code below in that newly created session to view 
     details of removable drives eligible for OS deployment: 

      Get-Disk | Where-Object -PipelineVariable 'Disk' -FilterScript {
        `$_.BusType           -eq 'USB'     -and `
        `$_.OperationalStatus -eq 'Online'  -and `
        `$_.HealthStatus      -eq 'Healthy' -and `
        (
          `$_.FriendlyName -ne ${usbImagesApps FriendlyName} -or `
          `$_.FriendlyName -ne ${usbDscInstructions FriendlyName}
        ) -and `
        (
          `$_.SerialNumber -ne ${usbImagesApps SerialNumber} -or `
          `$_.SerialNumber -ne ${usbDscInstructions SerialNumber}
        ) -and `
        (
          `$_.UniqueId -ne ${usbImagesApps UniqueId Raw} -or `
          `$_.UniqueId -ne ${usbDscInstructions UniqueId Raw}
        )
      } | ForEach-Object -Process {
        `$DiskFriendlyName = $([System.Char]36)Disk.FriendlyName
        `$DiskUniqueId     = $([System.Char]36)Disk.UniqueId
        `$DiskSerialNumber = $([System.Char]36)Disk.SerialNumber

        Write-Host -Object "  Disk FriendlyName = '`$DiskFriendlyName'"
        Write-Host -Object "  Disk UniqueId Raw = '`$DiskUniqueId'"
        Write-Host -Object "  Disk SerialNumber = '`$DiskSerialNumber'"
        ""
      }


  4. Copy & paste the results into Notepad. 
  5. Return to this original instance of Windows PowerShell and hit Enter.

"@
""
Write-Host -Object ${External Media Eligible for OS Deployment Here-String} -ForegroundColor ([System.ConsoleColor]::Blue)
pause

${External Storage Media Note Preamble Here-String} = -join $(
  "`n"
  "  * usbDeployOS will deploy an instance of WinPE to the RAM of the bare metal computer and the scripts will take it from there.`n"
  "`n"
  "  Decide which external removable drive will be 'usbDeployOS' before pressing Enter to continue.`n"
  "`n"
)
Write-Host -Object ${External Storage Media Note Preamble Here-String} -ForegroundColor ([System.ConsoleColor]::Cyan)
pause

${External Storage Media Note Here-String} = -join $(
  "`n"
  "  Copy + paste the corresponding strings written into Notepad. `n"
  "  Be sure to include the entire displayed value, including single quotes and space characters. `n"
  "  For example: `n"
  "    PS > usbDeployOS FriendlyName: $([System.Char]39)Innostor Innostor$([System.Char]39)`n"
  "    PS > usbDeployOS UniqueId Raw: $([System.Char]39)USBSTOR\DISK&VEN_INNOSTOR&PROD_INNOSTOR&REV_1.00\197198247114293&0:DESKTOP-RDASIMT$([System.Char]39)`n"
  "    PS > usbDeployOS SerialNumber: $([System.Char]39)197198247114293$([System.Char]39)`n"
  "`n"
  "    PS > usbDeployOS FriendlyName: $([System.Char]39)INTEL SS DSC2BW180A4$([System.Char]39)`n"
  "    PS > usbDeployOS UniqueId Raw: $([System.Char]39)SCSI 1$([System.Char]39)`n"
  "    PS > usbDeployOS SerialNumber: $([System.Char]39)000012345678                                    $([System.Char]39)`n"
  "`n"
)
Write-Host -Object ${External Storage Media Note Here-String} -ForegroundColor ([System.ConsoleColor]::Cyan)



<#
 code "$env:UserProfile\GitHub\CarlSimonIT\Instant-ADCS\Start\Collect and export to .clixml the unique identifiers of removable external storage media.ps1"
#>
