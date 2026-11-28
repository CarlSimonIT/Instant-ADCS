#Requires -Version 7.4
#Requires -PSEdition Core

Unlock-BwCli -Verbose
$ProjectTitle = Import-CliXml -Path "$PSScriptRoot\..\..\..\.CommonItems\ProjectTitle.clixml"

$QltFile = Get-ChildItem -Path "$PSScriptRoot\..\..\..\.CommonItems\Quick Lookup Table for $ProjectTitle *.csv" `
| Sort-Object `
| Select-Object -Last 1
${Quick Lookup Table} = Import-Csv -Path $QltFile.FullName

${Bitwarden Account Password Title} = "!Bitwarden Account Password-DELETE THIS"
$EncryptedObject = Get-StoredCredential -Target ${Bitwarden Account Password Title}
$EncryptedPassword = $EncryptedObject.Password
Unlock-SecretVault -Name $ProjectTitle -Password $EncryptedPassword

foreach ($un in ${Quick Lookup Table}.UserName) {
  if (-not (Get-StoredCredential -Target $un)) {
    $HT = @{
      Target         = $un
      UserName       = $un
      SecurePassword = ${Quick Lookup Table}.Where({$_.username -eq $un}).id | Get-Secret -Vault $ProjectTitle | Select-Object -ExpandProperty 'password'
      #Comment        = "No comment"
      Comment        = ${Quick Lookup Table}.Where({$_.username -eq $un}).notes
      Type           = "Generic"
      Persist        = 'LocalMachine' 
      # A credential is not exportable to .crd file if Persist = 'Session'.
      # Most of 2026-10-29 was lost troubleshooting why importing a .crd file resulted in no restored credentials. 
    }
    New-StoredCredential @HT
  }
}