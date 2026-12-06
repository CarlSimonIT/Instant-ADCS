#region | Detect Removable External Storage Media |
#region | Patterns |
${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'
#endregion
#region | Save to variable the volume letter of the external bootable media |
${usbDeployOS FriendlyName} = '%_usbDeployOS FriendlyName_%'
${usbDeployOS UniqueId Raw} = '%_usbDeployOS UniqueId Raw_%'
${usbDeployOS UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
${usbDeployOS UniqueId} = $Matches['Unique_ID']
${usbDeployOS SerialNumber} = '%_usbDeployOS SerialNumber_%'

${usbDeployOS Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
  $_.FriendlyName -eq    ${usbDeployOS FriendlyName}                                             -and `
  $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS UniqueId}) -and `
  $_.SerialNumber -eq    ${usbDeployOS SerialNumber}
}



<#



  if ($null -ne ${usbDeployOS Disk CIM Instance}) {
    ${Volume DriveLetters Precursor} = Get-Partition -DiskNumber ${usbDeployOS Disk CIM Instance}.Number | Get-Volume | Select-Object -ExpandProperty 'DriveLetter'
    foreach (${Volume DriveLetter Precursor} in ${Volume DriveLetters Precursor}) {
      ${Volume DriveLetter} = [System.String]${Volume DriveLetter Precursor} + ':'
      $IsWindowsOS = Test-Path -Path "${Volume DriveLetter}\setup.exe"
      if ($IsWindowsOS) {
        $usbDeployOS = ${Volume DriveLetter}
      }
    }
  }



#>



#endregion

#endregion

