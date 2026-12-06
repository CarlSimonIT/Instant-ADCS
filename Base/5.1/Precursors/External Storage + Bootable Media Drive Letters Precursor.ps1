#region | Detect Removable External Storage Media |
#region | Patterns |
#${Pattern UniqueId Raw-OLD} = '^(?<Unique_ID>.+)\:(?<Computer_Name>(?!(\d{1,15}|ANONYMOUS|BATCH|BUILTIN|DIALUP|DOMAIN|ENTERPRISE|INTERACTIVE|INTERNET|LOCAL|NETWORK|NULL|PROXY|RESTRICTED|SELF|SERVER|SERVICE|SYSTEM|USERS|WORLD)$)[a-z0-9][a-z0-9-]{1,13}[a-z0-9])$'
#${Pattern UniqueId Raw} = '^(?<Unique_ID>.+)(\:)?$'
#${Pattern UniqueId Raw} = '^(?<Unique_ID>.+)(\:.*)?$'
#${Pattern UniqueId Raw} = '^(?<Unique_ID>.+)((?<Discarded>\:.*))?$'
#${Pattern UniqueId Raw} = '^(?<Unique_ID>.+)(?<Discarded>\:.*)?$'
${Pattern UniqueId Raw} = '^(?<Unique_ID>[^:]+)(?<Discarded>\:.*)?$'
#endregion


#region | Save to variable the volume letter of the external storage containing application installation files, VHDX files, and OS images. |
${usbImagesApps FriendlyName} = '%_usbImagesApps FriendlyName_%'
${usbImagesApps UniqueId Raw} = '%_usbImagesApps UniqueId Raw_%'
${usbImagesApps UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
${usbImagesApps UniqueId} = $Matches['Unique_ID']
${usbImagesApps SerialNumber} = '%_usbImagesApps SerialNumber_%'

$disk = Get-Disk | Where-Object -FilterScript {
  $_.FriendlyName -eq    ${usbImagesApps FriendlyName}                                             -and `
  $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbImagesApps UniqueId}) -and `
  $_.SerialNumber -eq    ${usbImagesApps SerialNumber}
}
if ($null -ne $disk) {
  $partition = Get-Partition -DiskNumber $disk.Number | Select-Object -First 1
  $usbImagesApps = [System.String]$partition.DriveLetter + ":"
}
#endregion
#region | Save to variable the volume letter of the external storage containing DSC files. |
${usb1 FriendlyName} = '%_usb1 FriendlyName_%'
${usb1 UniqueId Raw} = '%_usb1 UniqueId Raw_%'
${usb1 UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
${usb1 UniqueId} = $Matches['Unique_ID']
${usb1 SerialNumber} = '%_usb1 SerialNumber_%'

$disk                = Get-Disk | Where-Object -FilterScript {
  $_.FriendlyName -eq    ${usb1 FriendlyName}                                             -and `
  $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usb1 UniqueId}) -and `
  $_.SerialNumber -eq    ${usb1 SerialNumber}
}
if ($null -ne $disk) {
  $partition = Get-Partition -DiskNumber $disk.Number | Select-Object -First 1
  $usb1 = [System.String]$partition.DriveLetter + ":"
}
#endregion
#region | Save to variable the volume letter of the external bootable media  |
${usbDeployOS FriendlyName} = '%_usbDeployOS FriendlyName_%'
${usbDeployOS UniqueId Raw} = '%_usbDeployOS UniqueId Raw_%'
${usbDeployOS UniqueId Raw} -match ${Pattern UniqueId Raw} | Out-Null
${usbDeployOS UniqueId} = $Matches['Unique_ID']
${usbDeployOS SerialNumber} = '%_usbDeployOS SerialNumber_%'

$disk                = Get-Disk | Where-Object -FilterScript {
  $_.FriendlyName -eq    ${usbDeployOS FriendlyName}                                             -and `
  $_.UniqueId     -match [System.Text.RegularExpressions.Regex]::Escape(${usbDeployOS UniqueId}) -and `
  $_.SerialNumber -eq    ${usbDeployOS SerialNumber}
}
if ($null -ne $disk) {
  $partition = Get-Partition -DiskNumber $disk.Number | Select-Object -First 1
  $usbDeployOS = [System.String]$partition.DriveLetter + ":"
}
#endregion
#endregion

