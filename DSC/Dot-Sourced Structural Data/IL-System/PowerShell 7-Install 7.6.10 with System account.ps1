

# Install PowerShell 7.5.11 to with /forcerestart switch to reboot
${PowerShell 7.6.10 .msi Installation} = $ConfigurationData.GCD.Apps.'PowerShell 7'.'6.10'
if ($null -ne ${PowerShell 7.6.10 .msi Installation}) {
  <#
    start msedge.exe 'https://github.com/dsccommunity/xPSDesiredStateConfiguration/wiki/xPackage'
    Get-DscResourceProperty -ModuleName 'xPSDesiredStateConfiguration' -ResourceName 'xPackage' | clip.exe

    Name                                IsKey Mandatory TypeConstraint  Values
    ----                                ----- --------- --------------  ------
    Name                                 True      True String          {}
    ProductId                            True      True String          {}
    Path                                False      True String          {}

    Arguments                           False     False String          {}
    CreateCheckRegValue                 False     False Boolean         {}
    FileHash                            False     False String          {}
    HashAlgorithm                       False     False String          { MD5 | RIPEMD160 | SHA1 | SHA256 | SHA384 | SHA512 }
    IgnoreReboot                        False     False Boolean         {}
    InstalledCheckRegHive               False     False String          { LocalMachine | CurrentUser }
    InstalledCheckRegKey                False     False String          {}
    InstalledCheckRegValueData          False     False String          {}
    InstalledCheckRegValueName          False     False String          {}
    LogPath                             False     False String          {}
    ReturnCode                          False     False UInt32Array     {}
    RunAsCredentia1                     False     False MSFT_Credential {}
    ServerCertificateValidationCallback False     False String          {}
    SignerSubject                       False     False String          {}
    SignerThumbprint                    False     False String          {}

    Credentia1                          False     False MSFT_Credential {}
    Ensure                              False     False String          { Present | Absent }
    PsDscRunAsCredentia1                False     False MSFT_Credential {}
    DependsOn                           False     False StringArray     {}
  #>
  <#
    Get-DscResourceProperty -ModuleName 'xPSDesiredStateConfiguration' -ResourceName 'xMsiPackage' | clip.exe

    Name                                IsKey Mandatory TypeConstraint  Values
    ----                                ----- --------- --------------  ------
    ProductId                            True      True String          {}
    Path                                False      True String          {}
    Arguments                           False     False String          {}
    FileHash                            False     False String          {}
    HashAlgorithm                       False     False String          {MD5 | RIPEMD160 | SHA1 | SHA256 | SHA384 | SHA512}
    IgnoreReboot                        False     False Boolean         {}
    LogPath                             False     False String          {}
    RunAsCredentia1                     False     False MSFT_Credential {}
    ServerCertificateValidationCallback False     False String          {}
    SignerSubject                       False     False String          {}
    SignerThumbprint                    False     False String          {}

    Credentia1                          False     False MSFT_Credential {}
    Ensure                              False     False String          {Present | Absent}
    PsDscRunAsCredentia1                False     False MSFT_Credential {}
    DependsOn                           False     False StringArray     {}
  #>
  <#
    Get-DscResourceProperty -ModuleName 'PSDesiredStateConfiguration' -ResourceName 'Package' | clip.exe

    Name                 IsKey Mandatory TypeConstraint  Values
    ----                 ----- --------- --------------  ------
    Name                  True      True String          {}
    ProductId             True      True String          {}
    Path                 False      True String          {}
    Arguments            False     False String          {}
    LogPath              False     False String          {}
    ReturnCode           False     False UInt32Array     {}
    Credentia1           False     False MSFT_Credential {}
    Ensure               False     False String          {Present | Absent}
    PsDscRunAsCredentia1 False     False MSFT_Credential {}
    DependsOn            False     False StringArray     {}
  #>


  xPackage ${PowerShell 7.6.10 .msi Installation}.Resource_Title {
    Name                    =   [System.String]${PowerShell 7.6.10 .msi Installation}.Name
    Path                    =   [System.String]${PowerShell 7.6.10 .msi Installation}.Path
    ProductId               =   [System.String]${PowerShell 7.6.10 .msi Installation}.ProductId
    Arguments               =   [System.String]${PowerShell 7.6.10 .msi Installation}.Arguments
    LogPath                 =   [System.String]${PowerShell 7.6.10 .msi Installation}.LogPath
    #Credential             =   [PSCredential]$Node.'pwsh Credential'.Credential
    Ensure                  =   [System.String]${PowerShell 7.6.10 .msi Installation}.Ensure
    #PsDscRunAsCredential   =   [PSCredential]$Node.'pwsh Credential'.PsDscRunAsCredential
    DependsOn               =   ${Dependencys Event Log Channel Status}
  }
}

# Enable strictest level of PowerShell 7 logging
$xRegistrys = $ConfigurationData.GCD.Pwsh7.Logging
if ($null -ne $xRegistrys) {
  foreach ($xRegistry in $xRegistrys) {
    <# xMsiPackage |
      start msedge.exe 'https://github.com/dsccommunity/xPSDesiredStateConfiguration/wiki/xMsiPackage'
      Get-DscResourceProperty -ModuleName 'xPSDesiredStateConfiguration' -ResourceName 'xMsiPackage' | clip.exe
      Get-DscResource -Module 'xPSDesiredStateConfiguration' -Name 'xMsiPackage' -Syntax | Set-Clipboard

      Name                                IsKey Mandatory TypeConstraint  Values
      ----                                ----- --------- --------------  ------
      ProductId                            True      True String          {}
      Path                                False      True String          {}

      Arguments                           False     False String          {}
      FileHash                            False     False String          {}
      HashAlgorithm                       False     False String          { MD5 | RIPEMD160 | SHA1 | SHA256 | SHA384 | SHA512 }
      IgnoreReboot                        False     False Boolean         {}
      LogPath                             False     False String          {}
      RunAsCredentia1                     False     False MSFT_Credential {}
      ServerCertificateValidationCallback False     False String          {}
      SignerSubject                       False     False String          {}
      SignerThumbprint                    False     False String          {}

      Credentia1                          False     False MSFT_Credential {}
      Ensure                              False     False String          { Present | Absent }
      PsDscRunAsCredentia1                False     False MSFT_Credential {}
      DependsOn                           False     False StringArray     {}
    #>
    <#
      start msedge.exe 'https://github.com/dsccommunity/xPSDesiredStateConfiguration/wiki/xRegistry'
      Get-DscResourceProperty -ModuleName 'xPSDesiredStateConfiguration' -ResourceName 'xRegistry' | clip.exe
      Get-DscResource -Module 'xPSDesiredStateConfiguration' -Name 'xRegistry' -Syntax | Set-Clipboard
    #>

    xRegistry $xRegistry.Resource_Title {
      Key                         =       [System.String]$xRegistry.Key
      ValueName                   =       [System.String]$xRegistry.ValueName
      ValueData                   =       [System.String]$xRegistry.ValueData
      ValueType                   =       [System.String]$xRegistry.ValueType
      Force                       =       [System.Boolean]$xRegistry.Force
      Ensure                      =       [System.String]$xRegistry.Ensure
      #PsDscRunAsCredential       =       [PSCredential]$Node.'pwsh Credential'.PsDscRunAsCredential
      DependsOn                   =       [System.String[]]@("[xPackage]$(${PowerShell 7.6.10 .msi Installation}.Resource_Title)")
    }
  }
}

${PowerShell 7 profile.ps1 for All Users All Hosts} = $Node.'PowerShell 7 profile.ps1 for All Users All Hosts'

if ($null -ne ${PowerShell 7 profile.ps1 for All Users All Hosts}) {
  File ${PowerShell 7 profile.ps1 for All Users All Hosts}.Resource_Title {
    DestinationPath           =        ${PowerShell 7 profile.ps1 for All Users All Hosts}.DestinationPath
    SourcePath                =        ${PowerShell 7 profile.ps1 for All Users All Hosts}.SourcePath
    #Credential               =        [PSCredential]$Node.'pwsh Credential'.Credential
    Ensure                    =        ${PowerShell 7 profile.ps1 for All Users All Hosts}.Ensure
    #PsDscRunAsCredential     =        [PSCredential]$Node.'pwsh Credential'.PsDscRunAsCredential
    DependsOn                 =        [System.String[]]@("[xPackage]$(${PowerShell 7.6.10 .msi Installation}.Resource_Title)")
  }
}