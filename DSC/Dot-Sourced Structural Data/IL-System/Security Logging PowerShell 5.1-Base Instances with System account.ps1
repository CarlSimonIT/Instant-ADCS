<# References |
  start msedge.exe 'https://www.tenable.com/audits/items/CIS_DC_SERVER_2012_Level_1_v3.0.0.audit:1560c42103528495b35566acd4c2dcfa'
  notepad.exe "C:\Windows\System32\WindowsPowerShell\v1.0\en-US\about_Logging.help.txt"
  notepad.exe "C:\Windows\System32\WindowsPowerShell\v1.0\en-US\about_Eventlogs.help.txt"
  start msedge.exe 'https://github.com/dsccommunity/SecurityPolicyDsc'
  start msedge.exe 'https://github.com/dsccommunity/AuditPolicyDsc'
  start msedge.exe 'https://gpedit.tplant.com.au/en-us/policy/Microsoft.Policies.PowerShell/EnableTranscripting/'
#>

<# Confirm PowerShell Engine logging functionality |
  $Milliseconds = 2*60*60*1000
  $EventID = 400
  $file = New-TemporaryFile
  $XmlFile = Rename-Item -Path "$file" -NewName $($file.BaseName + '.xml') -PassThru
  $XmlWriterSettings = [System.Xml.XmlWriterSettings]::New()
  $XmlWriterSettings.OmitXmlDeclaration = $true
  $XmlWriterSettings.NewLineOnAttributes = $false
  $XmlWriterSettings.Indent = $true
  $XmlWriter = [System.Xml.XmlWriter]::Create($XmlFile.FullName,$XmlWriterSettings)
  $XmlWriter.WriteStartDocument()
    $XmlWriter.WriteStartElement('QueryList')
      $XmlWriter.WriteStartElement('Query')
        $XmlWriter.WriteAttributeString('Id','0')
        $XmlWriter.WriteAttributeString('Path','Windows PowerShell')
        $XmlWriter.WriteStartElement('Select')
          $XmlWriter.WriteAttributeString('Path','Windows PowerShell')
          $XmlWriter.WriteString("*[System[(Level=0 or Level=1 or Level=2 or Level=3 or Level=4 or Level=5) and (EventID=$EventID) and TimeCreated[timediff(@SystemTime) <= $Milliseconds]]]")
        $XmlWriter.WriteEndElement()
      $XmlWriter.WriteEndElement()
    $XmlWriter.WriteEndElement()
  $XmlWriter.WriteEndDocument()
  $XmlWriter.Close()
  $XmlDocument = [System.Xml.XmlDocument](Get-Content -Path $XmlFile.FullName -Raw)
  $ELRs = Get-WinEvent -FilterXml $XmlDocument
  $ELRs[0] | Format-List -Property *
#>

<# Confirm PowerShell Module logging functionality |
  $Milliseconds = 12*60*60*1000
  $EventID = 4103
  $file = New-TemporaryFile
  $XmlFile = Rename-Item -Path "$file" -NewName $($file.BaseName + '.xml') -PassThru
  $XmlWriterSettings = [System.Xml.XmlWriterSettings]::New()
  $XmlWriterSettings.OmitXmlDeclaration = $true
  $XmlWriterSettings.NewLineOnAttributes = $false
  $XmlWriterSettings.Indent = $true
  $XmlWriter = [System.Xml.XmlWriter]::Create($XmlFile.FullName,$XmlWriterSettings)
  $XmlWriter.WriteStartDocument()
    $XmlWriter.WriteStartElement('QueryList')
      $XmlWriter.WriteStartElement('Query')
        $XmlWriter.WriteAttributeString('Id','0')
        $XmlWriter.WriteAttributeString('Path','Microsoft-Windows-PowerShell/Operational')
        $XmlWriter.WriteStartElement('Select')
          $XmlWriter.WriteAttributeString('Path','Microsoft-Windows-PowerShell/Operational')
          $XmlWriter.WriteString("*[System[(Level=0 or Level=1 or Level=2 or Level=3 or Level=4 or Level=5) and (EventID=$EventID) and TimeCreated[timediff(@SystemTime) <= $Milliseconds]]]")
        $XmlWriter.WriteEndElement()
      $XmlWriter.WriteEndElement()
    $XmlWriter.WriteEndElement()
  $XmlWriter.WriteEndDocument()
  $XmlWriter.Close()
  $XmlDocument = [System.Xml.XmlDocument](Get-Content -Path $XmlFile.FullName -Raw)
  $ELRs = Get-WinEvent -FilterXml $XmlDocument
  $ELRs[0] | Format-List -Property *
#>

<# Confirm PowerShell Script Block logging functionality |
  Read-Host -Prompt 'Supply a sensitive string' -AsSecureString
  $Milliseconds = 5*1000
  $EventID = 4104
  $file = New-TemporaryFile
  $XmlFile = Rename-Item -Path "$file" -NewName $($file.BaseName + '.xml') -PassThru
  $XmlWriterSettings = [System.Xml.XmlWriterSettings]::New()
  $XmlWriterSettings.OmitXmlDeclaration = $true
  $XmlWriterSettings.NewLineOnAttributes = $false
  $XmlWriterSettings.Indent = $true
  $XmlWriter = [System.Xml.XmlWriter]::Create($XmlFile.FullName,$XmlWriterSettings)
  $XmlWriter.WriteStartDocument()
    $XmlWriter.WriteStartElement('QueryList')
      $XmlWriter.WriteStartElement('Query')
        $XmlWriter.WriteAttributeString('Id','0')
        $XmlWriter.WriteAttributeString('Path','Microsoft-Windows-PowerShell/Operational')
        $XmlWriter.WriteStartElement('Select')
          $XmlWriter.WriteAttributeString('Path','Microsoft-Windows-PowerShell/Operational')
          $XmlWriter.WriteString("*[System[(Level=0 or Level=1 or Level=2 or Level=3 or Level=4 or Level=5) and (EventID=$EventID) and TimeCreated[timediff(@SystemTime) <= $Milliseconds]]]")
        $XmlWriter.WriteEndElement()
      $XmlWriter.WriteEndElement()
    $XmlWriter.WriteEndElement()
  $XmlWriter.WriteEndDocument()
  $XmlWriter.Close()
  $XmlDocument = [System.Xml.XmlDocument](Get-Content -Path $XmlFile.FullName -Raw)
  $ELRs = Get-WinEvent -FilterXml $XmlDocument
  $ELRs[-1] | Select-Object -ExpandProperty 'Message'
#>

${Strict PowerShell 5.1 Trackers} = $Node.'Strict PowerShell 5.1 Trackers'
if ($null -ne ${Strict PowerShell 5.1 Trackers}) {
  ${Dependencys Strict PowerShell 5.1 Trackers} = [System.Collections.ArrayList]::New()

  foreach (${Strict PowerShell 5.1 Tracker} in ${Strict PowerShell 5.1 Trackers}) {
    if (
      $null -ne ${Strict PowerShell 5.1 Tracker}.Key       -and `
      $null -ne ${Strict PowerShell 5.1 Tracker}.ValueName 
    ) {
      <#
        start msedge.exe 'https://github.com/dsccommunity/xPSDesiredStateConfiguration/wiki/xRegistry'
        Get-DscResourceProperty.ps1 -ModuleName xPSDesiredStateConfiguration -ResourceName xRegistry | clip.exe

        Name                 IsKey Mandatory TypeConstraint  Values
        ----                 ----- --------- --------------  ------
        Key                   True      True String          {}
        ValueName             True      True String          {}

        Force                False     False Boolean         {}
        Hex                  False     False Boolean         {}
        ValueData            False     False StringArray     {}
        ValueType            False     False String          { Binary | DWord | ExpandString | MultiString | QWord | String }

        Ensure               False     False String          {Present | Absent}
        PsDscRunAsCredential False     False MSFT_Credential {}
        DependsOn            False     False StringArray     {}
      #>

      xRegistry ${Strict PowerShell 5.1 Tracker}.Resource_Title {
        Key                         =        [System.String]${Strict PowerShell 5.1 Tracker}.Key
        ValueName                   =        [System.String]${Strict PowerShell 5.1 Tracker}.ValueName
        ValueData                   =        [System.String]${Strict PowerShell 5.1 Tracker}.ValueData
        ValueType                   =        [System.String]${Strict PowerShell 5.1 Tracker}.ValueType
        Force                       =        [System.Boolean]${Strict PowerShell 5.1 Tracker}.Force
        Ensure                      =        [System.String]${Strict PowerShell 5.1 Tracker}.Ensure
        #PsDscRunAsCredential       =        [PSCredential]${Strict PowerShell 5.1 Tracker}.PsDscRunAsCredential
      }

      ${Dependencys Strict PowerShell 5.1 Trackers}.Add(
        [System.String]"[xRegistry]$(${Strict PowerShell 5.1 Tracker}.Resource_Title)"
      ) | Out-Null
    }
  }
}

#Delete_To_Implement_Excessive_Windows_PowerShell_Security_Logging#${Overkill PowerShell 5.1 Trackers} = $Node.'Overkill PowerShell 5.1 Trackers'
if ($null -ne ${Overkill PowerShell 5.1 Trackers}) {
  ${Dependencys Overkill PowerShell 5.1 Trackers} = [System.Collections.ArrayList]::New()

  foreach (${Overkill PowerShell 5.1 Tracker} in ${Overkill PowerShell 5.1 Trackers}) {
    if (
      $null -ne ${Overkill PowerShell 5.1 Tracker}.Key       -and `
      $null -ne ${Overkill PowerShell 5.1 Tracker}.ValueName 
    ) {
      <#
        start msedge.exe 'https://github.com/dsccommunity/xPSDesiredStateConfiguration/wiki/xRegistry'
        Get-DscResourceProperty.ps1 -ModuleName xPSDesiredStateConfiguration -ResourceName xRegistry | clip.exe

        Name                 IsKey Mandatory TypeConstraint  Values
        ----                 ----- --------- --------------  ------
        Key                   True      True String          {}
        ValueName             True      True String          {}

        Force                False     False Boolean         {}
        Hex                  False     False Boolean         {}
        ValueData            False     False StringArray     {}
        ValueType            False     False String          { Binary | DWord | ExpandString | MultiString | QWord | String }

        Ensure               False     False String          {Present | Absent}
        PsDscRunAsCredential False     False MSFT_Credential {}
        DependsOn            False     False StringArray     {}
      #>

      xRegistry ${Overkill PowerShell 5.1 Tracker}.Resource_Title {
        Key                         =        [System.String]${Overkill PowerShell 5.1 Tracker}.Key
        ValueName                   =        [System.String]${Overkill PowerShell 5.1 Tracker}.ValueName
        ValueData                   =        [System.String]${Overkill PowerShell 5.1 Tracker}.ValueData
        ValueType                   =        [System.String]${Overkill PowerShell 5.1 Tracker}.ValueType
        Force                       =        [System.Boolean]${Overkill PowerShell 5.1 Tracker}.Force
        Ensure                      =        [System.String]${Overkill PowerShell 5.1 Tracker}.Ensure
        #PsDscRunAsCredential       =        [PSCredential]${Overkill PowerShell 5.1 Tracker}.PsDscRunAsCredential
      }

      ${Dependencys Overkill PowerShell 5.1 Trackers}.Add(
        [System.String]"[xRegistry]$(${Overkill PowerShell 5.1 Tracker}.Resource_Title)"
      ) | Out-Null
    }
  }
}
