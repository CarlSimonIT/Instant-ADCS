
#region | Ensure target 'output' directory is present in project root |
$ProjectTitle = Import-CliXml -Path "$PSScriptRoot\..\..\.CommonItems\ProjectTitle.clixml"

$ParentPath = Resolve-Path -Path "$PSScriptRoot\.." | Select-Object -ExpandProperty 'Path'
$NewPath = Join-Path -Path $ParentPath -ChildPath "output\$ProjectTitle"
$NewFolderPath = [System.IO.DirectoryInfo]$NewPath

$IsPresent = Test-Path -Path "$NewFolderPath"
if ($IsPresent) {
  . "$PSScriptRoot\..\Base\5.1\Static\Lightweight Functions.ps1"
  $DateVar = Call-DateVar
  Get-Item -Path $NewFolderPath | Rename-Item -NewName "$ProjectTitle $DateVar"
}

${New Windows PowerShell Base Folder Path} = Join-Path -Path "$NewFolderPath" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"
${New Windows PowerShell Base Folder PARTIAL Path} = Join-Path -Path "output\$ProjectTitle" -ChildPath "usbDscInstructions\$ProjectTitle\Base\5.1"

${New Windows PowerShell Base Folder} = try {
  Get-Item -Path ${New Windows PowerShell Base Folder Path} -ErrorAction 'Stop'
} catch {
  New-Item -Path ${New Windows PowerShell Base Folder Path} -ItemType 'Directory' -Force
}
#endregion

