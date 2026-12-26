@{
  #region |  |
  'Configuration Document Instance Name' = '%_Configuration_Document_Instance_Name_%'
  #endregion
  #region | AllNodes |
  AllNodes = $(
    #region | MultiNode Reference |
    $Configuration_Document_Instance_Name = '%_Configuration_D0cument_Instance_Name_%'

    #region | Precursor Environment Data for the installation & removal of Windows Features |
    ${Clone Me-OLD Hyper-V HT} = @{
      Reference = $(
        $Name = "Hyper-V"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }

    ${Clone Me Hyper-V HT} = $(
      #region |  |
      ${Windows Feature Name} = 'Hyper-V'
      $Resource_Title = "${Windows Feature Name} on %_NodeMgmtCname_%"
      #endregion
      @{
        Resource_Title       = $Resource_Title
        Name                 = ${Windows Feature Name}
        IncludeAllSubfeature = $false
        LogPath              = "$env:ProgramData\${Windows Feature Name}.log"
        Ensure               = 'Present'
      }
    )

    ${Clone Me RSAT-Hyper-V-Tools HT} = @{
      Reference = $(
        $Name = "RSAT-Hyper-V-Tools"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Hyper-V-Tools HT} = @{
      Reference = $(
        $Name = "Hyper-V-Tools"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Hyper-V-PowerShell HT} = @{
      Reference = $(
        $Name = "Hyper-V-PowerShell"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      #IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      #Credential           = '%_Credential_%'
      Ensure               = 'Present'
      #PsDscRunAsCredential = '%_PsDscRunAsCredential_%'
    }

    ${Clone Me DNS HT} = @{
      Reference = $(
        $Name = "DNS"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-DNS-Server HT} = @{
      Reference = $(
        $Name = "RSAT-DNS-Server"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me AD-Domain-Services HT} = @{
      Reference = $(
        $Name = "AD-Domain-Services"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-AD-PowerShell HT} = @{
      Reference = $(
        $Name = "RSAT-AD-PowerShell"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-AD-AdminCenter HT} = @{
      Reference = $(
        $Name = "RSAT-AD-AdminCenter"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-ADDS-Tools HT} = @{
      Reference = $(
        $Name = "RSAT-ADDS-Tools"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me GPMC HT} = @{
      Reference = $(
        $Name = "GPMC"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }

    ${Clone Me DHCP HT} = @{
      Reference = $(
        $Name = "DHCP"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-DHCP HT} = @{
      Reference = $(
        $Name = "RSAT-DHCP"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }

    ${Clone Me ADCS-Cert-Authority HT} = @{
      Reference = $(
        $Name = "ADCS-Cert-Authority"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-ADCS HT} = @{
      Reference = $(
        $Name = "RSAT-ADCS"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me RSAT-ADCS-Mgmt HT} = @{
      Reference = $(
        $Name = "RSAT-ADCS-Mgmt"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }

    #region | Install-WindowsFeature -Name 'Web-WebServer' -IncludeManagementTools |
    ${Clone Me Web-Server HT} = @{
      Reference = $(
        $Name = "Web-Server"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-WebServer HT} = @{
      Reference = $(
        $Name = "Web-WebServer"
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Common-Http HT} = @{
      Reference = $(
        $Name = 'Web-Common-Http'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Default-Doc HT} = @{
      Reference = $(
        $Name = 'Web-Default-Doc'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Dir-Browsing HT} = @{
      Reference = $(
        $Name = 'Web-Dir-Browsing'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Http-Errors HT} = @{
      Reference = $(
        $Name = 'Web-Http-Errors'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Static-Content HT} = @{
      Reference = $(
        $Name = 'Web-Static-Content'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Health HT} = @{
      Reference = $(
        $Name = 'Web-Health'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Http-Logging HT} = @{
      Reference = $(
        $Name = 'Web-Http-Logging'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Performance HT} = @{
      Reference = $(
        $Name = 'Web-Performance'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Stat-Compression HT} = @{
      Reference = $(
        $Name = 'Web-Stat-Compression'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Security HT} = @{
      Reference = $(
        $Name = 'Web-Security'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Filtering HT} = @{
      Reference = $(
        $Name = 'Web-Filtering'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Mgmt-Console HT} = @{
      Reference = $(
        $Name = 'Web-Mgmt-Console'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    ${Clone Me Web-Mgmt-Tools HT} = @{
      Reference = $(
        $Name = 'Web-Mgmt-Tools'
        $Resource_Title = "$Name on %_NodeMgmtCname_%"
      )
      Resource_Title       = $Resource_Title
      Name                 = $Name
      IncludeAllSubfeature = $false
      LogPath              = "$env:ProgramData\$Name.log"
      Ensure               = 'Present'
    }
    #endregion
    #endregion
    #region | Detect External Storage Media |
    <#
      ${usbImagesApps Disk CIM Instance} = Get-Disk | Where-Object -FilterScript {
        $_.FriendlyName -eq    ${usbImagesApps FriendlyName}              -and `
        $_.UniqueId     -match [Regex]::Escape(${usbImagesApps UniqueId}) -and `
        $_.SerialNumber -eq    ${usbImagesApps SerialNumber}
      }
      if (-not ($null -eq ${usbImagesApps Disk CIM Instance})) {
        ${usbImagesApps Partition CIM Instance} = Get-Partition -DiskNumber ${usbImagesApps Disk CIM Instance}.Number | Select-Object -First 1
        $usbImagesApps = [System.String]${usbImagesApps Partition CIM Instance}.DriveLetter + ":"
      }
    #>
    #endregion

    # ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).NodeMgmtCname
    #if ($null -ne $ConfigurationData) {
    #  ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes | Where-Object -FilterScript {$null -ne $_.NodeName} | Select-Object -ExpandProperty 'NodeMgmtCname'
    #}

    ${Regex Pattern for Network Adapter Name Precursor} = $(
      '^'
      '%_NodeMgmtCname_% '
      '%_VLAN Title_% '
      '%_Network Adapter Index_%'
      '.txt'
      '$'
    ) -join ''
    ${DNS Server IPv4 Address Collection} = '192.168.55.192'
    #endregion
    @(
      $( # Primordial Unclustered Hyper-V Host and DSC Authoring Station |
        #region |  |
        $NodeMgmtCname = ${DSC Authoring Station Mgmt Cname}
        Write-Host -Object "\____/ `$NodeMgmtCname = '$NodeMgmtCname'-START"; ${Onion4 START} = [System.DateTime]::Now
        $NodeName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname)
        $label = $LabelTheta
        ${Windows Server Image Index} = [System.Int32][WindowsServerImageIndex]::DatacenterDesktopExperience

        ${Remoting CMEs} = $(
          #region |  |
          # CME stands for 'Credential Manager Entry', and assists in starting PowerShell Remoting connections via Remote-Connection
          #endregion
          @{
            'Unsecure'   = [QuickMgmtCnameConversion]::Un($NodeMgmtCname)
            'Non-Domain' = "$AD_NetBIOS 544"
            'ND Dupe'    = "$AD_NetBIOS 220"
            'AD-based'   = "$AD_NetBIOS\$AD_NetBIOS 544"
          }
        )
        ${CertificateID of Cert for Protecting Passwords in MOF File} = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -ErrorAction 'SilentlyContinue' `
        | Where-Object -FilterScript {
          $_.Name -eq "Encrypt Passwords in MOF for LCM on $NodeMgmtCname.txt"
        } | Get-Content

        # Not really a node-specific variable value, but cuts down on redundant operations: 
        ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).NodeMgmtCname

        #region | PSCredential object the LCM can accept? |
        $Target = "$NodeMgmtCname 544"
        $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
        $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
        $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
        ${PSCredential object the LCM can accept?} = [PSCredential]::New($un,$pw)
        #endregion

        #endregion
        @{
          #region | Structural Data Taxonomic Ranks |
          Life          = $true
          SuperEmpire   = 'Microsoft'
          Empire        = 'PM'
          SubEmpire     = 'Windows Server'
          SuperDominion = 'Yes Active Directory should contain an AD Computer account for this system'
          Dominion      = 'Hyper-V'
          Kingdom       = 'Non-HA'
          Phyllum       = ''
          Class         = ''
          Order         = ''
          SuperFamily   = ''
          Family        = ''
          Tribe         = ''
          Genus         = ''
          Species       = 'Primordial Hyper-V Host'
          #endregion
          #region | Essential Key-Value Pairs | Local Configuration Manager |
          NodeName = $NodeName
          NodeMgmtCname = $NodeMgmtCname
          'Windows Server Image Index' = ${Windows Server Image Index}
          'Local Configuration Manager-PUSH MODE' = $(
            @{
              Settings = $(
                @{
                  ActionAfterReboot              = 'ContinueConfiguration' # 'StopConfiguration' 'ContinueConfiguration' #
                  AllowModuleOverwrite           = $true
                  CertificateID                  = ${CertificateID of Cert for Protecting Passwords in MOF File}
                  ConfigurationMode              = 'ApplyAndAutoCorrect' # 'ApplyOnly' 'ApplyAndMonitor' 'ApplyAndAutoCorrect' 'MonitorOnly'
                  ConfigurationModeFrequencyMins = 15
                  RefreshFrequencyMins           = 30
                  RebootNodeIfNeeded             = $true
                  RefreshMode                    = 'Push'
                  StatusRetentionTimeInDays      = 20
                  DebugMode                      = @('None')
                }
              )
              SignatureValidation = $(
                @{
                  MetaResource_Title = "$NodeMgmtCname LCMSignatureValidation"
                  TrustedStorePath   = "Cert:\LocalMachine\My\"
                  SignedItemType     = 'Configuration','Module'
                }
              )
            }
          )
          #Does this have a purpose? # Credential = ${PSCredential object the LCM can accept?}
          CertificateID = ${CertificateID of Cert for Protecting Passwords in MOF File}
          #endregion

          #region | "Security Logging PowerShell 5.1-Base Instances with System account.ps1" |
          'Strict PowerShell 5.1 Trackers' = $(
            #region |  |
            $ParentPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $($ValueName = "EnableModuleLogging"; $Key = "$ParentPath\ModuleLogging"; # PowerShell 5.1 Module Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Module Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableScriptBlockLogging"; $Key = "$ParentPath\ScriptBlockLogging"; # PowerShell 5.1 ScriptBlock Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 ScriptBlock Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableScriptBlockInvocationLogging"; $Key = "$ParentPath\ScriptBlockLogging"; # PowerShell 5.1 ScriptBlock Invocation Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 ScriptBlock Invocation Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableTranscribing"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Transcribing |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Transcribing"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'String'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableTranscripting"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Transcripting |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Transcripting"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "OutputDirectory"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Output Directory |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Output Directory"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = "$env:ProgramData\Transcript-PowerShell 5.1"
                  ValueType            = 'String'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          'Overkill PowerShell 5.1 Trackers' = $(
            #region |  |
            $ParentPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $($ValueName = "EnableInvocationHeader"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Invocation Header |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Invocation Header"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Local Accounts and Group Membership with System account.ps1" |
          'Local User Accounts' = $(
            @(
              $($Role = 'Administrator'; # Administrators 544 |
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 220"
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Account has complete and unrestricted access to the computer"
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
              $($Role = 'Administrator'; # Administrators 220 |
                #region | Credentials |
                $Target = $NodeMgmtCname + ' ' + 220
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Account for updating the 544 administrator"
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
              $($Role = 'Remote Management User'; # Remote Management Users 580 |
                #region | Credentials |
                $Target = $NodeMgmtCname + ' ' + 580
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 580
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Access WMI resources over management protocols (such as WS-Management via the WinRM service). Applies only to WMI namespaces where access was granted to the user."
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
            )
          )
          'DISABLED Local User Accounts' = $(
            if ($null -ne $ConfigurationData) {
              if (
                $null -ne $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }).'Local User Accounts'
              ) {
                $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }).'Local User Accounts'.Where({
                  $_.UserName -ne [QuickMgmtCnameConversion]::Un($NodeMgmtCname)
                })
              }
            }
          )
          'Local Groups' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)            

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @(
              $($GroupName = 'Administrators'; 
                #region |  |
                $Description = 'Administrators have complete and unrestricted access to the computer/domain'
                $MembersToInclude = @(
                  [QuickMgmtCnameConversion]::Un($NodeMgmtCname)
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                )
                #endregion
                @{
                  Resource_Title       = "Local Group $GroupName"
                  GroupName            = $GroupName
                  Description          = $Description
                  MembersToInclude     = $MembersToInclude
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($GroupName = 'Remote Management Users'; 
                #region |  |
                $Description = 'Members of this group can access WMI resources over management protocols (such as WS-Management via the Windows Remote Management service). This applies only to WMI namespaces that grant access to the user.'
                $MembersToInclude = @(
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 580
                )
                #endregion
                @{
                  Resource_Title       = "Local Group $GroupName"
                  GroupName            = $GroupName
                  Description          = $Description
                  MembersToInclude     = $MembersToInclude
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider with System account.ps1" |
          'Channels in the Event Log Provider Microsoft-Windows-Dsc' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $( # Operational channel |
                @{
                  Resource_Title       = "Operational channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Operational'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $( # Analytic channel |
                @{
                  Resource_Title       = "Analytic channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Analytic'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $( # Debug channel |
                @{
                  Resource_Title       = "Debug channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Debug'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Enable BuiltIn Administrator on instances of Desktop Experience with System account.ps1" |
          'Built-In Administrator Account' = $(
            #region |  |
            $UserName = 'Administrator'; $RID = 500; $Target = "$NodeMgmtCname $RID"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($UserName,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @{
              Resource_Title           = "Built-In Administrator Acct on $NodeMgmtCname"
              UserName                 = $UserName
              FullName                 = "Built-in local Administrator on $NodeMgmtCname"
              Password                 = $Password
              Description              = "Built-in account for administering the computer/domain"
              Disabled                 = $false
              PasswordChangeNotAllowed = $false
              PasswordChangeRequired   = $false
              PasswordNeverExpires     = $true
              Ensure                   = 'Present'
              PsDscRunAsCredential     = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Environment Variable Definitions with System account.ps1" |
          'Environment Variable Definitions' = $(
            @(
              #region | VMNames | The left-most two digits in our VM numbering system will be a 'barrel'. So all the Minecraft are in barrel 80 |
              #region | 00 | Domain Controllers |
              #@{Name = '00.00 DC'; Value = "00.00 Domain Controller"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '00.01 DC'; Value = "00.01 Domain Controller"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '00.02 DC'; Value = "00.02 Domain Controller"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '00.03 DC'; Value = "00.03 Domain Controller"; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 01 | DSC Pull Servers |
              #@{Name = '01.00 IaC'; Value = "01.00 DSC Pull Server"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '01.01 IaC'; Value = "01.01 DSC Pull Server-Think of a better name"; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 02 | Systems that host a Certificate Authority + PKI Support instances (AIA/CRLDP/etc.) |
              #region | Root CA |
              #@{ # "02.00 Standalone Root CA Host" |
              #  Name   = '02.00 PKI'
              #  Value  = "02.00 Standalone Root CA Host"
              #  Ensure = 'Present'
              #  IsPath = $false
              #}
              #endregion
              #region | Policy CAs & their associated Leaf CA(s) |
              #region | Policy CA1 |
              #@{ # "02.10 Gold Offline Policy CA" |
              #  Name   = '02.10 PKI'
              #  Value  = "02.10 Gold Offline Policy CA"
              #  Ensure = 'Present'
              #  IsPath = $false
              #}
              #region | Leaf CA1 |
              #@{ # "02.11 Issuing EntCA $Users$" |
              #  Name   = '02.11 PKI'
              #  Value  = "02.11 Issuing EntCA $([System.Char]36)Users$([System.Char]36)"
              #  Ensure = 'Present'
              #  IsPath = $false
              #}
              #endregion
              #region | Leaf CA2 |
              # @{ # "02.12 Issuing EntCA #OS Instances#" |
              #   Name   = '02.12 PKI'
              #   Value  = "02.12 Issuing EntCA $([System.Char]35)OS Instances$([System.Char]35)"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              #endregion
              #region | Leaf CA3 |
              # @{ # "02.13 Issuing EntCA %Network Devices%" |
              #   Name   = '02.13 PKI'
              #   Value  = "02.13 Issuing EntCA $([System.Char]37)Network Devices$([System.Char]37)"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              #endregion
              #region | Leaf CA Misc |
              # @{ # "02.18 Emerald Leaf CA" |
              #   Name   = '02.18 PKI'
              #   Value  = "02.18 Emerald Leaf CA"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              #endregion
              #endregion
              #region | Policy CA2 |
              #@{ # "02.20 Silver Offline Policy CA" |
              #  Name   = '02.20 PKI'
              #  Value  = "02.20 Silver Offline Policy CA"
              #  Ensure = 'Present'
              #  IsPath = $false
              #}
              #region | End-Entity CA1 |
              # @{ # "02.22 Netherite Leaf CA" |
              #   Name   = '02.22 PKI'
              #   Value  = "02.22 Netherite Leaf CA"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              #endregion
              #region | End-Entity CA2 |
              # @{ # "02.24 Quartz Leaf CA" |
              #   Name   = '02.24 PKI'
              #   Value  = "02.24 Quartz Leaf CA"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              # @{ # "02.26 Soul Sand Leaf CA" |
              #   Name   = '02.26 PKI'
              #   Value  = "02.26 Soul Sand Leaf CA"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              # @{ # "02.28 Glowstone Leaf CA" |
              #   Name   = '02.28 PKI'
              #   Value  = "02.28 Glowstone Leaf CA"
              #   Ensure = 'Present'
              #   IsPath = $false
              # }
              #endregion
              #endregion
              #endregion

              #@{Name = '02.01 PKI'; Value = "02.10 Intermediary CA Host"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '02.02 PKI'; Value = "02.20 Leaf CA Host"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '02.03 PKI'; Value = "02.30 CDP AIA for all CAs"; Ensure = 'Present'; IsPath = $false}
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 03 | Log Collection |
              #@{Name = '03.00 WEC'; Value = "03.00 Windows Event Collector"; Ensure = 'Present'; IsPath = $false}
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 04 | Patching (WSUS?) |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 06 | Privileged Access Workstations |
              #@{Name = '06.00 PAW'; Value = "06.00 Bastion"; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 10 | File Servers |
              #@{Name = '10.00 FS'; Value = "10.00 Tier 0 File Server"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '10.01 FS'; Value = "10.01 FS-App Deployment"; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 11 | DHCP |
              #@{Name = '11.00 DHCP'; Value = "11.00 Automated IPv4 Cfg"; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 12 | DNS | Insert here what's written into the iCloud Notes |
              #@{Name = '12.00 DNS'; Value = "12.00 DNS Server"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '12.01 DNS'; Value = "12.01 DNS Server"; Ensure = 'Present'; IsPath = $false}
              #@{Name = '12.02 DNS'; Value = "12.02 DNS Server"; Ensure = 'Present'; IsPath = $false}
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 13 | IPAM |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 15 | Image Deployment (SCVMM?) |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 30 | Red Teaming |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 80 | Minecraft |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 82 | Doom + Doom II |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #region | 84 | Quake |
              #@{Name = ''; Value = ""; Ensure = 'Present'; IsPath = $false}
              #endregion
              #endregion
              #region | DNS Domain names | DNS Zone names | VLAN names |
              $(${This Variable Name} = 'DNS Name of Root Domain in AD Forest'
                #region |  |
                #endregion
                @{Name = ${This Variable Name};
                  #Value  = ${DNS Name of Root Domain in AD Forest}
                  #Value  = ${Latest Variables}['DNS Name of Root Domain in AD Forest']
                  Value  = ${Latest Variables}[${This Variable Name}]
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(${This Variable Name} = 'NetBIOS Name of Root Domain in AD Forest'
                #region |  |
                #endregion
                @{Name = ${This Variable Name};
                  #Value  = ${NetBIOS Name of Root Domain in AD Forest}
                  #Value  = ${Latest Variables}['NetBIOS Name of Root Domain in AD Forest']
                  Value  = ${Latest Variables}[${This Variable Name}]
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(${This Variable Name} = 'Zone Title 00_Non-AD DNS'
                #region |  |
                #endregion
                @{Name = ${This Variable Name};
                  #Value  = ${Zone Title 00_Non-AD DNS}
                  #Value  = ${Latest Variables}['Zone Title 00_Non-AD DNS']
                  Value  = ${Latest Variables}[${This Variable Name}]
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(${This Variable Name} = 'Zone Title 01_Non-AD DNS'
                #region |  |
                #endregion
                @{Name = ${This Variable Name};
                  #Value  = ${Zone Title 01_Non-AD DNS}
                  #Value  = ${Latest Variables}['Zone Title 01_Non-AD DNS']
                  Value  = ${Latest Variables}[${This Variable Name}]
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              <#
                @{Name = 'dns10'; Value = $($vlan10.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns12'; Value = $($vlan12.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns14'; Value = $($vlan14.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns16'; Value = $($vlan16.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns18'; Value = $($vlan18.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns20'; Value = $($vlan20.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
                @{Name = 'dns22'; Value = $($vlan22.ToLower() -replace '\s','-'); Ensure = 'Present'; IsPath = $false}
              #>
              #endregion
              #region | IPv4 Network Address Constants | ASPIRATION: Dynamic user-defined network layouts with the assistance of Chris Dent's powershell module for subnet math. |
              @{ # RESERVED IPv4 Addr-DnsForwarder Global |
                Name   = "RESERVED IPv4 Addr-DnsForwarder Global"
                Value  = "172.16.101.1"
                Ensure = 'Present'
                IsPath = $false
              }
              #endregion

              #region | IPv6 Network Address Constants |
              <#
                @{ # Administrative Control VLAN | VlanID = 0010 |
                  Name   = "Default Gateway $vlan10 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:4410::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{ # Virtualized Workloads VLAN | VlanID = 0012 |
                  Name   = "Default Gateway $vlan12 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:4412::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{ # iSCSI Storage VLAN | VlanID = 0016 |
                  Name   = "Default Gateway $vlan16 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:4416::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{ # NAC Quarantine VLAN | VlanID = 0018 |
                  Name   = "Default Gateway $vlan18 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:4418::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{ # Active Replication VLAN | VlanID = 0020 |
                  Name   = "Default Gateway $vlan20 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:441a::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{ # Update Validation VLAN | VlanID = 0022 |
                  Name   = "Default Gateway $vlan22 IPv6 Address"
                  Value  = "fdfb:4e38:b9e0:441c::1"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{
                  Reference = $(
                    $cname    = $DomainCtrl00Cname
                    $vNicName = $vlan10 + ' ' + 0
                  )
                  Name      = "RESERVED IPv6 Addr $cname $vNicName"
                  Value     = "fdfb:4e38:b9e0:4410::2"
                  Ensure    = 'Present'
                  IsPath    = $false
                }
                @{
                  Reference = $(
                    $cname    = $DhcpServer00Cname
                    $vNicName = $vlan10 + ' ' + 0
                  )
                  Name      = "RESERVED IPv6 Addr $cname $vNicName"
                  Value     = "fdfb:4e38:b9e0:4410::4"
                  Ensure    = 'Present'
                  IsPath    = $false
                }
                @{
                  Reference = $(
                    $cname    = $RootCAServerCname
                    $vNicName = $vlan10 + ' ' + 0
                  )
                  Name      = "RESERVED IPv6 Addr $cname $vNicName"
                  Value     = "fdfb:4e38:b9e0:4410::8"
                  Ensure    = 'Present'
                  IsPath    = $false
                }
                @{
                  Reference = $(
                    $cname    = $PullServerCname
                    $vNicName = $vlan10 + ' ' + 0
                  )
                  Name      = "RESERVED IPv6 Addr $cname $vNicName"
                  Value     = "fdfb:4e38:b9e0:4410::9"
                  Ensure    = 'Present'
                  IsPath    = $false
                }
                @{
                  Name   = "RESERVED IPv6 Addr-DnsServer Global"
                  Value  = "fdfb:4e38:b9e0:4410::2"
                  Ensure = 'Present'
                  IsPath = $false
                }
                @{
                  Name   = "RESERVED IPv6 Addr-DnsServer $vlan10"
                  Value  = "fdfb:4e38:b9e0:4410::2"
                  Ensure = 'Present'
                  IsPath = $false
                }
              #>

              @{
                Name   = "Static IPv6_DnsForwarder Global"
                Value  = "fd77:cb3f:944c:1622::1"
                Ensure = 'Present'
                IsPath = $false
              }
              #endregion

              #region | Volume Letters | File Paths |
              # @{Name = 'pkiVol'; Value = "M:"; Ensure = 'Present'; IsPath = $false}
              # @{Name = 'adVol'; Value = "O:"; Ensure = 'Present'; IsPath = $false}
              #what was I thinking?! @{Name = 'DSC_CFG_ROOT'; Value = $env:DSC_CFG_ROOT; Ensure = 'Present'; IsPath = $false}
              # DO NOT SET THE 'DSC_CFG_ROOT' ENVIRONMENT VARIABLE WITH ANOTHER VARIABLE! 
              # @{Name = 'DSC_CFG_ROOT'; Value = $__DirectoryForDscConfigs; Ensure = 'Present'; IsPath = $false}
              # Going forward, the $__DirectoryForDscConfigs variable sets the 'DSC_CFG_ROOT' environment variable via unattend.xml. 
              # @{Name = 'Xeroxable VHDX Path-Index 2'; Value = "O:"; Ensure = 'Present'; IsPath = $false}
              $(@{Name = 'SystemModules';
                  Value  = "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'SysMods';
                  Value  = "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'SMs';
                  Value  = "$env:WinDir\System32\WindowsPowerShell\v1.0\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'ProgramModules';
                  Value  = "$env:ProgramFiles\WindowsPowerShell\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'ProgMods';
                  Value  = "$env:ProgramFiles\WindowsPowerShell\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'PMs';
                  Value  = "$env:ProgramFiles\WindowsPowerShell\Modules"
                  Ensure = 'Present'
                  IsPath = $false
                }
              )

              <# Setting these environment variables using DSC to facilitate DSC is CIRCULAR LOGIC!! |
                $(@{Name = 'ResMod';
                    Value  = $env:ResMod
                    Ensure = 'Present'
                    IsPath = $false
                  }
                )
                $(@{Name = 'MOFs';
                    Value  = $MOFs
                    Ensure = 'Present'
                    IsPath = $false
                  }
                )
                $(@{Name = 'Pre-PKI CertFSOs';
                    Value  = ${env:Pre-PKI CertFSOs}
                    Ensure = 'Present'
                    IsPath = $false
                  }
                )
              #>


              $(@{Name = 'AuthoredDscResourceModules';
                  Value  = $AuthoredDscResourceModules
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'regex literal DNS CNAME (Anchorless)';
                  Value  = ${regex literal DNS CNAME (Anchorless)}
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'VM Folder Path';
                  Value  = $(
                    ${HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\Hidden Directory Collection-DO NOT DELETE\Disk CliXmls\HvH Disk CIM Instance.clixml"
                    ${HvH Partition HvH Disk CIM Instance} = Get-Disk -UniqueId ${HvH Disk CIM Instance}.UniqueId | Get-Partition
                    ${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (${HvH Partition HvH Disk CIM Instance})
                    ${HvH Drive Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'
                    "${HvH Drive Letter}\ProgramData\Microsoft\Windows\Hyper-V"
                  )
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              $(@{Name = 'VHD Folder Path';
                  Value  = $(
                    ${HvH Disk CIM Instance} = Import-CliXml -Path "$env:SystemDrive\Hidden Directory Collection-DO NOT DELETE\Disk CliXmls\HvH Disk CIM Instance.clixml"
                    ${HvH Partition HvH Disk CIM Instance} = Get-Disk -UniqueId ${HvH Disk CIM Instance}.UniqueId | Get-Partition
                    ${HvH Volume HvH Partition HvH Disk CIM Instance} = Get-Volume -Partition (${HvH Partition HvH Disk CIM Instance})
                    ${HvH Drive Letter} = [System.String]${HvH Volume HvH Partition HvH Disk CIM Instance}.DriveLetter + ':'
                    "${HvH Drive Letter}\ProgramData\Microsoft\Windows\Virtual Hard Disks"
                  )
                  Ensure = 'Present'
                  IsPath = $false
                }
              )
              #endregion
            )
          )

          # Also see GCD node in $ConfigurationData
          'Environment Variable Definitions Credential' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )  
          #endregion
          #region | "Directory Structure inside DSC_CFG_ROOT with System account.ps1" |
          'DSC_CFG_ROOT Directory Tree Credentials' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings with System account.ps1" | "WinRM Part 2-HTTPS-Protected PowerShell Remoting with System account.ps1" |
          'Web Services Management' = $(
            @{
              'WS-Man Client Config' = $(
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title       = "Max Envelope Size on $NodeMgmtCname"
                  IsSingleInstance     = 'Yes'
                  MaxEnvelopeSizekb    = ${WSMan MaxEnvelopeSizeKb}
                  MaxTimeoutms         = 120000 # 180000 milliseconds is 3 minutes
                  MaxBatchItems        = 64000
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              'WS-Man Listeners' = $(
                @{
                  'WS-Management HTTPS Listener' = $(
                    #region |  |
                    ${Thumbprint of Server Authentication certificate installed on client attempting PowerShell Remoting connection into this server} = $(
                      Get-ChildItem -Path "Cert:\LocalMachine\My" | Where-Object -FilterScript {
                        $_.FriendlyName -eq "WS-Man Connection Into $NodeMgmtCname"
                      } | Select-Object -ExpandProperty 'Thumbprint'
                    )
                    #region | Credentials |
                    $Target = "$NodeMgmtCname 544"
                    $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                    $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                    #endregion
                    #endregion
                    @{
                      Resource_Title        = "HTTPS Listener_$($NodeMgmtCname)_Pre-PKI"
                      Transport             = 'HTTPS'
                      CertificateThumbprint = ${Thumbprint of Server Authentication certificate installed on client attempting PowerShell Remoting connection into this server}
                      Address               = '*'
                      Ensure                = 'Present'
                      PsDscRunAsCredential  = $PsDscRunAsCredential
                    }
                  )
                  'WS-Management HTTP Listener' = $(
                    #region |  |
                    #region | Credentials |
                    $Target = "$NodeMgmtCname 544"
                    $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                    $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                    #endregion
                    #endregion
                    @{
                      Resource_Title       = "HTTP Listener_$($NodeMgmtCname)_Pre-PKI"
                      Transport            = 'HTTP'
                      Address              = '*'
                      Ensure               = 'Defined in configuration document'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              'WS-Man Service settings' = $(
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title                   = "WS-Man_Allow Certificate Authentication on $NodeMgmtCname"
                  IsSingleInstance                 = 'Yes'
                  RootSDDL                         = 'O:NSG:BAD:P(A;;GA;;;BA)(A;;GR;;;IU)S:P(AU;FA;GA;;;WD)(AU;SA;GXGW;;;WD)'
                  AllowUnencrypted                 = $false
                  AuthBasic                        = $false
                  AuthCbtHardeningLevel            = 'Strict'
                  AuthCertificate                  = $true
                  AuthCredSSP                      = $false
                  AuthKerberos                     = $true
                  AuthNegotiate                    = $true
                  EnableCompatibilityHttpListener  = $false
                  EnableCompatibilityHttpsListener = $false
                  EnumerationTimeoutMS             = 240000
                  MaxConcurrentOperationsPerUser   = 1500
                  MaxConnections                   = 300
                  MaxPacketRetrievalTimeSeconds    = 120
                  PsDscRunAsCredential             = $PsDscRunAsCredential
                }
              )
            }
          )
          'xService Windows Remote Management' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Resource_Title = "Service WinRM on $NodeMgmtCname-Functional for DSC" -replace '[^\w\d-\\ \.]','\\'
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Name                 = 'WinRM'
              BuiltInAccount       = 'NetworkService'
              StartupType          = 'Automatic'
              State                = 'Running'
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "NVMe Native Support on Server 2025-Enable with System account.ps1" |
          'Native NVME Storage Driver' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "Native NVMe Support on Server 2025"
              Key                  = "HKLM:\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides"
              ValueName            = "1176759950"
              Force                = $true
              ValueData            = '1'
              ValueType            = "DWORD"
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "UAC (User Account Control) on instances of Desktop Experience with System account.ps1" |
          'User Account Control' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "UAC-Leave default of NotifyChanges"
              IsSingleInstance     = 'Yes'
              NotificationLevel    = 'NotifyChanges'
              SuppressRestart      = $false
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Power Plan on instances of Desktop Experience with System account.ps1" |
          'Power Plan' = $(
            #region |  |
            $Name = 'High Performance'
            $Resource_Title = "Power Plan-$Name"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              Name                 = $Name
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Time Zone via DSC + System Time via GPO with System account.ps1" |
          TimeZone = $(
            #region |  |
            $TimeZone = [System.TimeZoneInfo]::Local.StandardName
            $Resource_Title = $TimeZone
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              TimeZone             = $TimeZone
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Execution Policy-Multiple Scopes with System account.ps1" |
          'Execution Policy Collection' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $(
                $SelfRef = $(
                  $ExecutionPolicyScope = 'Process'
                  $ExecutionPolicy = 'RemoteSigned'
                  $Resource_Title = "Execution Policy at $ExecutionPolicyScope Scope is set to $ExecutionPolicy on $NodeMgmtCname"
                )
                @{
                  Resource_Title       = $Resource_Title
                  ExecutionPolicyScope = $ExecutionPolicyScope
                  ExecutionPolicy      = $ExecutionPolicy
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Ransomware Deployment Protocol (RDP) with System account.ps1" |
          'RDP-Ransomware Deployment Protocol' = $(
            #region |  |
            $Resource_Title = 'RDP-Ransomware Deployment Protocol'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              Ensure               = 'ABSENT'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "IE Enhanced Security Configuration on instances of Desktop Experience with System account.ps1" |
          'IE Enhanced Security Configuration' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $(
                $Role = 'Users'
                @{
                  Resource_Title       = "IE Enhanced Security Configuration of $Role on $NodeMgmtCname"
                  Role                 = $Role
                  Enabled              = $true
                  SuppressRestart      = $false
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $(
                $Role = 'Administrators'
                @{
                  Resource_Title       = "IE Enhanced Security Configuration of $Role on $NodeMgmtCname"
                  Role                 = $Role
                  Enabled              = $true
                  SuppressRestart      = $false
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "PowerShell 7 Credential.ps1" |
          # Also see GCD node in $ConfigurationData
          'pwsh Credential' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @{
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'PowerShell 7 profile.ps1 for All Users All Hosts' = $(
            @{
              Resource_Title        =        'PowerShell 7 profile.ps1 for All Users All Hosts'
              DestinationPath       =        "$env:ProgramFiles\PowerShell\7\profile.ps1"
              SourcePath            =        "$env:DSC_CFG_ROOT\OfflineDSC\profiles\7\AUAH\profile.ps1"
              Ensure                =        'Present'
            }
          )
          #endregion

          #region | Node-specific Environment Data referenced by Configuration Target that generates the Pre-PKI Global Certificate Signer |
          #region | Define certs in Personal store + Export thumbprint to .txt | Export to CER or PFX does NOT take place at this stage |
          'New pre-PKI Document Encryption Cert for MOF Password Protection' = $(
            #region |  |
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New pre-PKI Document Encryption Cert for Event Log Privacy' = $(
            #region |  |
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $DnsZoneName = ${env:Zone Title 00_Non-AD DNS}
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              DnsZoneName          = $DnsZoneName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                FriendlyName         = $FriendlyName
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          #endregion
          #region | Export cert from Windows Certificate Store to ${env:Pre-PKI CertFSOs} directory in file system |
          'CER File of pre-PKI Document Encryption cert for MOF Password Protection' = $(
            #region |  |
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File of Document Encryption cert for Event Log Privacy' = $(
            #region |  |
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File of pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              DnsZoneName          = $DnsZoneName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                FriendlyName         = $FriendlyName
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          #endregion
          #region | Export cert + private key to PFX |
          'PFX File of pre-PKI Document Encryption cert for MOF Password Protection' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Document Encryption;LCM Host=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File of pre-PKI Document Encryption cert for Event Log Privacy' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Document Encryption;Event Log Record Origin Point=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File of pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Server Authentication;Target Machine=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $Target = "pre-PKI PFX Protection;EKU=Client Authentication;Local Account=$([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Password = [PSCredential]::New($Target,$pw)

              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
              if ($null -ne $FullName) {
                ${Variable Representation String} = '${' + $FullName + '}'
                $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

                $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
                @{
                  Resource_Title       = $Resource_Title
                  Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                  FriendlyName         = $FriendlyName
                  Thumbprint           = $Thumbprint
                  Type                 = 'PFX'
                  Password             = $Password
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion
          #endregion
          #region | Node-specific Environment Data for unattend.xml/autounattend.xml file |

          #endregion
          #region | "Firewall-Allow Inbound HTTPS-secured WinRM with System account.ps1" |
          'Firewall-Allow Inbound HTTPS-secured WinRM' = $(
            #region |  |
            $Name = 'Windows Remote Management (HTTPS-In)'
            $DisplayName = 'Windows Remote Management (HTTPS-In)'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title         = $Name -replace '[^a-z0-9- _\.]','\'
              Name                   = $Name
              DisplayName            = $DisplayName
              Group                  = 'Windows Remote Management'
              Description            = "Local inbound rule for WinRM via WS-Man (TCP 5986) that demonstrates an HTTPS-secured PowerShell Remoting connection into $NodeMgmtCname."
              Enabled                = 'True'
              Action                 = 'Allow'
              Direction              = 'Inbound'
              Protocol               = 'TCP'
              LocalPort              = ('5986')
              # Service              = 'WinRM'
              RemoteAddress          = ('Any')
              # Authentication       = 'Required' # 'NoEncap','NotRequired'
              # Encryption           = 'Required' # 'Dynamic','NotRequired','Required'
              Profile                = ('Domain','Private','Public')
              # DynamicTransport     = [System.String]{ Any | ProximityApps | ProximitySharing | WifiDirectDevices | WifiDirectDisplay | WifiDirectPrinting }
              # EdgeTraversalPolicy  = [System.String]{ Allow | Block | DeferToApp | DeferToUser }
              # IcmpType             = [System.String[]]
              # InterfaceAlias       = [System.String[]]
              # InterfaceType        = [System.String]{ Any | RemoteAccess | Wired | Wireless }
              # LocalAddress         = [System.String[]]
              # LocalOnlyMapping     = [System.Boolean]
              # LocalUser            = [System.String]
              # LooseSourceMapping   = [System.Boolean]
              # OverrideBlockRules   = [System.Boolean]
              # Owner                = [System.String]
              # Package              = [System.String]
              # Platform             = [System.String[]]
              # Program              = [System.String]
              # RemoteMachine        = [System.String]
              # RemotePort           = [System.String[]]
              # RemoteUser           = [System.String]
              Ensure                 = 'Present'
              PsDscRunAsCredential   = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Permissions Entries of WMI Namespaces on Remote Machines with System account.ps1" |
          'WMI Namespace Access Right Set Collection' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $( # Remote Management Users-Read DSCproxy |
                @{
                  Resource_Title       = 'Remote Management Users-Read DSCproxy'
                  AccountName          = '.\Remote Management Users'
                  <#
                    ACL = @(
                      cim_acl {
                        AceFlags = 'NameSpaceOnly'          # ChildOnly # WithChild
                        Allow    = $true
                        right    = 'Enable','MethodExecute','ProviderWrite','RemoteAccess' # 'FullWrite','PartialWrite','Subscribe','Publish','ReadSecurity','WriteSecurity'
                      }
                    )
                  #>
                  NameSpace            = 'root\Microsoft\Windows\DesiredStateConfigurationProxy'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Update ComputerName with System account.ps1" "Reboot after ComputerName Update with System account.ps1" |
          '%ComputerName% Update' = $(
            $NodeComputerName = Get-Content -ErrorAction 'SilentlyContinue' -Path "$env:Statics\CNs\$NodeMgmtCname ComputerName.txt"
            #region |  |
            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New(${User Name},$pw)

            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New(${User Name},$pw)
            #endregion
            @{
              Resource_Title       = "Update system $NodeMgmtCname with randomly generated ComputerName"
              Name                 = $NodeComputerName
              Description          = [QuickMgmtCnameConversion]::ComputerDescriptionBeforeDomainJoin($NodeMgmtCname)
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'Reboot After Updating %ComputerName%' = $(
            #region |  |
            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New(${User Name},$pw)
            #endregion
            @{
              Resource_Title              = "Hostname change on $NodeMgmtCname leads to Pending Reboot"
              Name                        = "PendingComputerRename"
              SkipPendingComputerRename   = $false
              SkipCcmClientSDK            = $false # Must be false for domain-join to prompt a reboot
              SkipComponentBasedServicing = $false
              SkipPendingFileRename       = $false
              SkipWindowsUpdate           = $false # do we want to skip reboots resulting from new Windows Updates?
              PsDscRunAsCredential        = $PsDscRunAsCredential
            }
          )
          #endregion

          #region | Space Saver (Temporary) |
          #region | "Pre-PKI Cert Imports with System account.ps1" and !"Accumulated System VHDX Cascades with System account.ps1" on Unclustered Hyper-V Host |
          'Import Pre-PKI Global Certificate Signer' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $FriendlyName = 'Pre-PKI Global Certificate Signer'
            ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\$FriendlyName.cer"
            $Resource_Title = $FriendlyName -replace '[^\w\d-\\ \.]','\\'

            ${Thumbprint File Path} = "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
            if (Test-Path -Path ${Thumbprint File Path}) {
              $Thumbprint = Get-Content -Path "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
              @{
                Resource_Title       = $Resource_Title
                Location             = 'LocalMachine'
                Store                = 'Root'
                Thumbprint           = $Thumbprint
                FriendlyName         = $FriendlyName
                Path                 = ${.cer File FullName}
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'Import Pre-PKI Global Code Signer' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $FriendlyName = 'Pre-PKI Global Code Signer'
            ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\$FriendlyName.cer"
            $Resource_Title = $FriendlyName -replace '[^\w\d-\\ \.]','\\'

            ${Thumbprint File Path} = "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
            if (Test-Path -Path ${Thumbprint File Path}) {
              $Thumbprint = Get-Content -Path "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
              @{
                Resource_Title       = $Resource_Title
                Location             = 'LocalMachine'
                Store                = 'My'
                Thumbprint           = $Thumbprint
                FriendlyName         = $FriendlyName
                Path                 = ${.cer File FullName}
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'Import Pre-PKI Server Authentication CER Files' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Mgmt Cnames of Net IP Interfaces of ALL OTHER WinRM Remoting Targets} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -ne $NodeMgmtCname
              }).NodeMgmtCname

              foreach (${Mgmt Cname of Net IP Interface of other WinRM Remoting Target} in ${Mgmt Cnames of Net IP Interfaces of ALL OTHER WinRM Remoting Targets}) {
                #region |  |
                ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX} = $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq ${Mgmt Cname of Net IP Interface of other WinRM Remoting Target}
                }).'PFX File of pre-PKI Server Authentication cert for Mutual Authentication'
                # We want to use the 'PFX File of pre-PKI Server Authentication cert for Mutual Authentication' key-value pair because 
                # no other key-value pair provides the thumbprint for the Server Authentication certs being imported. 
                #endregion
                if ($null -ne ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}) {
                  #region |  |
                  $Resource_Title_Precursor = -join $(
                    "Import on $NodeMgmtCname the cert allowing"
                    [System.Char]32
                    ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.Resource_Title
                  )
                  $Resource_Title = $Resource_Title_Precursor -replace '[^\w\d-\\ \.]','\\'
                  ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target} = ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.Thumbprint
                  #\\#Write-Host -Object "`${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target} = ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target}"
                  ${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target} = ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.FriendlyName
                  ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target}.cer"
                  #endregion
                  @{
                    Resource_Title       = $Resource_Title
                    Location             = 'LocalMachine'
                    Store                = 'My'
                    Thumbprint           = ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target}
                    FriendlyName         = ${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target}
                    Path                 = ${.cer File FullName}
                    Ensure               = 'Present'
                    PsDscRunAsCredential = $PsDscRunAsCredential
                  }
                }
              }
            }
          )
          'Import Pre-PKI Client Authentication CER Files' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion
              # We want to use the 'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' key-value pair because 
              # no other key-value pair provides the thumbprint for the Client Authentication certs being imported. 
              ${Information for Client Authentication CER Files Undergoing Import} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq $NodeMgmtCname
              }).'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' # <----- Yes, this is correct!
              if ($null -ne ${Information for Client Authentication CER Files Undergoing Import}) {
                foreach (${Information for Client Authentication CER File Undergoing Import} in ${Information for Client Authentication CER Files Undergoing Import}) {
                  #${Information for Client Authentication CER File Undergoing Import}.Resource_Title -match '^(?<Ignore>.+)\s(?<Three_Digit_Code>\d{3})$' > $null
                  ${Information for Client Authentication CER File Undergoing Import}.FriendlyName -match "^(?<Ignore_These_Characters>Local Account) $([System.Char]39)(?<Domain_NetBIOS_Name_OR_Cname_of_Config_Target_Mgmt_Interface>[0-9a-z-]+) (?<Three_Digit_Code>\d{3})$([System.Char]39)$([System.Char]36)" | Out-Null
                  #   "Local Account $([System.Char]39)$AD_NetBIOS ${Pseudo Primary Group ID}$([System.Char]39)"
                  $Resource_Title_Precursor = -join $(
                    "Import Client Authentication cert corresponding to"
                    [System.Char]32
                    "Local Account $([QuickMgmtCnameConversion]::CN($NodeMgmtCname)) $($Matches['Three_Digit_Code'])"
                  )
                  $Resource_Title = $Resource_Title_Precursor -replace '[^\w\d-\\ \.]','\\'
                  $Thumbprint = ${Information for Client Authentication CER File Undergoing Import}.Thumbprint
                  $FriendlyName = ${Information for Client Authentication CER File Undergoing Import}.FriendlyName
                  ${.cer File FullName} = ${Information for Client Authentication CER File Undergoing Import}.Path -replace '\.pfx$','.cer'
                  if (Test-Path -Path ${.cer File FullName}) {
                    $Content = [System.Convert]::ToBase64String([System.IO.File]::ReadAllBytes(${.cer File FullName}))
                    @{
                      Resource_Title       = $Resource_Title
                      Location             = 'LocalMachine'
                      Store                = 'My'
                      Thumbprint           = $Thumbprint
                      FriendlyName         = $FriendlyName
                      Path                 = ${.cer File FullName}
                      Content              = $Content
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )
          #endregion
          #endregion

          #region | !"Network Refined v2 with System account.ps1" | Adjust Driver Description & Advanced Properties for your physical network adapter hardware! |
          'Network Refined v2' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              #region | OS Instance-level Network Items |
              'Cname of Net IP Interface for Managing the OS Instance' = $NodeMgmtCname
              'OS Instance' = $(
                @{
                  'Dns Client Global Setting' = $(
                    #region |  |
                    $SuffixSearchList = $(
                      ${Registered Organization}
                      "ad.${Registered Organization}"
                      'abc.def.xyz'
                      'fabrikam.com'
                      'fourthcoffee.com'
                    )
                    $Resource_Title = "DnsClientGlobalSetting on the $NodeMgmtCname OS Instance"
                    #endregion
                    @{
                      Resource_Title       = $Resource_Title
                      IsSingleInstance     = 'Yes'
                      DevolutionLevel      = 0
                      SuffixSearchList     = $SuffixSearchList
                      UseDevolution        = $true
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Hosts File Entry Collection' = $(
                    @(
                      $(
                        $HostName = 'NoHost0'
                        @{
                          Resource_Title       = "Hosts file entry for $HostName on $NodeMgmtCname"
                          HostName             = $HostName
                          IPAddress            = '192.168.11.10'
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      $(
                        $HostName = 'NoHost1'
                        @{
                          Resource_Title       = "Hosts file entry for $HostName on $NodeMgmtCname"
                          HostName             = $HostName
                          IPAddress            = '192.168.11.11'
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                    )
                  )
                  'Windows Internet Name Service' = $(
                    @{
                      Resource_Title       = "Legacy WINS Settings on $NodeMgmtCname"
                      IsSingleInstance     = 'Yes'
                      EnableDns            = $false # DISABLE using DNS for WINS name resolution
                      EnableLmHosts        = $false
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              #endregion
              #region | Network Adapters Config + IPv4/IPv6 Interface Settings |
              'Adapters Config' = $(
                @(
                  $(${VLAN Title} = 'Administrative Control'; ${Network Adapter Index} = '0'; ${Adapter Hardware Type} = [AdapterHardwareType]::Mc;
                    #region |  |
                    ${VLAN ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${VLAN Title}.txt" -ErrorAction 'SilentlyContinue'
                    if ($null -ne ${VLAN ID-Binary}) {
                      ${VLAN ID-Base10} = [System.Convert]::ToInt32(${VLAN ID-Binary},2)
                      ${VLAN ID-Base10 Padded} = ${VLAN ID-Base10}.ToString('0000')
                    }
                    $InterfaceName = "${VLAN Title} ${Network Adapter Index} ${Adapter Hardware Type} Network Adapter"
                    ${MAC Address Raw} = $(
                      $HT = @{
                        Path             = "$env:Statics\MAC Address Space"
                        Recurse          = $false
                        File             = $true
                        ErrorAction      = 'SilentlyContinue'
                        PipelineVariable = 'file'
                      }
                      Get-ChildItem @HT | Where-Object -FilterScript {
                        $file.Name -eq "$NodeMgmtCname ${VLAN Title} ${Network Adapter Index}.txt"
                      } | Get-Content
                    )
                    ${MAC Address Hypenated} = $(
                      if ($null -ne ${MAC Address Raw}) {
                        $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
                          [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
                          [System.Void]$foreach.MoveNext()
                        }
                        [System.String]::Join('-',$ByteArray).ToUpper()
                      }
                    )
                    ${MAC Address Colons} = ${MAC Address Hypenated} -replace '-',':'
                    $DriverDescription = 'Intel(R) Ethernet Connection (17) I219-LM'
                    $PhysicalMediaType = '802.3'
                    #endregion
                    @{
                      #region | Network Adapter |
                      #region |  |
                      'VLAN Title'            = ${VLAN Title}
                      'Network Adapter Index' = ${Network Adapter Index}.ToLower()
                      'Adapter Hardware Type' = ${Adapter Hardware Type}
                      'VLAN ID-Binary'        = ${VLAN ID-Binary}
                      'VLAN ID-Base10'        = ${VLAN ID-Base10}
                      DriverDescription       = $DriverDescription
                      PhysicalMediaType       = $PhysicalMediaType
                      'MAC Address Raw'       = ${MAC Address Raw}
                      #endregion
                      'Net Adapter Name' = $(
                        #region |  |
                        $NewName = $InterfaceName
                        $Status = 'Disconnected'
                        $Resource_Title = "$NewName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          NewName              = $NewName
                          MacAddress           = ${MAC Address Hypenated}
                          DriverDescription    = $DriverDescription
                          Status               = $Status
                          PhysicalMediaType    = $PhysicalMediaType
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Net Adapter State' = $(
                        #region |  |
                        $Name = $InterfaceName
                        $State = 'Enabled'
                        $Resource_Title = "Enable $Name Network Adapter on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          State                = $State
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Set of Advanced Properties for this Network Adapter' = $(
                        #region |  |
                        $NetworkAdapterName = $InterfaceName
                        #~# $NetworkAdapterName = 'Administrative Control 0 Motherboard-connected Network Adapter'
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | % 'DisplayName' | Set-Clipboard
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Sort-Object -Property 'DisplayName' | Format-Table -AutoSize | clip.exe
                        #endregion
                        @(
                          $($RegistryKeyword = 'AdaptiveIFS'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Adaptive Inter-Frame Spacing      ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'EnablePME'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Enable PME      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'EEELinkAdvertisement'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Energy Efficient Ethernet     ----->   On
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*FlowControl'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Flow Control      ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'MasterSlave'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Gigabit Master Slave Mode     ----->   Auto Detect
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*InterruptModeration'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Interrupt Moderation      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'ITR'; $RegistryValue = '65535';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Interrupt Moderation Rate     ----->   Adaptive
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPv4 Checksum Offload     ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*JumboPacket'; $RegistryValue = '9014';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Jumbo Packet      ----->   9014
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv4'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload V2 (IPv4)      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv6'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload V2 (IPv6)      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'LinkNegotiationProcess'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Legacy Switch Compatibility Mode      ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'AutoPowerSaveModeEnabled'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Link Speed Battery Saver      ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'NetworkAddress'; $RegistryValue = ${MAC Address Raw};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Locally Administered Address      ----->   -
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'LogLinkStateEvent'; $RegistryValue = '51';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Log Link State Event      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PriorityVLANTag'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Packet Priority & VLAN      ----->   Packet Priority & VLAN Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'EnableK1'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # PCI Express Link Power Saving     ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMARPOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Protocol ARP Offload      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMNSOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Protocol NS Offload     ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PtpHardwareTimestamp'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # PTP Hardware Timestamp      ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*ReceiveBuffers'; $RegistryValue = '512';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Buffers     ----->   512
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'ReduceSpeedOnPowerDown'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Reduce Speed On Power Down      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*SoftwareTimestamp'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Software Timestamp      ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*SpeedDuplex'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Speed & Duplex      ----->   Auto Negotiation
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'SipsEnabled'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # System Idle Power Saver     ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv4)     ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv6)     ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TransmitBuffers'; $RegistryValue = '128';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Transmit Buffers      ----->   128
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv4)     ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv6)     ----->   Rx & Tx Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'ULPMode'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Ultra Low Power Mode      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'VlanId'; $RegistryValue = ${VLAN ID-Base10};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # VLAN ID     ----->   
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'WaitAutoNegComplete'; $RegistryValue = '2';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wait for Link     ----->   Auto Detect
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'WakeOnLink'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on Link Settings     ----->   Disabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnMagicPacket'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on Magic Packet      ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnPattern'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on Pattern Match     ----->   Enabled
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      'Binding States on this Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        <# A 'transport' or 'filter' on a network adapter has an associated 'binding state'. |
                          According to this document: 
                          start msedge.exe 'https://learn.microsoft.com/en-us/powershell/module/netadapter/set-netadapterbinding'
                          enabling or disabling a network adapter binding can automatically alter the Enabled/Disabled state of other network adapter bindings. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $AllBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding -AllBindings | Sort-Object 'ComponentId'
                          $AllBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID     Enabled
                          -----------                                     -----------     -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat         False
                          Nested Network Virtualization                   ms_l1vhlwf         True
                          Microsoft LLDP Protocol Driver                  ms_lldp            True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio          True
                          Client for Microsoft Networks                   ms_msclient        True
                          Microsoft NDIS Capture                          ms_ndiscap         True
                          NDIS Usermode I/O Protocol                      ms_ndisuio         True
                          NetBIOS Interface                               ms_netbios         True
                          WINS Client(TCP/IP) Protocol                    ms_netbt           True
                          QoS Packet Scheduler                            ms_pacer           True
                          Point to Point Protocol Over Ethernet           ms_pppoe           True
                          Microsoft RDMA - NDK                            ms_rdma_ndk        True
                          Link-Layer Topology Discovery Responder         ms_rspndr          True
                          File and Printer Sharing for Microsoft Networks ms_server          True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip           True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6          True
                          WFP Native MAC Layer LightWeight Filter         ms_wfplwf_lower    True
                          WFP 802.3 MAC Layer LightWeight Filter          ms_wfplwf_upper    True
                          Hyper-V Extensible Virtual Switch               vms_pp            False   <--- Prior to defining the External Hyper-V Switch & rebinding
                          the IP Interface from the mobo-connected network adapter to the abstraction-based network adapter. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $VisibleBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding | Sort-Object 'ComponentId'
                          $VisibleBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID Enabled
                          -----------                                     ----------- -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat     False
                          Nested Network Virtualization                   ms_l1vhlwf     True
                          Microsoft LLDP Protocol Driver                  ms_lldp        True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio      True
                          Client for Microsoft Networks                   ms_msclient    True
                          QoS Packet Scheduler                            ms_pacer       True
                          Link-Layer Topology Discovery Responder         ms_rspndr      True
                          File and Printer Sharing for Microsoft Networks ms_server      True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip       True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6      True
                          Hyper-V Extensible Virtual Switch               vms_pp        False   <--- Prior to defining the External Hyper-V Switch & rebinding
                          the IP Interface from the mobo-connected network adapter to the abstraction-based network adapter. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                        #>
                        #endregion
                        @( # Binding States of transports and filters on this 'Intel(R) Ethernet Connection (17) I219-LM' network adapter |
                          $($ComponentId = 'ms_implat'; $State = 'Disabled' # Microsoft Network Adapter Multiplexor Protocol |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_l1vhlwf'; $State = 'Enabled' # Nested Network Virtualization |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lldp'; $State = 'Enabled' # Microsoft LLDP Protocol Driver | IEEE 802.1AB Link Layer Discovery Protocol. Supports Microsoft Data Center Networking (DCN) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lltdio'; $State = 'Enabled' # Link-Layer Topology Discovery Mapper I/O Driver |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_msclient'; $State = 'Enabled' # Client for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_pacer'; $State = 'Enabled' # QoS Packet Scheduler |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_rspndr'; $State = 'Enabled' # Link-Layer Topology Discovery Responder |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_server'; $State = 'Enabled' # File and Printer Sharing for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip'; $State = 'Enabled' # Internet Protocol Version 4 (TCP/IPv4) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip6'; $State = 'Enabled' # Internet Protocol Version 6 (TCP/IPv6) | Do not disable IPv6 on the network adapter |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'vms_pp'; $State = 'Enabled' # Hyper-V Extensible Virtual Switch |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      '_Firewall Rule Set' = $(@(@{}))
                      '_Firewall Profile Set' = $(@(@{}))
                      'Remote Direct Memory Access' = $(
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRdma -Name $Name | Format-List
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRdma -Name $_ -IncludeHidden}
                        $Resource_Title = "RDMA for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Side Scaling' = $(
                        #region |  |
                        $Name  = $InterfaceName
                        # Get-NetAdapterRss -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRss -Name $_ -IncludeHidden}
                        $Resource_Title = "RSS for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Segment Coalescing' = $( # Also see the Rsc Advanced Properties on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRsc -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRsc -Name $_ -IncludeHidden | Format-Table -AutoSize}
                        $Resource_Title = "RSC for IPv4 and IPv6 on $Name $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Protocol             = 'All'
                          State                = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable NetBIOS on Network Adapter?' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        $Setting = 'Disable'
                        #$Setting = 'Enable'
                        $Resource_Title = "NetBIOS $Setting for $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          InterfaceAlias       = $InterfaceAlias
                          Setting              = $Setting
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable WINS Client on Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        #endregion
                        @{
                          Resource_Title       = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname"
                          InterfaceAlias       = $InterfaceAlias
                          Address              = 'Exclude to remove all WINS servers'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv4 Interface on the Network Adapter |
                      'All Settings on the IPv4 Interface bound to this Network Adapter' = $(
                        #region |  |
                        $AddressFamily = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AddressFamily]::IPv4
                        $InterfaceAlias = $InterfaceName # The 'InterfaceName' attribute of a Network Adapter is the 'InterfaceAlias' of the Net IP Interface
                        ${State of DHCP Client on IPv4 Interface}  = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Dhcp]::Enabled

                        $IPAddressFilePath = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\$NodeMgmtCname ${Network Adapter Index}.txt"
                        $IsIPAddressFilePresent = Test-Path -Path $IPAddressFilePath
                        if ($IsIPAddressFilePresent) {
                          ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                          ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                        }
                        #endregion
                        @{
                          'Consumed by DHCP Server' = $(
                            #region |  |
                            ${Name of DHCP Reservation} = "$NodeMgmtCname ${Network Adapter Index} ${Adapter Hardware Type} within ${VLAN Title}"
                            $Resource_Title = "DHCP Reservation Titled ${Name of DHCP Reservation}"  -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            if ($IsIPAddressFilePresent) {
                              ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                              ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                              $ScopeId = Get-NetworkSummary -IPAddress ${IPAddress + CIDR} | Select-Object -ExpandProperty 'NetworkAddress' | Select-Object -ExpandProperty 'IPAddressToString'
                              @{
                                'Reservation' = $(
                                  @{
                                    Resource_Title   = $Resource_Title
                                    IPAddress        = ${IPAddress No CIDR}
                                    ScopeID          = $ScopeID
                                    ClientMACAddress = ${MAC Address Hypenated}
                                    AddressFamily    = $AddressFamily
                                    Name             = ${Name of DHCP Reservation}
                                    Ensure           = 'Present'
                                  }
                                )
                                'Net IP Interface-level Options' = $(
                                  @{
                                    'Option 001' = $()
                                    'Option 003' = $()
                                    'Option 006' = $()
                                    'Option 015' = $()
                                  }
                                )
                              }
                            }
                          )
                          'DNS Resource Record Precursor for Net IP Interface' = $()
                          'State of DHCP Client on IPv4 Interface' = ${State of DHCP Client on IPv4 Interface}
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- IPv4 Interface on Network Adapter' = $()
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- Static or Dynamic IP Address of IPv4 Interface' = $()
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- Option for Static IPv4 Address' = $()
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- IP Address of Default Gateway on Static IPv4 Interface' = $()
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- IP Address of DNS Server on Static IPv4 Interface' = $()
                          '_This Net IP Interface is transplanted to the ABSTRACTION-BASED network adapter -- Static IPv4 Route Set' = $()
                          'Large Send Offload version 2' = $(
                            #region |  |
                            $Name = $InterfaceName
                            ${LSOv2 for IPv4 State} = $false
                            # Get-NetAdapter | % 'Name' | % {Get-NetAdapterLso -Name $_} | Format-Table -AutoSize
                            $Resource_Title = "LSOv2 for Net IP Interface $Name in address family $AddressFamily on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              Name                 = $Name
                              Protocol             = $AddressFamily
                              State                = ${LSOv2 for IPv4 State}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv6 Interface on the Network Adapter |
                      'All Settings on the IPv6 Interface bound to this Network Adapter' = $()
                      #endregion
                    }
                  )
                  $(${VLAN Title} = 'Administrative Control'; ${Network Adapter Index} = '0'; ${Adapter Hardware Type} = [AdapterHardwareType]::Ab;
                    #region |  |
                    ${VLAN ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${VLAN Title}.txt" -ErrorAction 'SilentlyContinue'
                    if ($null -ne ${VLAN ID-Binary}) {
                      ${VLAN ID-Base10} = [System.Convert]::ToInt32(${VLAN ID-Binary},2)
                      ${VLAN ID-Base10 Padded} = ${VLAN ID-Base10}.ToString('0000')
                    }
                    $InterfaceName = "${VLAN Title} ${Network Adapter Index} ${Adapter Hardware Type} Network Adapter"
                    ${MAC Address Raw} = $(
                      ${Switch Type} = 'Internal'
                      switch (${Switch Type}) {
                        'Internal' {
                          (Get-NetAdapter -InterfaceDescription 'Hyper-V Virtual Ethernet Adapter' -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'MacAddress') -replace '-',''
                        }
                        'External' {
                          $HT = @{
                            Path             = "$env:Statics\MAC Address Space"
                            Recurse          = $false
                            File             = $true
                            ErrorAction      = 'SilentlyContinue'
                            PipelineVariable = 'file'
                          }
                          Get-ChildItem @HT | Where-Object -FilterScript {
                            $file.Name -eq "$NodeMgmtCname ${VLAN Title} ${Network Adapter Index}.txt"
                          } | Get-Content
                        }
                      }
                    )
                    ${MAC Address Hypenated} = $(
                      if ($null -ne ${MAC Address Raw}) {
                        $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
                          [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
                          [System.Void]$foreach.MoveNext()
                        }
                        [System.String]::Join('-',$ByteArray).ToUpper()
                      }
                    )
                    ${MAC Address Colons} = ${MAC Address Hypenated} -replace '-',':'
                    $DriverDescription = 'Hyper-V Virtual Ethernet Adapter'
                    $InterfaceDescription = 'Hyper-V Virtual Ethernet Adapter'
                    $PhysicalMediaType = 'Unspecified'
                    <# NOTE | re-write this |
                      Original $InterfaceName follows the pattern
                      $InterfaceName = "vEthernet (${Name Of Hyper-V Switch})"
                      So life for this abstraction-based network adapter began as
                      $InterfaceName = 'vEthernet (SET-enabled External vSwitch)'
                    #>
                    #endregion
                    @{
                      #region | Network Adapter |
                      #region |  |
                      'VLAN Title'            = ${VLAN Title}
                      'Network Adapter Index' = ${Network Adapter Index}.ToLower()
                      'Adapter Hardware Type' = ${Adapter Hardware Type}
                      'VLAN ID-Binary'        = ${VLAN ID-Binary}
                      'VLAN ID-Base10'        = ${VLAN ID-Base10}
                      DriverDescription       = $DriverDescription
                      PhysicalMediaType       = $PhysicalMediaType
                      'MAC Address Raw'       = ${MAC Address Raw}
                      #endregion
                      'Net Adapter Name' = $(
                        #region |  |
                        $NewName = $InterfaceName
                        $Status = 'Up'
                        $Resource_Title = "$NewName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          NewName              = $NewName
                          MacAddress           = ${MAC Address Hypenated}
                          DriverDescription    = $DriverDescription
                          Status               = $Status
                          PhysicalMediaType    = $PhysicalMediaType
                          InterfaceDescription = $InterfaceDescription
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Net Adapter State' = $(
                        #region |  |
                        $Name = $InterfaceName
                        $State = 'Enabled'
                        $Resource_Title = "Enable $Name Network Adapter on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          State                = $State
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Set of Advanced Properties for this Network Adapter' = $(
                        #region |  |
                        $NetworkAdapterName = $InterfaceName
                        #~# $NetworkAdapterName = 'Administrative Control 0 Abstraction-based Network Adapter'
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | % 'DisplayName' | Set-Clipboard
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Sort-Object -Property 'DisplayName' | Format-Table -AutoSize | clip.exe
                        #endregion
                        @(
                          $($RegistryKeyword = '*JumboPacket'; $RegistryValue = '9014';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Jumbo Packet
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'NetworkAddress'; $RegistryValue = ${MAC Address Raw};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Address
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPv4 Checksum Offload 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          
                          $($RegistryKeyword = '*IPsecOffloadV2'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPSec Offload 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv4'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload Version 2 (IPv4) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv6'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload Version 2 (IPv6) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*MaxRssProcessors'; $RegistryValue = '8';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum Number of RSS Processors 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NetworkDirect'; $RegistryValue = '1'; # NetworkDirect is RDMA while Packet Direct is something else. 
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Direct (RDMA) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NumRSSQueues'; $RegistryValue = '8';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum Number of RSS Queues 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RscIPv4'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Recv Segment Coalescing (IPv4) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RscIPv6'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Recv Segment Coalescing (IPv6) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSS'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Side Scaling 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RssBaseProcNumber'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # RSS Base Processor Number 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RssMaxProcNumber'; $RegistryValue = '63';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum RSS Processor Number 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSSProfile'; $RegistryValue = '2';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # RSS Profile 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv4) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv6) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv4) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv6) 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      'Binding States on this Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        <#
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $AllBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding -AllBindings | Sort-Object 'ComponentId'
                          $AllBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID     Enabled
                          -----------                                     -----------     -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat         False
                          Nested Network Virtualization                   ms_l1vhlwf         True
                          Microsoft LLDP Protocol Driver                  ms_lldp            True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio          True
                          Client for Microsoft Networks                   ms_msclient        True
                          Microsoft NDIS Capture                          ms_ndiscap         True
                          NDIS Usermode I/O Protocol                      ms_ndisuio         True
                          NetBIOS Interface                               ms_netbios         True
                          WINS Client(TCP/IP) Protocol                    ms_netbt           True
                          QoS Packet Scheduler                            ms_pacer           True
                          Point to Point Protocol Over Ethernet           ms_pppoe           True
                          Microsoft RDMA - NDK                            ms_rdma_ndk        True
                          Link-Layer Topology Discovery Responder         ms_rspndr          True
                          File and Printer Sharing for Microsoft Networks ms_server          True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip           True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6          True
                          WFP Native MAC Layer LightWeight Filter         ms_wfplwf_lower    True
                          WFP 802.3 MAC Layer LightWeight Filter          ms_wfplwf_upper    True
                          Hyper-V Extensible Virtual Switch               vms_pp            False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $VisibleBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding | Sort-Object 'ComponentId'
                          $VisibleBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID Enabled
                          -----------                                     ----------- -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat     False
                          Nested Network Virtualization                   ms_l1vhlwf     True
                          Microsoft LLDP Protocol Driver                  ms_lldp        True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio      True
                          Client for Microsoft Networks                   ms_msclient    True
                          QoS Packet Scheduler                            ms_pacer       True
                          Link-Layer Topology Discovery Responder         ms_rspndr      True
                          File and Printer Sharing for Microsoft Networks ms_server      True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip       True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6      True
                          Hyper-V Extensible Virtual Switch               vms_pp        False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                        #>
                        #endregion
                        @( # Binding States of transports and filters on the abstraction-based network adapter associated with 'Intel(R) Ethernet Connection (17) I219-LM' |
                          $($ComponentId = 'ms_implat'; $State = 'Disabled' # Microsoft Network Adapter Multiplexor Protocol |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_l1vhlwf'; $State = 'Enabled' # Nested Network Virtualization |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lldp'; $State = 'Enabled' # Microsoft LLDP Protocol Driver | IEEE 802.1AB Link Layer Discovery Protocol. Supports Microsoft Data Center Networking (DCN) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lltdio'; $State = 'Enabled' # Link-Layer Topology Discovery Mapper I/O Driver |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_msclient'; $State = 'Enabled' # Client for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_pacer'; $State = 'Enabled' # QoS Packet Scheduler |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_rspndr'; $State = 'Enabled' # Link-Layer Topology Discovery Responder |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_server'; $State = 'Enabled' # File and Printer Sharing for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip'; $State = 'Enabled' # Internet Protocol Version 4 (TCP/IPv4) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip6'; $State = 'Enabled' # Internet Protocol Version 6 (TCP/IPv6) | Do not disable IPv6 on the network adapter |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'vms_pp'; $State = 'Disabled' # Hyper-V Extensible Virtual Switch |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      '_Firewall Rule Set' = $(@(@{}))
                      '_Firewall Profile Set' = $(@(@{}))
                      'Remote Direct Memory Access' = $( # Also inspect the 'Network Direct (RDMA)' Advanced Property on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRdma -Name $Name | Format-List
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRdma -Name $_ -IncludeHidden}
                        $Resource_Title = "RDMA for interface $Name on $NodeMgmtCname"
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                          DriverDescription    = $DriverDescription
                        }
                      )
                      'Receive Side Scaling' = $(
                        #region |  |
                        $Name  = $InterfaceName
                        # Get-NetAdapterRss -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRss -Name $_ -IncludeHidden}
                        $Resource_Title = "RSS for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Segment Coalescing' = $( # Also see the Rsc Advanced Properties on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRsc -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRsc -Name $_ -IncludeHidden | Format-Table -AutoSize}
                        $Resource_Title = "RSC for IPv4 and IPv6 on $Name $NodeMgmtCname"
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Protocol             = 'All'
                          State                = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                          DriverDescription    = $DriverDescription
                        }
                      )
                      'Disable NetBIOS on Network Adapter?' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        $Setting = 'Disable'
                        $Resource_Title = "NetBIOS $Setting for $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          InterfaceAlias       = $InterfaceAlias
                          Setting              = $Setting
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable WINS Client on Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        $Resource_Title = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          InterfaceAlias       = $InterfaceAlias
                          Address              = 'Exclude to remove all WINS servers'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv4 Interface on the Network Adapter |
                      'All Settings on the IPv4 Interface bound to this Network Adapter' = $(
                        #region |  |
                        $AddressFamily = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AddressFamily]::IPv4
                        $InterfaceAlias = $InterfaceName # The 'InterfaceName' attribute of a Network Adapter is the 'InterfaceAlias' of the Net IP Interface
                        ${State of DHCP Client on IPv4 Interface}  = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Dhcp]::Enabled

                        $IPAddressFilePath = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\$NodeMgmtCname ${Network Adapter Index}.txt"
                        $IsIPAddressFilePresent = Test-Path -Path $IPAddressFilePath
                        if ($IsIPAddressFilePresent) {
                          ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                          ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                        }
                        
                        ${Default Gateway IPv4 Address File Path} = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\default-gateway 2.txt"
                        ${Is Default Gateway IPv4 Address File Present} = Test-Path -Path ${Default Gateway IPv4 Address File Path}
                        if (${Is Default Gateway IPv4 Address File Present}) {
                          ${Default Gateway IPv4 Address-Binary} = Get-Content -Path ${Default Gateway IPv4 Address File Path}
                          ${Default Gateway IPv4 Address-DDN} = ${Default Gateway IPv4 Address-Binary} | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                        }
                        #endregion
                        @{
                          'Consumed by DHCP Server' = $(
                            #region |  |
                            ${Name of DHCP Reservation} = "$NodeMgmtCname ${Network Adapter Index} ${Adapter Hardware Type} within ${VLAN Title}"
                            $Resource_Title = "DHCP Reservation Titled ${Name of DHCP Reservation}"  -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            if ($IsIPAddressFilePresent) {
                              ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                              ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                              $ScopeId = Get-NetworkSummary -IPAddress ${IPAddress + CIDR} | Select-Object -ExpandProperty 'NetworkAddress' | Select-Object -ExpandProperty 'IPAddressToString'
                              @{
                                'Reservation' = $(
                                  @{
                                    Resource_Title   = $Resource_Title
                                    IPAddress        = ${IPAddress No CIDR}
                                    ScopeID          = $ScopeID
                                    ClientMACAddress = ${MAC Address Hypenated}
                                    AddressFamily    = $AddressFamily
                                    Name             = ${Name of DHCP Reservation}
                                    Ensure           = 'Present'
                                  }
                                )
                                'Net IP Interface-level Options' = $(
                                  @{
                                    'Option 001' = $()
                                    'Option 003' = $()
                                    'Option 006' = $()
                                    'Option 015' = $()
                                  }
                                )
                              }
                            }
                          )
                          'DNS Resource Record Precursor for Net IP Interface' = $()
                          'State of DHCP Client on IPv4 Interface' = ${State of DHCP Client on IPv4 Interface}
                          'Default Gateway IPv4 Address-DDN' = ${Default Gateway IPv4 Address-DDN}
                          'IPv4 Interface on Network Adapter' = $(
                            #region |  |
                            $AdvertiseDefaultRoute           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AdvertiseDefaultRoute]::Disabled
                            $Advertising                     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Advertising]::Disabled
                            $AutomaticMetric                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AutomaticMetric]::Enabled
                            $DirectedMacWolPattern           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.DirectedMacWolPattern]::Disabled
                            $EcnMarking                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.EcnMarking]::AppDecide
                            $ForceArpNdWolPattern            = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ForceArpNdWolPattern]::Disabled
                            $Forwarding                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Forwarding]::Disabled
                            $IgnoreDefaultRoutes             = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.IgnoreDefaultRoutes]::Disabled
                            $InterfaceMetric                 = [System.Int32]25
                            $ManagedAddressConfiguration     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ManagedAddressConfiguration]::Enabled
                            $NeighborUnreachabilityDetection = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.NeighborUnreachabilityDetection]::Enabled
                            $NlMtu                           = [System.Int32]1500
                            $OtherStatefulConfiguration      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.OtherStatefulConfiguration]::Enabled
                            $RouterDiscovery                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.RouterDiscovery]::ControlledByDHCP
                            $WeakHostReceive                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostReceive]::Disabled
                            $WeakHostSend                    = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostSend]::Disabled
                            # Get-NetIPInterface -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Format-List -Property 'InterfaceAlias','AddressFamily','AdvertiseDefaultRoute','Advertising','AutomaticMetric','Dhcp','DirectedMacWolPattern','EcnMarking','ForceArpNdWolPattern','Forwarding','IgnoreDefaultRoutes','InterfaceMetric','ManagedAddressConfiguration','NeighborUnreachabilityDetection','NlMtu','OtherStatefulConfiguration','RouterDiscovery','WeakHostReceive','WeakHostSend'
                            $Resource_Title = "$AddressFamily Interface with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title                  = $Resource_Title
                              AddressFamily                   = $AddressFamily
                              InterfaceAlias                  = $InterfaceAlias
                              AdvertiseDefaultRoute           = $AdvertiseDefaultRoute
                              Advertising                     = $Advertising
                              AutomaticMetric                 = $AutomaticMetric
                              Dhcp                            = ${State of DHCP Client on IPv4 Interface}
                              DirectedMacWolPattern           = $DirectedMacWolPattern
                              EcnMarking                      = $EcnMarking
                              ForceArpNdWolPattern            = $ForceArpNdWolPattern
                              Forwarding                      = $Forwarding
                              IgnoreDefaultRoutes             = $IgnoreDefaultRoutes
                              InterfaceMetric                 = $InterfaceMetric
                              ManagedAddressConfiguration     = $ManagedAddressConfiguration
                              NeighborUnreachabilityDetection = $NeighborUnreachabilityDetection
                              NlMtu                           = $NlMtu
                              OtherStatefulConfiguration      = $OtherStatefulConfiguration
                              RouterDiscovery                 = $RouterDiscovery
                              WeakHostReceive                 = $WeakHostReceive
                              WeakHostSend                    = $WeakHostSend
                              PsDscRunAsCredential            = $PsDscRunAsCredential
                            }
                          )
                          'Static or Dynamic IP Address of IPv4 Interface' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "$AddressFamily Address with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              IPAddress            = ${IPAddress + CIDR}
                              KeepExistingAddress  = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                              # While the below key-value pairs are *NOT* properties on the 'IPAddress' DSC Resource,
                              # they're used in other areas of this Environment Data file. 
                              Dhcp                 = ${State of DHCP Client on IPv4 Interface}
                              IPAddressFilePath    = $IPAddressFilePath
                            }
                          )
                          'Option for Static IPv4 Address' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Select-Object -ExpandProperty 'SkipAsSource'
                            $Resource_Title = "IPAddress Option on $InterfaceAlias" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              IPAddress            = ${IPAddress No CIDR}
                              SkipAsSource         = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of Default Gateway on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-NetDefaultRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of Default Gateway to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will forward extra-subnet traffic" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = ${Default Gateway IPv4 Address-DDN}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of DNS Server on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-DnsClientServerStaticAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of DNS server to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will transmit DNS queries" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = @(${DNS Server IPv4 Address Collection})
                              Validate             = $true
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'Static IPv4 Route Set' = $(
                            #region |  |
                            # Get-NetRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            #endregion
                            @(
                              $($DestinationPrefix = '255.255.255.255/32'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $($DestinationPrefix = '224.0.0.0/4'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            )
                          )
                          'Large Send Offload version 2' = $(
                            #region |  |
                            $Name = $InterfaceName
                            ${LSOv2 for IPv4 State} = $false
                            # Get-NetAdapter | % 'Name' | % {Get-NetAdapterLso -Name $_} | Format-Table -AutoSize
                            $Resource_Title = "LSOv2 for Net IP Interface $Name in address family $AddressFamily on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              Name                 = $Name
                              Protocol             = $AddressFamily
                              State                = ${LSOv2 for IPv4 State}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv6 Interface on the Network Adapter |
                      'All Settings on the IPv6 Interface bound to this Network Adapter' = $()
                      #endregion
                    }
                  )
                  [System.Void]$(${VLAN Title} = 'Virtualized Workloads'; ${Network Adapter Index} = '0'; ${Adapter Hardware Type} = [AdapterHardwareType]::Mc;
                    #region |  |
                    ${VLAN ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${VLAN Title}.txt" -ErrorAction 'SilentlyContinue'
                    if ($null -ne ${VLAN ID-Binary}) {
                      ${VLAN ID-Base10} = [System.Convert]::ToInt32(${VLAN ID-Binary},2)
                      ${VLAN ID-Base10 Padded} = ${VLAN ID-Base10}.ToString('0000')
                    }
                    $InterfaceName = "${VLAN Title} ${Network Adapter Index} ${Adapter Hardware Type} Network Adapter"
                    ${MAC Address Raw} = $(
                      $HT = @{
                        Path             = "$env:Statics\MAC Address Space"
                        Recurse          = $false
                        File             = $true
                        ErrorAction      = 'SilentlyContinue'
                        PipelineVariable = 'file'
                      }
                      Get-ChildItem @HT | Where-Object -FilterScript {
                        $file.Name -eq "$NodeMgmtCname ${VLAN Title} ${Network Adapter Index}.txt"
                      } | Get-Content
                    )
                    ${MAC Address Hypenated} = $(
                      if ($null -ne ${MAC Address Raw}) {
                        $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
                          [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
                          [System.Void]$foreach.MoveNext()
                        }
                        [System.String]::Join('-',$ByteArray).ToUpper()
                      }
                    )
                    ${MAC Address Colons} = ${MAC Address Hypenated} -replace '-',':'
                    $DriverDescription = 'Realtek PCIe GbE Family Controller'
                    $PhysicalMediaType = '802.3'
                    #endregion
                    @{
                      #region | Network Adapter |
                      #region |  |
                      'VLAN Title'            = ${VLAN Title}
                      'Network Adapter Index' = ${Network Adapter Index}.ToLower()
                      'Adapter Hardware Type' = ${Adapter Hardware Type}
                      'VLAN ID-Binary'        = ${VLAN ID-Binary}
                      'VLAN ID-Base10'        = ${VLAN ID-Base10}
                      DriverDescription       = $DriverDescription
                      PhysicalMediaType       = $PhysicalMediaType
                      'MAC Address Raw'       = ${MAC Address Raw}
                      #endregion
                      'Net Adapter Name' = $(
                        #region |  |
                        $NewName = $InterfaceName
                        $Status = 'Disconnected'
                        $Resource_Title = "$NewName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          NewName              = $NewName
                          MacAddress           = ${MAC Address Hypenated}
                          DriverDescription    = $DriverDescription
                          Status               = $Status
                          PhysicalMediaType    = $PhysicalMediaType
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Net Adapter State' = $(
                        #region |  |
                        $Name = $InterfaceName
                        $State = 'Enabled'
                        $Resource_Title = "Enable $Name Network Adapter on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          State                = $State
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Set of Advanced Properties for this Network Adapter' = $(
                        #region |  |
                        $NetworkAdapterName = $InterfaceName
                        #~# $NetworkAdapterName = 'Virtualized Workloads 0 Motherboard-connected Network Adapter'
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | % 'DisplayName' | Set-Clipboard
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Sort-Object -Property 'DisplayName' | Format-Table -AutoSize
                        #endregion
                        @(
                          $($RegistryKeyword = '*SpeedDuplex'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Speed & Duplex. Switch link speed and duplex. '0' means auto-negotiation is selected, configures the Tx and Rx sides to agree on the best speed. 
                            # '6' means "1.0 Gbps Full Duplex". Just use auto-negotiation. 
                            # I once resolved an issue at the help desk where the root cause ended up being mice that partially chewed through an Ethernet cable. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'NetworkAddress'; $RegistryValue = ${MAC Address Raw};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Address changes the MAC address of network card.
                            # Do not input the broadcast MAC address or a multicast MAC address. "If so, the driver stops to load after the wrong MAC address changed"
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPv4 Checksum Offload. OS can offload IPv4 checksum calculation to hardware instead of calculating in software. 
                            # '3' means IPv4 Checksum Offload is enabled for both transmit (Tx) and receive (Rx) data streams. 
                            # If 'IPv4 Checksum Offload' is disabled then the OS uses its software routine to calculate the checksum, which is guaranteed to be slower. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv4)
                            # OS offloads IPv4 TCP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv4)
                            # OS offloads IPv4 UDP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv4'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload v2 (IPv4)
                            # OS offloads large TCP/IPv4 segmentation from software to hardware. 
                            # This could improve transfer speed and reduce CPU utilization. 
                            # See the JumboPacket/JumboFrames section for the rationale behind disabling LSOv2
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv6'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload v2 (IPv6). Same idea as LSOv2 for IPv4. 
                            # See the JumboPacket/JumboFrames section for the rationale behind disabling LSOv2
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*FlowControl'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Flow Control. If the network shows signs of congestion, Flow Control can pause/stop TX side sending to prevent lost packets.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PriorityVLANTag'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Priority & VLAN
                            # "Priority & VLAN Enabled" means both Priority and VLAN are enabled
                            # "Priority Enabled" means VLAN ID on network adapter is set to Zero and only Priority is supported
                            # "VLAN Enabled" means only changing VLAN IDs is supported and Priority is locked to 0
                            # "Priority & VLAN Disabled" means "Both Priority and VLAN are disabled", which probably means VLAN ID on network adapter is 0, as is the Priority value.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*InterruptModeration'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Interrupt Moderation. From RealTek's documentation: 
                            # "The interrupts are automatically trigger in a period. This reduces CPU utilization and improve throughput."
                            # Good enough for me. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*ReceiveBuffers'; $RegistryValue = '512';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Buffers. This is bullshit: 
                            # Driver for Windows Server 2022 limited ReceiveBuffers to 1024
                            # Driver for Windows Server 2025 limits ReceiveBuffers to 512!
                            # RealTek is rotten to the core. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TransmitBuffers'; $RegistryValue = '128';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Transmit Buffers. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*JumboPacket'; $RegistryValue = '9014';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Jumbo Frame. DisplayName is 'Jumbo Frame'. RegistryKeyword is '*JumboPacket'. 
                            # RealTek's FAQ: 
                            ## Q. What is Jumbo Frame What is the purpose of this feature
                            ## A. This feature is for performance. It increases the maximum length of one packet.
                            ##
                            ## It is out of ethernet specific and has ethernet switch/hub compatibility. If the ethernet switch could not support the jumbo frame, the packet will be discarded.
                            ## Users may directly link the 2 machines to avoid the maximum length limitation but this also limit the connectivity.
                            ## Driver will disable Large Send Offload (IPv4) after user enables this feautre, TCP/IP could has better performance if it use jumbo frame without large send.
                            ## If users enable both of them, the driver automatically chooses Jumbo Packet.
                            ## For switch compatibility and TCP/IP performance, it is better to use Large Send Offload (IPv4) rather than Jumbo frame
                            ##
                            ## Althrough, the Advanced page has Disable, 2KB MTU, 3KB MTU, ... 7KB MTU. Driver will not enable the option which exceeds the NIC hardware limitation.
                            ## If exceeds, driver automatically decreases the length to a proper value.
                            ## How to verify jumboframe works :
                            ## 1. Both sides enable the jumboframe to a identical value.
                            ## If two sides has different jumboframe length limitation, use smaller value.
                            ## For example, cardbus 8169 and PCI 8169 should use 3KB.
                            ## 2. Both side must disable firewall.
                            ## 3. To avoid switch/hub compatiblity issue , please connect the two NICs directly.
                            ## 4. Ping a large packet to the other machine. Ping xxx.xxx.xxx.xxx -l 65000
                            ## 5. If responses successfully, the jumboframe works.
                            # So elect either JumboFrames or LSOv2, but not both. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'S5WakeOnLan'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # First some vocab. PHY is not an acronym. It's short for "PHYsical layer transceiver", which is a hardware component frequently built into 
                            # Ethernet devices. Here's documentation on PHYs: 'https://www.ti.com/en-us/design-development/educational-resources/video/6116551204001' 
                            # Shutdown Wake-On-Lan. 
                            ## "Enabled" means system could wakeup from shutdown by magic packet. PHY component of Ethernet hardware kept ON. 
                            ## "Disabled" means PHY turn off to reduce power consumption but could NOT wakeup by magic packet
                            # "Shutdown Wake-On-Lan" is for power conservation. Affects shutdown mode (S5) power consumption. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'AutoDisableGigabit'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Auto Disable Gigabit
                            ## Disabled : Always enable gigabit
                            ## Re-Link, Battery : auto disabled gigabit when re-link and using battery
                            ## Re-Link, Battery or AC : auto disabled gigabit when re-link
                            ## When users change the setting to Re-Link and user unplugs and plugs network cable again, the driver will automatically disable gigabit capability.
                            ## Gigabit has much higher power consumption than 10/100 MBps. For notebook users, it is recommended to turn on this to reduce power consumption.
                            ## This option MUST change to Re-Link to enable Auto Disable Phy"
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'PowerSavingMode'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Power Saving Mode
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSS'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Side Scaling
                            ## 1. This feature is for better CPU utilization balance while internet browsing and file copying.
                            ## 2. This is especially good for complex homepage content with a lot of pictures. Because OS will create one TCP connection for each picture. Those TCP connections will dispatch to different CPUs. From driver layer to application layer, data transfer and picture decoding runs on different CPU.
                            ## 3. This feature could not incorease total throughput. It designed for better CPU utilization. The network performance benchmark tool may show that the total throughput decreased when RSS enabled.
                            ## 4. It is recommend end-user who care better CPU utilization to enable this feature.
                            ## 5. When RSS enabled, driver allocates two distinct receive buffer. The receiving buffer size is two times than RSS disabled.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'RegVlanID'; $RegistryValue = ${VLAN ID-Base10};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # VLAN ID
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*EEE'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Energy-Efficient Ethernet. Disable this nonsense, whatever it is. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'EnableGreenEthernet'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Green Ethernet. Disable this nonsense, whatever it is. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv6)
                            # OS offloads IPv4 TCP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*ModernStandbyWoLMagicPacket'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on magic packet when system is in the S0ix power state
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NumRssQueues'; $RegistryValue = '4';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum Number of RSS Queues
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMARPOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # ARP Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMNSOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # NS Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnMagicPacket'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on Magic Packet
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnPattern'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on pattern match-Not quite sure what this means
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'WolShutdownLinkSpeed'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # WOL & Shutdown Link Speed
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      'Binding States on this Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        <#
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $AllBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding -AllBindings | Sort-Object 'ComponentId'
                          $AllBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID     Enabled
                          -----------                                     -----------     -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat         False
                          Nested Network Virtualization                   ms_l1vhlwf         True
                          Microsoft LLDP Protocol Driver                  ms_lldp            True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio          True
                          Client for Microsoft Networks                   ms_msclient        True
                          Microsoft NDIS Capture                          ms_ndiscap         True
                          NDIS Usermode I/O Protocol                      ms_ndisuio         True
                          NetBIOS Interface                               ms_netbios         True
                          WINS Client(TCP/IP) Protocol                    ms_netbt           True
                          QoS Packet Scheduler                            ms_pacer           True
                          Point to Point Protocol Over Ethernet           ms_pppoe           True
                          Microsoft RDMA - NDK                            ms_rdma_ndk        True
                          Link-Layer Topology Discovery Responder         ms_rspndr          True
                          File and Printer Sharing for Microsoft Networks ms_server          True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip           True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6          True
                          WFP Native MAC Layer LightWeight Filter         ms_wfplwf_lower    True
                          WFP 802.3 MAC Layer LightWeight Filter          ms_wfplwf_upper    True
                          Hyper-V Extensible Virtual Switch               vms_pp            False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $VisibleBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding | Sort-Object 'ComponentId'
                          $VisibleBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID Enabled
                          -----------                                     ----------- -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat     False
                          Nested Network Virtualization                   ms_l1vhlwf     True
                          Microsoft LLDP Protocol Driver                  ms_lldp        True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio      True
                          Client for Microsoft Networks                   ms_msclient    True
                          QoS Packet Scheduler                            ms_pacer       True
                          Link-Layer Topology Discovery Responder         ms_rspndr      True
                          File and Printer Sharing for Microsoft Networks ms_server      True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip       True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6      True
                          Hyper-V Extensible Virtual Switch               vms_pp        False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                        #>
                        #endregion
                        @( # Binding States of transports and filters on this 'Realtek PCIe GbE Family Controller' network adapter |
                          $($ComponentId = 'ms_implat'; $State = 'Disabled' # Microsoft Network Adapter Multiplexor Protocol |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_l1vhlwf'; $State = 'Enabled' # Nested Network Virtualization |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lldp'; $State = 'Enabled' # Microsoft LLDP Protocol Driver | IEEE 802.1AB Link Layer Discovery Protocol. Supports Microsoft Data Center Networking (DCN) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lltdio'; $State = 'Enabled' # Link-Layer Topology Discovery Mapper I/O Driver |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_msclient'; $State = 'Enabled' # Client for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_pacer'; $State = 'Enabled' # QoS Packet Scheduler |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_rspndr'; $State = 'Enabled' # Link-Layer Topology Discovery Responder |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_server'; $State = 'Enabled' # File and Printer Sharing for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip'; $State = 'Enabled' # Internet Protocol Version 4 (TCP/IPv4) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip6'; $State = 'Enabled' # Internet Protocol Version 6 (TCP/IPv6) | Do not disable IPv6 on the network adapter |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'vms_pp'; $State = 'Disabled' # Hyper-V Extensible Virtual Switch |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      '_Firewall Rule Set' = $(@(@{}))
                      '_Firewall Profile Set' = $(@(@{}))
                      'Remote Direct Memory Access' = $(
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRdma -Name $Name | Format-List
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRdma -Name $_ -IncludeHidden}
                        $Resource_Title = "RDMA for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Side Scaling' = $(
                        #region |  |
                        $Name  = $InterfaceName
                        # Get-NetAdapterRss -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRss -Name $_ -IncludeHidden}
                        $Resource_Title = "RSS for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Segment Coalescing' = $( # Also see the Rsc Advanced Properties on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRsc -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRsc -Name $_ -IncludeHidden | Format-Table -AutoSize}
                        $Resource_Title = "RSC for IPv4 and IPv6 on $Name $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Protocol             = 'All'
                          State                = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable NetBIOS on Network Adapter?' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        $Setting = 'Disable'
                        #$Setting = 'Enable'
                        $Resource_Title = "NetBIOS $Setting for $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          InterfaceAlias       = $InterfaceAlias
                          Setting              = $Setting
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable WINS Client on Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        #endregion
                        @{
                          Resource_Title       = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname"
                          InterfaceAlias       = $InterfaceAlias
                          Address              = 'Exclude to remove all WINS servers'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv4 Interface on the Network Adapter |
                      'All Settings on the IPv4 Interface bound to this Network Adapter' = $(
                        #region |  |
                        $AddressFamily = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AddressFamily]::IPv4
                        $InterfaceAlias = $InterfaceName # The 'InterfaceName' attribute of a Network Adapter is the 'InterfaceAlias' of the Net IP Interface
                        ${State of DHCP Client on IPv4 Interface}  = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Dhcp]::Enabled

                        $IPAddressFilePath = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\$NodeMgmtCname ${Network Adapter Index}.txt"
                        $IsIPAddressFilePresent = Test-Path -Path $IPAddressFilePath
                        if ($IsIPAddressFilePresent) {
                          ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                          ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                        }
                        
                        ${Default Gateway IPv4 Address File Path} = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\default-gateway 2.txt"
                        ${Is Default Gateway IPv4 Address File Present} = Test-Path -Path ${Default Gateway IPv4 Address File Path}
                        if (${Is Default Gateway IPv4 Address File Present}) {
                          ${Default Gateway IPv4 Address-Binary} = Get-Content -Path ${Default Gateway IPv4 Address File Path}
                          ${Default Gateway IPv4 Address-DDN} = ${Default Gateway IPv4 Address-Binary} | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                        }
                        #endregion
                        @{
                          'Consumed by DHCP Server' = $(
                            #region |  |
                            ${Name of DHCP Reservation} = "$NodeMgmtCname ${Network Adapter Index} ${Adapter Hardware Type} within ${VLAN Title}"
                            $Resource_Title = "DHCP Reservation Titled ${Name of DHCP Reservation}"  -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            if ($IsIPAddressFilePresent) {
                              ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                              ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                              $ScopeId = Get-NetworkSummary -IPAddress ${IPAddress + CIDR} | Select-Object -ExpandProperty 'NetworkAddress' | Select-Object -ExpandProperty 'IPAddressToString'
                              @{
                                'Reservation' = $(
                                  @{
                                    Resource_Title   = $Resource_Title
                                    IPAddress        = ${IPAddress No CIDR}
                                    ScopeID          = $ScopeID
                                    ClientMACAddress = ${MAC Address Hypenated}
                                    AddressFamily    = $AddressFamily
                                    Name             = ${Name of DHCP Reservation}
                                    Ensure           = 'Present'
                                  }
                                )
                                'Net IP Interface-level Options' = $(
                                  @{
                                    'Option 001' = $()
                                    'Option 003' = $()
                                    'Option 006' = $()
                                    'Option 015' = $()
                                  }
                                )
                              }
                            }
                          )
                          'DNS Resource Record Precursor for Net IP Interface' = $()
                          'State of DHCP Client on IPv4 Interface' = ${State of DHCP Client on IPv4 Interface}
                          'Default Gateway IPv4 Address-DDN' = ${Default Gateway IPv4 Address-DDN}
                          'IPv4 Interface on Network Adapter' = $(
                            #region |  |
                            $AdvertiseDefaultRoute           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AdvertiseDefaultRoute]::Disabled
                            $Advertising                     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Advertising]::Disabled
                            $AutomaticMetric                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AutomaticMetric]::Enabled
                            $DirectedMacWolPattern           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.DirectedMacWolPattern]::Disabled
                            $EcnMarking                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.EcnMarking]::AppDecide
                            $ForceArpNdWolPattern            = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ForceArpNdWolPattern]::Disabled
                            $Forwarding                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Forwarding]::Disabled
                            $IgnoreDefaultRoutes             = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.IgnoreDefaultRoutes]::Disabled
                            $InterfaceMetric                 = [System.Int32]25
                            $ManagedAddressConfiguration     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ManagedAddressConfiguration]::Enabled
                            $NeighborUnreachabilityDetection = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.NeighborUnreachabilityDetection]::Enabled
                            $NlMtu                           = [System.Int32]1500
                            $OtherStatefulConfiguration      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.OtherStatefulConfiguration]::Enabled
                            $RouterDiscovery                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.RouterDiscovery]::ControlledByDHCP
                            $WeakHostReceive                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostReceive]::Disabled
                            $WeakHostSend                    = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostSend]::Disabled
                            # Get-NetIPInterface -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Format-List -Property 'InterfaceAlias','AddressFamily','AdvertiseDefaultRoute','Advertising','AutomaticMetric','Dhcp','DirectedMacWolPattern','EcnMarking','ForceArpNdWolPattern','Forwarding','IgnoreDefaultRoutes','InterfaceMetric','ManagedAddressConfiguration','NeighborUnreachabilityDetection','NlMtu','OtherStatefulConfiguration','RouterDiscovery','WeakHostReceive','WeakHostSend'
                            $Resource_Title = "$AddressFamily Interface with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title                  = $Resource_Title
                              AddressFamily                   = $AddressFamily
                              InterfaceAlias                  = $InterfaceAlias
                              AdvertiseDefaultRoute           = $AdvertiseDefaultRoute
                              Advertising                     = $Advertising
                              AutomaticMetric                 = $AutomaticMetric
                              Dhcp                            = ${State of DHCP Client on IPv4 Interface}
                              DirectedMacWolPattern           = $DirectedMacWolPattern
                              EcnMarking                      = $EcnMarking
                              ForceArpNdWolPattern            = $ForceArpNdWolPattern
                              Forwarding                      = $Forwarding
                              IgnoreDefaultRoutes             = $IgnoreDefaultRoutes
                              InterfaceMetric                 = $InterfaceMetric
                              ManagedAddressConfiguration     = $ManagedAddressConfiguration
                              NeighborUnreachabilityDetection = $NeighborUnreachabilityDetection
                              NlMtu                           = $NlMtu
                              OtherStatefulConfiguration      = $OtherStatefulConfiguration
                              RouterDiscovery                 = $RouterDiscovery
                              WeakHostReceive                 = $WeakHostReceive
                              WeakHostSend                    = $WeakHostSend
                              PsDscRunAsCredential            = $PsDscRunAsCredential
                            }
                          )
                          'Static or Dynamic IP Address of IPv4 Interface' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "$AddressFamily Address with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              IPAddress            = ${IPAddress + CIDR}
                              KeepExistingAddress  = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                              # While the below key-value pairs are *NOT* properties on the 'IPAddress' DSC Resource,
                              # they're used in other areas of this Environment Data file. 
                              Dhcp                 = ${State of DHCP Client on IPv4 Interface}
                              IPAddressFilePath    = $IPAddressFilePath
                            }
                          )
                          'Option for Static IPv4 Address' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Select-Object -ExpandProperty 'SkipAsSource'
                            $Resource_Title = "IPAddress Option on $InterfaceAlias" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              IPAddress            = ${IPAddress No CIDR}
                              SkipAsSource         = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of Default Gateway on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-NetDefaultRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of Default Gateway to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will forward extra-subnet traffic" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = ${Default Gateway IPv4 Address-DDN}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of DNS Server on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-DnsClientServerStaticAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of DNS server to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will transmit DNS queries" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = @(${DNS Server IPv4 Address Collection})
                              Validate             = $true
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'Static IPv4 Route Set' = $(
                            #region |  |
                            # Get-NetRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            #endregion
                            @(
                              $($DestinationPrefix = '255.255.255.255/32'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $($DestinationPrefix = '224.0.0.0/4'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            )
                          )
                          '_Later Is Now Static IPv4 Route Set' = $(
                            #region |  |
                            #endregion
                            @(
                              $(
                                @{
                                  Resource_Title       = "Static Route on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname"
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = "10.$Octet2.13.255/32"
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = '0.0.0.0'
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $(
                                @{
                                  Resource_Title       = "Static Route on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname"
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = "10.$Octet2.12.2/32"
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = '0.0.0.0'
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $(
                                @{
                                  Resource_Title       = "Static Route on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname"
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = "10.$Octet2.12.0/23"
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = '0.0.0.0'
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $(
                                @{
                                  Resource_Title       = "Static Route on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname"
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = '0.0.0.0/0'
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = ${Default Gateway IPv4 Address}
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            )
                          )
                          'Large Send Offload version 2' = $(
                            #region |  |
                            $Name = $InterfaceName
                            ${LSOv2 for IPv4 State} = $false
                            # Get-NetAdapter | % 'Name' | % {Get-NetAdapterLso -Name $_} | Format-Table -AutoSize
                            $Resource_Title = "LSOv2 for Net IP Interface $Name in address family $AddressFamily on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              Name                 = $Name
                              Protocol             = $AddressFamily
                              State                = ${LSOv2 for IPv4 State}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv6 Interface on the Network Adapter |
                      'All Settings on the IPv6 Interface bound to this Network Adapter' = $()
                      #endregion
                    }
                  )
                  [System.Void]$(${VLAN Title} = 'iSCSI Storage'; ${Network Adapter Index} = '0'; ${Adapter Hardware Type} = [AdapterHardwareType]::Mc;
                    #region |  |
                    ${VLAN ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${VLAN Title}.txt" -ErrorAction 'SilentlyContinue'
                    if ($null -ne ${VLAN ID-Binary}) {
                      ${VLAN ID-Base10} = [System.Convert]::ToInt32(${VLAN ID-Binary},2)
                      ${VLAN ID-Base10 Padded} = ${VLAN ID-Base10}.ToString('0000')
                    }
                    $InterfaceName = "${VLAN Title} ${Network Adapter Index} ${Adapter Hardware Type} Network Adapter"
                    ${MAC Address Raw} = $(
                      $HT = @{
                        Path             = "$env:Statics\MAC Address Space"
                        Recurse          = $false
                        File             = $true
                        ErrorAction      = 'SilentlyContinue'
                        PipelineVariable = 'file'
                      }
                      Get-ChildItem @HT | Where-Object -FilterScript {
                        $file.Name -eq "$NodeMgmtCname ${VLAN Title} ${Network Adapter Index}.txt"
                      } | Get-Content
                    )
                    ${MAC Address Hypenated} = $(
                      if ($null -ne ${MAC Address Raw}) {
                        $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
                          [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
                          [System.Void]$foreach.MoveNext()
                        }
                        [System.String]::Join('-',$ByteArray).ToUpper()
                      }
                    )
                    ${MAC Address Colons} = ${MAC Address Hypenated} -replace '-',':'
                    $DriverDescription = 'Realtek PCIe GbE Family Controller'
                    $PhysicalMediaType = '802.3'
                    #endregion
                    @{
                      #region | Network Adapter |
                      #region |  |
                      'VLAN Title'            = ${VLAN Title}
                      'Network Adapter Index' = ${Network Adapter Index}.ToLower()
                      'Adapter Hardware Type' = ${Adapter Hardware Type}
                      'VLAN ID-Binary'        = ${VLAN ID-Binary}
                      'VLAN ID-Base10'        = ${VLAN ID-Base10}
                      DriverDescription       = $DriverDescription
                      PhysicalMediaType       = $PhysicalMediaType
                      'MAC Address Raw'       = ${MAC Address Raw}
                      #endregion
                      'Net Adapter Name' = $(
                        #region |  |
                        $NewName = $InterfaceName
                        $Status = 'Disconnected'
                        $Resource_Title = "$NewName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          NewName              = $NewName
                          MacAddress           = ${MAC Address Hypenated}
                          DriverDescription    = $DriverDescription
                          Status               = $Status
                          PhysicalMediaType    = $PhysicalMediaType
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Net Adapter State' = $(
                        #region |  |
                        $Name = $InterfaceName
                        $State = 'Enabled'
                        $Resource_Title = "Enable $Name Network Adapter on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          State                = $State
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Set of Advanced Properties for this Network Adapter' = $(
                        #region |  |
                        $NetworkAdapterName = $InterfaceName
                        #~# $NetworkAdapterName = 'Virtualized Workloads 0 Motherboard-connected Network Adapter'
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | % 'DisplayName' | Set-Clipboard
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Format-Table -AutoSize
                        #~# Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Sort-Object -Property 'DisplayName' | Format-Table -AutoSize
                        #endregion
                        @(
                          $($RegistryKeyword = '*SpeedDuplex'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Speed & Duplex. Switch link speed and duplex. '0' means auto-negotiation is selected, configures the Tx and Rx sides to agree on the best speed. 
                            # '6' means "1.0 Gbps Full Duplex". Just use auto-negotiation. 
                            # I once resolved an issue at the help desk where the root cause ended up being mice that partially chewed through an Ethernet cable. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'NetworkAddress'; $RegistryValue = ${MAC Address Raw};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Address changes the MAC address of network card.
                            # Do not input the broadcast MAC address or a multicast MAC address. "If so, the driver stops to load after the wrong MAC address changed"
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPv4 Checksum Offload. OS can offload IPv4 checksum calculation to hardware instead of calculating in software. 
                            # '3' means IPv4 Checksum Offload is enabled for both transmit (Tx) and receive (Rx) data streams. 
                            # If 'IPv4 Checksum Offload' is disabled then the OS uses its software routine to calculate the checksum, which is guaranteed to be slower. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv4)
                            # OS offloads IPv4 TCP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv4)
                            # OS offloads IPv4 UDP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv4'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload v2 (IPv4)
                            # OS offloads large TCP/IPv4 segmentation from software to hardware. 
                            # This could improve transfer speed and reduce CPU utilization. 
                            # See the JumboPacket/JumboFrames section for the rationale behind disabling LSOv2
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv6'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload v2 (IPv6). Same idea as LSOv2 for IPv4. 
                            # See the JumboPacket/JumboFrames section for the rationale behind disabling LSOv2
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*FlowControl'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Flow Control. If the network shows signs of congestion, Flow Control can pause/stop TX side sending to prevent lost packets.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PriorityVLANTag'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Priority & VLAN
                            # "Priority & VLAN Enabled" means both Priority and VLAN are enabled
                            # "Priority Enabled" means VLAN ID on network adapter is set to Zero and only Priority is supported
                            # "VLAN Enabled" means only changing VLAN IDs is supported and Priority is locked to 0
                            # "Priority & VLAN Disabled" means "Both Priority and VLAN are disabled", which probably means VLAN ID on network adapter is 0, as is the Priority value.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*InterruptModeration'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Interrupt Moderation. From RealTek's documentation: 
                            # "The interrupts are automatically trigger in a period. This reduces CPU utilization and improve throughput."
                            # Good enough for me. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*ReceiveBuffers'; $RegistryValue = '512';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Buffers. This is bullshit: 
                            # Driver for Windows Server 2022 limited ReceiveBuffers to 1024
                            # Driver for Windows Server 2025 limits ReceiveBuffers to 512!
                            # RealTek is rotten to the core. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TransmitBuffers'; $RegistryValue = '128';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Transmit Buffers. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*JumboPacket'; $RegistryValue = '9014';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Jumbo Frame. DisplayName is 'Jumbo Frame'. RegistryKeyword is '*JumboPacket'. 
                            # RealTek's FAQ: 
                            ## Q. What is Jumbo Frame What is the purpose of this feature
                            ## A. This feature is for performance. It increases the maximum length of one packet.
                            ##
                            ## It is out of ethernet specific and has ethernet switch/hub compatibility. If the ethernet switch could not support the jumbo frame, the packet will be discarded.
                            ## Users may directly link the 2 machines to avoid the maximum length limitation but this also limit the connectivity.
                            ## Driver will disable Large Send Offload (IPv4) after user enables this feautre, TCP/IP could has better performance if it use jumbo frame without large send.
                            ## If users enable both of them, the driver automatically chooses Jumbo Packet.
                            ## For switch compatibility and TCP/IP performance, it is better to use Large Send Offload (IPv4) rather than Jumbo frame
                            ##
                            ## Althrough, the Advanced page has Disable, 2KB MTU, 3KB MTU, ... 7KB MTU. Driver will not enable the option which exceeds the NIC hardware limitation.
                            ## If exceeds, driver automatically decreases the length to a proper value.
                            ## How to verify jumboframe works :
                            ## 1. Both sides enable the jumboframe to a identical value.
                            ## If two sides has different jumboframe length limitation, use smaller value.
                            ## For example, cardbus 8169 and PCI 8169 should use 3KB.
                            ## 2. Both side must disable firewall.
                            ## 3. To avoid switch/hub compatiblity issue , please connect the two NICs directly.
                            ## 4. Ping a large packet to the other machine. Ping xxx.xxx.xxx.xxx -l 65000
                            ## 5. If responses successfully, the jumboframe works.
                            # So elect either JumboFrames or LSOv2, but not both. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'S5WakeOnLan'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # First some vocab. PHY is not an acronym. It's short for "PHYsical layer transceiver", which is a hardware component frequently built into 
                            # Ethernet devices. Here's documentation on PHYs: 'https://www.ti.com/en-us/design-development/educational-resources/video/6116551204001' 
                            # Shutdown Wake-On-Lan. 
                            ## "Enabled" means system could wakeup from shutdown by magic packet. PHY component of Ethernet hardware kept ON. 
                            ## "Disabled" means PHY turn off to reduce power consumption but could NOT wakeup by magic packet
                            # "Shutdown Wake-On-Lan" is for power conservation. Affects shutdown mode (S5) power consumption. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'AutoDisableGigabit'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Auto Disable Gigabit
                            ## Disabled : Always enable gigabit
                            ## Re-Link, Battery : auto disabled gigabit when re-link and using battery
                            ## Re-Link, Battery or AC : auto disabled gigabit when re-link
                            ## When users change the setting to Re-Link and user unplugs and plugs network cable again, the driver will automatically disable gigabit capability.
                            ## Gigabit has much higher power consumption than 10/100 MBps. For notebook users, it is recommended to turn on this to reduce power consumption.
                            ## This option MUST change to Re-Link to enable Auto Disable Phy"
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'PowerSavingMode'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Power Saving Mode
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSS'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Side Scaling
                            ## 1. This feature is for better CPU utilization balance while internet browsing and file copying.
                            ## 2. This is especially good for complex homepage content with a lot of pictures. Because OS will create one TCP connection for each picture. Those TCP connections will dispatch to different CPUs. From driver layer to application layer, data transfer and picture decoding runs on different CPU.
                            ## 3. This feature could not incorease total throughput. It designed for better CPU utilization. The network performance benchmark tool may show that the total throughput decreased when RSS enabled.
                            ## 4. It is recommend end-user who care better CPU utilization to enable this feature.
                            ## 5. When RSS enabled, driver allocates two distinct receive buffer. The receiving buffer size is two times than RSS disabled.
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )




                          $($RegistryKeyword = 'RegVlanID'; $RegistryValue = ${VLAN ID-Base10};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # VLAN ID
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*EEE'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Energy-Efficient Ethernet. Disable this nonsense, whatever it is. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'EnableGreenEthernet'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Green Ethernet. Disable this nonsense, whatever it is. 
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv6)
                            # OS offloads IPv4 TCP checksum calculation to hardware. 
                            # Same options as IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )

                          $($RegistryKeyword = '*ModernStandbyWoLMagicPacket'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on magic packet when system is in the S0ix power state
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NumRssQueues'; $RegistryValue = '4';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum Number of RSS Queues
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMARPOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # ARP Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PMNSOffload'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # NS Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnMagicPacket'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on Magic Packet
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*WakeOnPattern'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Wake on pattern match-Not quite sure what this means
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'WolShutdownLinkSpeed'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # WOL & Shutdown Link Speed
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      'Binding States on this Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        <#
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $AllBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding -AllBindings | Sort-Object 'ComponentId'
                          $AllBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID     Enabled
                          -----------                                     -----------     -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat         False
                          Nested Network Virtualization                   ms_l1vhlwf         True
                          Microsoft LLDP Protocol Driver                  ms_lldp            True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio          True
                          Client for Microsoft Networks                   ms_msclient        True
                          Microsoft NDIS Capture                          ms_ndiscap         True
                          NDIS Usermode I/O Protocol                      ms_ndisuio         True
                          NetBIOS Interface                               ms_netbios         True
                          WINS Client(TCP/IP) Protocol                    ms_netbt           True
                          QoS Packet Scheduler                            ms_pacer           True
                          Point to Point Protocol Over Ethernet           ms_pppoe           True
                          Microsoft RDMA - NDK                            ms_rdma_ndk        True
                          Link-Layer Topology Discovery Responder         ms_rspndr          True
                          File and Printer Sharing for Microsoft Networks ms_server          True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip           True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6          True
                          WFP Native MAC Layer LightWeight Filter         ms_wfplwf_lower    True
                          WFP 802.3 MAC Layer LightWeight Filter          ms_wfplwf_upper    True
                          Hyper-V Extensible Virtual Switch               vms_pp            False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $VisibleBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding | Sort-Object 'ComponentId'
                          $VisibleBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID Enabled
                          -----------                                     ----------- -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat     False
                          Nested Network Virtualization                   ms_l1vhlwf     True
                          Microsoft LLDP Protocol Driver                  ms_lldp        True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio      True
                          Client for Microsoft Networks                   ms_msclient    True
                          QoS Packet Scheduler                            ms_pacer       True
                          Link-Layer Topology Discovery Responder         ms_rspndr      True
                          File and Printer Sharing for Microsoft Networks ms_server      True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip       True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6      True
                          Hyper-V Extensible Virtual Switch               vms_pp        False
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                        #>
                        #endregion
                        @( # Binding States of transports and filters on this 'Realtek PCIe GbE Family Controller' network adapter |
                          $($ComponentId = 'ms_implat'; $State = 'Disabled' # Microsoft Network Adapter Multiplexor Protocol |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_l1vhlwf'; $State = 'Enabled' # Nested Network Virtualization |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lldp'; $State = 'Enabled' # Microsoft LLDP Protocol Driver | IEEE 802.1AB Link Layer Discovery Protocol. Supports Microsoft Data Center Networking (DCN) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lltdio'; $State = 'Enabled' # Link-Layer Topology Discovery Mapper I/O Driver |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_msclient'; $State = 'Enabled' # Client for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_pacer'; $State = 'Enabled' # QoS Packet Scheduler |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_rspndr'; $State = 'Enabled' # Link-Layer Topology Discovery Responder |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_server'; $State = 'Enabled' # File and Printer Sharing for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip'; $State = 'Enabled' # Internet Protocol Version 4 (TCP/IPv4) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip6'; $State = 'Enabled' # Internet Protocol Version 6 (TCP/IPv6) | Do not disable IPv6 on the network adapter |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'vms_pp'; $State = 'Disabled' # Hyper-V Extensible Virtual Switch |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      '_Firewall Rule Set' = $(@(@{}))
                      '_Firewall Profile Set' = $(@(@{}))
                      'Remote Direct Memory Access' = $(
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRdma -Name $Name | Format-List
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRdma -Name $_ -IncludeHidden}
                        $Resource_Title = "RDMA for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Side Scaling' = $(
                        #region |  |
                        $Name  = $InterfaceName
                        # Get-NetAdapterRss -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRss -Name $_ -IncludeHidden}
                        $Resource_Title = "RSS for interface $Name on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Segment Coalescing' = $( # Also see the Rsc Advanced Properties on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRsc -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRsc -Name $_ -IncludeHidden | Format-Table -AutoSize}
                        $Resource_Title = "RSC for IPv4 and IPv6 on $Name $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Protocol             = 'All'
                          State                = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable NetBIOS on Network Adapter?' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        $Setting = 'Disable'
                        #$Setting = 'Enable'
                        $Resource_Title = "NetBIOS $Setting for $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          InterfaceAlias       = $InterfaceAlias
                          Setting              = $Setting
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable WINS Client on Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        #endregion
                        @{
                          Resource_Title       = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname"
                          InterfaceAlias       = $InterfaceAlias
                          Address              = 'Exclude to remove all WINS servers'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv4 Interface on the Network Adapter |
                      'All Settings on the IPv4 Interface bound to this Network Adapter' = $(
                        #region |  |
                        $AddressFamily = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AddressFamily]::IPv4
                        $InterfaceAlias = $InterfaceName # The 'InterfaceName' attribute of a Network Adapter is the 'InterfaceAlias' of the Net IP Interface
                        ${State of DHCP Client on IPv4 Interface}  = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Dhcp]::Enabled

                        $IPAddressFilePath = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\$NodeMgmtCname ${Network Adapter Index}.txt"
                        $IsIPAddressFilePresent = Test-Path -Path $IPAddressFilePath
                        if ($IsIPAddressFilePresent) {
                          ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                          ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                        }
                        
                        ${Default Gateway IPv4 Address File Path} = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\default-gateway 2.txt"
                        ${Is Default Gateway IPv4 Address File Present} = Test-Path -Path ${Default Gateway IPv4 Address File Path}
                        if (${Is Default Gateway IPv4 Address File Present}) {
                          ${Default Gateway IPv4 Address-Binary} = Get-Content -Path ${Default Gateway IPv4 Address File Path}
                          ${Default Gateway IPv4 Address-DDN} = ${Default Gateway IPv4 Address-Binary} | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                        }
                        #endregion
                        @{
                          'Consumed by DHCP Server' = $(
                            #region |  |
                            ${Name of DHCP Reservation} = "$NodeMgmtCname ${Network Adapter Index} ${Adapter Hardware Type} within ${VLAN Title}"
                            $Resource_Title = "DHCP Reservation Titled ${Name of DHCP Reservation}"  -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            if ($IsIPAddressFilePresent) {
                              ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                              ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                              $ScopeId = Get-NetworkSummary -IPAddress ${IPAddress + CIDR} | Select-Object -ExpandProperty 'NetworkAddress' | Select-Object -ExpandProperty 'IPAddressToString'
                              @{
                                'Reservation' = $(
                                  @{
                                    Resource_Title   = $Resource_Title
                                    IPAddress        = ${IPAddress No CIDR}
                                    ScopeID          = $ScopeID
                                    ClientMACAddress = ${MAC Address Hypenated}
                                    AddressFamily    = $AddressFamily
                                    Name             = ${Name of DHCP Reservation}
                                    Ensure           = 'Present'
                                  }
                                )
                                'Net IP Interface-level Options' = $(
                                  @{
                                    'Option 001' = $()
                                    'Option 003' = $()
                                    'Option 006' = $()
                                    'Option 015' = $()
                                  }
                                )
                              }
                            }
                          )
                          'DNS Resource Record Precursor for Net IP Interface' = $()
                          'State of DHCP Client on IPv4 Interface' = ${State of DHCP Client on IPv4 Interface}
                          'Default Gateway IPv4 Address-DDN' = ${Default Gateway IPv4 Address-DDN}
                          'IPv4 Interface on Network Adapter' = $(
                            #region |  |
                            $AdvertiseDefaultRoute           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AdvertiseDefaultRoute]::Disabled
                            $Advertising                     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Advertising]::Disabled
                            $AutomaticMetric                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AutomaticMetric]::Enabled
                            $DirectedMacWolPattern           = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.DirectedMacWolPattern]::Disabled
                            $EcnMarking                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.EcnMarking]::AppDecide
                            $ForceArpNdWolPattern            = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ForceArpNdWolPattern]::Disabled
                            $Forwarding                      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Forwarding]::Disabled
                            $IgnoreDefaultRoutes             = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.IgnoreDefaultRoutes]::Disabled
                            $InterfaceMetric                 = [System.Int32]25
                            $ManagedAddressConfiguration     = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.ManagedAddressConfiguration]::Enabled
                            $NeighborUnreachabilityDetection = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.NeighborUnreachabilityDetection]::Enabled
                            $NlMtu                           = [System.Int32]1500
                            $OtherStatefulConfiguration      = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.OtherStatefulConfiguration]::Enabled
                            $RouterDiscovery                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.RouterDiscovery]::ControlledByDHCP
                            $WeakHostReceive                 = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostReceive]::Disabled
                            $WeakHostSend                    = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.WeakHostSend]::Disabled
                            # Get-NetIPInterface -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Format-List -Property 'InterfaceAlias','AddressFamily','AdvertiseDefaultRoute','Advertising','AutomaticMetric','Dhcp','DirectedMacWolPattern','EcnMarking','ForceArpNdWolPattern','Forwarding','IgnoreDefaultRoutes','InterfaceMetric','ManagedAddressConfiguration','NeighborUnreachabilityDetection','NlMtu','OtherStatefulConfiguration','RouterDiscovery','WeakHostReceive','WeakHostSend'
                            $Resource_Title = "$AddressFamily Interface with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title                  = $Resource_Title
                              AddressFamily                   = $AddressFamily
                              InterfaceAlias                  = $InterfaceAlias
                              AdvertiseDefaultRoute           = $AdvertiseDefaultRoute
                              Advertising                     = $Advertising
                              AutomaticMetric                 = $AutomaticMetric
                              Dhcp                            = ${State of DHCP Client on IPv4 Interface}
                              DirectedMacWolPattern           = $DirectedMacWolPattern
                              EcnMarking                      = $EcnMarking
                              ForceArpNdWolPattern            = $ForceArpNdWolPattern
                              Forwarding                      = $Forwarding
                              IgnoreDefaultRoutes             = $IgnoreDefaultRoutes
                              InterfaceMetric                 = $InterfaceMetric
                              ManagedAddressConfiguration     = $ManagedAddressConfiguration
                              NeighborUnreachabilityDetection = $NeighborUnreachabilityDetection
                              NlMtu                           = $NlMtu
                              OtherStatefulConfiguration      = $OtherStatefulConfiguration
                              RouterDiscovery                 = $RouterDiscovery
                              WeakHostReceive                 = $WeakHostReceive
                              WeakHostSend                    = $WeakHostSend
                              PsDscRunAsCredential            = $PsDscRunAsCredential
                            }
                          )
                          'Static or Dynamic IP Address of IPv4 Interface' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "$AddressFamily Address with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              IPAddress            = ${IPAddress + CIDR}
                              KeepExistingAddress  = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                              # While the below key-value pairs are *NOT* properties on the 'IPAddress' DSC Resource,
                              # they're used in other areas of this Environment Data file. 
                              Dhcp                 = ${State of DHCP Client on IPv4 Interface}
                              IPAddressFilePath    = $IPAddressFilePath
                            }
                          )
                          'Option for Static IPv4 Address' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias | Select-Object -ExpandProperty 'SkipAsSource'
                            $Resource_Title = "IPAddress Option on $InterfaceAlias" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              IPAddress            = ${IPAddress No CIDR}
                              SkipAsSource         = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of Default Gateway on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-NetDefaultRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of Default Gateway to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will forward extra-subnet traffic" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = ${Default Gateway IPv4 Address-DDN}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'IP Address of DNS Server on Static IPv4 Interface' = $(
                            #region |  |
                            # ${.psm1 path} = "$env:PMs\NetworkingDsc\9.1.1\DSCResources\DSC_DefaultGatewayAddress\DSC_DefaultGatewayAddress.psm1"
                            # $PSModuleInfo = Import-Module -Name ${.psm1 path} -PassThru -Force
                            # Get-DnsClientServerStaticAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "IP Address of DNS server to which IPv4 Interface with alias $InterfaceAlias on $NodeMgmtCname will transmit DNS queries" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              Address              = @(${DNS Server IPv4 Address Collection})
                              Validate             = $true
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          'Static IPv4 Route Set' = $(
                            #region |  |
                            # Get-NetRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            #endregion
                            @(
                              $($DestinationPrefix = '255.255.255.255/32'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $($DestinationPrefix = '224.0.0.0/4'; $NextHop = '0.0.0.0';
                                #region |  |
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            )
                          )
                          '___hol upStatic IPv4 Route Set' = $(
                            #region |  |
                            # Get-NetRoute -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            #endregion
                            @(
                              $(
                                #region |  |
                                $DestinationPrefix = '255.255.255.255/32'
                                $NextHop = '0.0.0.0'
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                              $(
                                #region |  |
                                $DestinationPrefix = '224.0.0.0/4'
                                $NextHop = '0.0.0.0'
                                $Resource_Title = "Static Route to $DestinationPrefix starting at $NextHop on Net IP Interface \$InterfaceAlias\ on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                                #endregion
                                @{
                                  Resource_Title       = $Resource_Title
                                  AddressFamily        = $AddressFamily
                                  DestinationPrefix    = $DestinationPrefix
                                  InterfaceAlias       = $InterfaceAlias
                                  NextHop              = $NextHop
                                  PreferredLifetime    = ([System.TimeSpan]::MaxValue)
                                  Publish              = 'No'
                                  RouteMetric          = '256'
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            )
                          )
                          'Large Send Offload version 2' = $(
                            #region |  |
                            $Name = $InterfaceName
                            ${LSOv2 for IPv4 State} = $false
                            # Get-NetAdapter | % 'Name' | % {Get-NetAdapterLso -Name $_} | Format-Table -AutoSize
                            $Resource_Title = "LSOv2 for Net IP Interface $Name in address family $AddressFamily on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              Name                 = $Name
                              Protocol             = $AddressFamily
                              State                = ${LSOv2 for IPv4 State}
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv6 Interface on the Network Adapter |
                      'All Settings on the IPv6 Interface bound to this Network Adapter' = $()
                      #endregion
                    }
                  )
                )
              )
              #endregion
            }
          )
          #endregion
          #region | !"Windows Features, Roles, and Role Services-! Blank DependsOn with System account.ps1" |
          Purpose_0f_Instance = 'Primordial_DSC_Push_Server'
          Configuration_Names = @('Primordial_DSC_Push_Server')
          'Windows Features, Roles, and Role Services' = [System.Object[]]$(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #region | character sequence replacements |
            ${Hyper-V HT} = ${Clone Me Hyper-V HT}.Clone()
            ${Hyper-V HT}['Resource_Title'] = ${Hyper-V HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            #${Hyper-V HT}['IncludeAllSubfeature'] = $true
            ${Hyper-V HT}.Add('Credential',$Credential)
            ${Hyper-V HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)

            ${RSAT-Hyper-V-Tools HT} = ${Clone Me RSAT-Hyper-V-Tools HT}.Clone()
            ${RSAT-Hyper-V-Tools HT}['Resource_Title'] = ${RSAT-Hyper-V-Tools HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            ${RSAT-Hyper-V-Tools HT}.Add('Credential',$Credential)
            ${RSAT-Hyper-V-Tools HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)

            ${Hyper-V-Tools HT} = ${Clone Me Hyper-V-Tools HT}.Clone()
            ${Hyper-V-Tools HT}['Resource_Title'] = ${Hyper-V-Tools HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            ${Hyper-V-Tools HT}.Add('Credential',$Credential)
            ${Hyper-V-Tools HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)

            ${Hyper-V-PowerShell HT} = ${Clone Me Hyper-V-PowerShell HT}.Clone()
            ${Hyper-V-PowerShell HT}['Resource_Title'] = ${Hyper-V-PowerShell HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            ${Hyper-V-PowerShell HT}.Add('Credential',$Credential)
            ${Hyper-V-PowerShell HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)

            ${RSAT-ADCS HT} = ${Clone Me RSAT-ADCS HT}.Clone()
            ${RSAT-ADCS HT}['Resource_Title'] = ${RSAT-ADCS HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            ${RSAT-ADCS HT}.Add('Credential',$Credential)
            ${RSAT-ADCS HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)

            # "RSAT-ADCS-Mgmt" is required by 'PSPKI' Windows PowerShell non-DSC module
            ${RSAT-ADCS-Mgmt HT} = ${Clone Me RSAT-ADCS-Mgmt HT}.Clone()
            ${RSAT-ADCS-Mgmt HT}['Resource_Title'] = ${RSAT-ADCS-Mgmt HT}['Resource_Title'] -replace '%_NodeMgmtCname_%',$NodeMgmtCname
            ${RSAT-ADCS-Mgmt HT}.Add('Credential',$Credential)
            ${RSAT-ADCS-Mgmt HT}.Add('PsDscRunAsCredential',$PsDscRunAsCredential)
            #endregion
            if ( # Desktop Experience |
              -not (${Windows Server Image Index} % 2)
            ) {
              @(
                ${Hyper-V HT}
                ${RSAT-Hyper-V-Tools HT}
                ${Hyper-V-Tools HT}
                ${Hyper-V-PowerShell HT}
                ${RSAT-ADCS HT}
                ${RSAT-ADCS-Mgmt HT}
              )
            } else { # Server Core |
              @(
                ${Hyper-V HT}
                ${RSAT-Hyper-V-Tools HT}
                ${Hyper-V-PowerShell HT}
              )
            }
          )
          #endregion
          #region | "Virtual Switch Clade 00 with System account.ps1" |
          'Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials  |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Allow ManagementOS Network Adapter Details} = (
                $ConfigurationData.AllNodes | Where-Object -FilterScript {
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }
              ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
              }

              ${Virtual Switch Name} = 'MonoVLAN vSwitch'
              ${Virtual Switch Type} = 'Internal'
              ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $true

              $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
              ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
              ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
              ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
              if (${Is vSwitch UUID Already Defined}) {
                ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
                if (${Is vSwitch UUID Already Defined}) {
                  ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
                }
                #region |  |
                $Name = ${Virtual Switch Name}
                $Type = ${Virtual Switch Type}
                $NetAdapterName = ${Allow ManagementOS Network Adapter Details}.'Net Adapter Name'.NewName
                $AllowManagementOS = ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?}
                $Id = ${Virtual Switch Universally Unique ID}
                #endregion
                @{
                  Resource_Title              =     $Resource_Title
                  Name                        =     ${Virtual Switch Name}
                  Type                        =     ${Virtual Switch Type}
                  NetAdapterName              =     $NetAdapterName
                  AllowManagementOS           =     $AllowManagementOS
                  BandwidthReservationMode    =     'Absolute'
                  EnableEmbeddedTeaming       =     $false
                  Id                          =     ${Virtual Switch Universally Unique ID}
                  LoadBalancingAlgorithm      =     'Dynamic'
                  Ensure                      =     'Present'
                  PsDscRunAsCredential        =     $PsDscRunAsCredential
                }
              }
            }
          )
          '_Virtual Switch Clade 01---Abstraction-based NetAdapter from Motherboard-connected Intel NIC' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials  |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Allow ManagementOS Network Adapter Details} = (
                $ConfigurationData.AllNodes | Where-Object -FilterScript {
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }
              ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
              }

              ${Virtual Switch Name} = 'SET-enabled External vSwitch'
              ${Virtual Switch Type} = 'External'
              ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $true

              $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
              ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
              ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
              #${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
              if (
                #${Is vSwitch UUID Already Defined}
                $true
              ) {
                ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
                if (${Is vSwitch UUID Already Defined}) {
                  ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
                }
                #region |  |
                $Name = ${Virtual Switch Name}
                $Type = ${Virtual Switch Type}
                $NetAdapterName = ${Allow ManagementOS Network Adapter Details}.'Net Adapter Name'.NewName
                $AllowManagementOS = ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?}
                $Id = ${Virtual Switch Universally Unique ID}
                # [System.Guid]::NewGuid() | Select-Object -ExpandProperty 'Guid'
                #endregion
                @{
                  Resource_Title              =     $Resource_Title
                  Name                        =     ${Virtual Switch Name}
                  Type                        =     ${Virtual Switch Type}
                  NetAdapterName              =     $NetAdapterName
                  AllowManagementOS           =     $AllowManagementOS
                  BandwidthReservationMode    =     'Absolute'
                  EnableEmbeddedTeaming       =     $true
                  Id                          =     $Id
                  LoadBalancingAlgorithm      =     'Dynamic'
                  Ensure                      =     'Present'
                  PsDscRunAsCredential        =     $PsDscRunAsCredential
                }
              }
            }
          )
          '_Virtual Switch Clade 00---VMs connect out of RealTek NIC 1' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Allow ManagementOS Network Adapter Details} = (
                $ConfigurationData.AllNodes | Where-Object -FilterScript {
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }
              ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                $_.'Net Adapter Name'.NewName -match '^Virtualized Workloads 0'
              }

              ${Virtual Switch Name} = 'SET-enabled vSwitch External'
              ${Virtual Switch Type} = 'Internal'
              ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $true

              $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
              ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
              ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
              #${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
              if (
                #${Is vSwitch UUID Already Defined}
                $true
              ) {
                ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
                if (${Is vSwitch UUID Already Defined}) {
                  ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
                }
                #region |  |
                $Name = ${Virtual Switch Name}
                $Type = ${Virtual Switch Type}
                $NetAdapterName = ${Allow ManagementOS Network Adapter Details}.'Net Adapter Name'.NewName
                $AllowManagementOS = ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?}
                $Id = ${Virtual Switch Universally Unique ID}
                #endregion
                @{
                  Resource_Title              =     $Resource_Title
                  Name                        =     ${Virtual Switch Name}
                  Type                        =     ${Virtual Switch Type}
                  NetAdapterName              =     $NetAdapterName
                  AllowManagementOS           =     $AllowManagementOS
                  BandwidthReservationMode    =     'Absolute'
                  EnableEmbeddedTeaming       =     $true
                  Id                          =     $Id
                  LoadBalancingAlgorithm      =     'Dynamic'
                  Ensure                      =     'Absent'
                  PsDscRunAsCredential        =     $PsDscRunAsCredential
                }
              }
            }
          )
          '_Virtual Switch Clade 00---VMs connect out of RealTek NIC 2' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Allow ManagementOS Network Adapter Details} = (
                $ConfigurationData.AllNodes | Where-Object -FilterScript {
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }
              ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                $_.'Net Adapter Name'.NewName -match '^iSCSI Storage 0'
              }

              ${Virtual Switch Name} = 'iSCSI + FibreChannel External vSwitch'
              ${Virtual Switch Type} = 'External'
              ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $false

              $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
              ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
              ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
              #${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
              if (
                #${Is vSwitch UUID Already Defined}
                $true
              ) {
                ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
                if (${Is vSwitch UUID Already Defined}) {
                  ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
                }
                #region |  |
                $Name = ${Virtual Switch Name}
                $Type = ${Virtual Switch Type}
                $NetAdapterName = ${Allow ManagementOS Network Adapter Details}.'Net Adapter Name'.NewName
                $AllowManagementOS = ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?}
                $Id = ${Virtual Switch Universally Unique ID}
                #endregion
                @{
                  Resource_Title              =     $Resource_Title
                  Name                        =     ${Virtual Switch Name}
                  Type                        =     ${Virtual Switch Type}
                  NetAdapterName              =     $NetAdapterName
                  AllowManagementOS           =     $AllowManagementOS
                  BandwidthReservationMode    =     'Absolute'
                  EnableEmbeddedTeaming       =     $true
                  Id                          =     $Id
                  LoadBalancingAlgorithm      =     'Dynamic'
                  Ensure                      =     'Absent'
                  PsDscRunAsCredential        =     $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion
          #region | "VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch with System account.ps1" |
          'VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch' = $(
            if (
              $null -ne $ConfigurationData.AllNodes.Where({
                $_.Dominion -eq 'Hyper-V'
              }).'Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC'
            ) {
              #region |  |
              ${Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC} = $ConfigurationData.AllNodes.Where({
                $_.Dominion -eq 'Hyper-V'
              }).'Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC'

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Allow ManagementOS Network Adapter Details} = (
                $ConfigurationData.AllNodes | Where-Object -FilterScript {
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }
              ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
              }
              <#
                # VLAN ID of physical Network Adapter whose IP Interface is being disassociated
                # and re-bound (re-binded?) to the newly-created virtual Network Adapter: 
                ${Virtual Switch Name} = 'MonoVLAN vSwitch'

                ${Allow ManagementOS Network Adapter Details} = (
                  $ConfigurationData.AllNodes | Where-Object -FilterScript {
                    $_.NodeMgmtCname -eq $NodeMgmtCname
                  }
                ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                  $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                  $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
                }

              #>
              ${Virtual Switch Name} = 'MonoVLAN vSwitch'
              ${Virtual Switch Type} = 'Internal'
              ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $true

              $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
              ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
              ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
              ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
              if (${Is vSwitch UUID Already Defined}) {
                ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
              }
              #endregion
              @{
                Resource_Title            =      $Resource_Title
                Id                        =      ${Virtual Switch Universally Unique ID}
                Name                      =      ${Virtual Switch Name}
                VMName                    =      'ManagementOS'
                AdapterMode               =      'Access'
                VlanId                    =      ${Allow ManagementOS Network Adapter Details}.'VLAN ID-Base10'
                #AllowedVlanIdList        =      "10,12,14,16,18,20"
                #NativeVlanId             =      "1"
                #PrimaryVlanId            =      "10"
                #SecondaryVlanId          =      ""
                #SecondaryVlanIdList      =      ""
                PsDscRunAsCredential      =      $PsDscRunAsCredential
              }
            }
          )

          '_backup? VLAN Settings on Abstraction-based Network Adapter Connecting Parent Partition to Internal vSwitch' = $(
            if ($null -ne $ConfigurationData) {
              ${Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC} = $ConfigurationData.AllNodes.Where({
                $_.Dominion -eq 'Hyper-V'
              }).'Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC'

              if (
                $null -ne ${Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC}
              ) {
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                # ${Virtual Switch Clade 00---Abstraction-based NetAdapter from Motherboard-connected Intel NIC}

                ${Allow ManagementOS Network Adapter Details} = (
                  $ConfigurationData.AllNodes | Where-Object -FilterScript {
                    $_.NodeMgmtCname -eq $NodeMgmtCname
                  }
                ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                  $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                  $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
                }
                # VLAN ID of physical Network Adapter whose IP Interface is being disassociated
                # and re-bound (re-binded?) to the newly-created virtual Network Adapter: 
                ${Virtual Switch Name} = 'SET-enabled External vSwitch'

                ${Allow ManagementOS Network Adapter Details} = (
                  $ConfigurationData.AllNodes | Where-Object -FilterScript {
                    $_.NodeMgmtCname -eq $NodeMgmtCname
                  }
                ).'Network Refined v2'.'Adapters Config' | Where-Object -FilterScript {
                  $_.'Adapter Hardware Type'    -eq    [AdapterHardwareType]::Mc   -and `
                  $_.'Net Adapter Name'.NewName -match '^Administrative Control 0'
                }

                ${Virtual Switch Name} = 'SET-enabled External vSwitch'
                ${Virtual Switch Type} = 'External'
                ${Create Abstraction-based Network Adapter for OS Instance in HvH Partition to communicate with the Virtual Switch?} = $true

                $Resource_Title = "${Virtual Switch Type} vSwitch ${Virtual Switch Name} on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                ${vSwitch UUID .txt File BaseName} = $Resource_Title -replace '\\','_'
                ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
                ${Is vSwitch UUID Already Defined} = Test-Path -Path ${vSwitch UUID .txt File FullName}
                if (${Is vSwitch UUID Already Defined}) {
                  ${Virtual Switch Universally Unique ID} = Get-Content -Path ${vSwitch UUID .txt File FullName}
                }
                #endregion
                @{
                  Resource_Title            =      $Resource_Title
                  Id                        =      ${Virtual Switch Universally Unique ID}
                  Name                      =      ${Virtual Switch Name}
                  VMName                    =      'ManagementOS'
                  AdapterMode               =      'Access'
                  VlanId                    =      ${Allow ManagementOS Network Adapter Details}.'VLAN ID-Base10'
                  #AllowedVlanIdList        =      "10,12,14,16,18,20"
                  #NativeVlanId             =      "1"
                  #PrimaryVlanId            =      "10"
                  #SecondaryVlanId          =      ""
                  #SecondaryVlanIdList      =      ""
                  PsDscRunAsCredential      =      $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion
          #region | "Hypervisor Config without Live Migration on UnClustered Hyper-V Host with System account.ps1" |
          'Hyper-V Host Phase I' = $(
            ${Is Mac Address Space Defined} = Test-Path -Path "$env:Statics\MAC Address Space\$NodeMgmtCname.txt"
            if (${Is Mac Address Space Defined}) {
              #region |  |
              ${MAC Address Space Bits in Base2} = Get-Content -Path "$env:Statics\MAC Address Space\$NodeMgmtCname.txt"
              ${Qty of MAC Address Space Bits in Base2} = ${MAC Address Space Bits in Base2}.Length
              ${Qty of MAC Address Bits for Adapter} = 24 - ${Qty of MAC Address Space Bits in Base2}

              ${MAC Address Bits for Adapter in Base2 (Max)} = (1..${Qty of MAC Address Bits for Adapter} | ForEach-Object -Process {'1'}) -join ''
              ${MAC Address Bits 25-48 in Base2-Upper Bound} = ${MAC Address Space Bits in Base2} + ${MAC Address Bits for Adapter in Base2 (Max)}
              ${MAC Address Bits 25-48 in Base10-Upper Bound} = [System.Convert]::ToInt32(${MAC Address Bits 25-48 in Base2-Upper Bound},2)
              ${MAC Address Bits 25-48 in Base16-Upper Bound} = '{0,0:x4}' -f ${MAC Address Bits 25-48 in Base10-Upper Bound}
              $MacAddressMaximum = '00155d' + ${MAC Address Bits 25-48 in Base16-Upper Bound}

              ${MAC Address Bits for Adapter in Base2 (Min)} = (1..${Qty of MAC Address Bits for Adapter} | ForEach-Object -Process {'0'}) -join ''
              ${MAC Address Bits 25-48 in Base2-Lower Bound} = ${MAC Address Space Bits in Base2} + ${MAC Address Bits for Adapter in Base2 (Min)}
              ${MAC Address Bits 25-48 in Base10-Lower Bound} = [System.Convert]::ToInt32(${MAC Address Bits 25-48 in Base2-Lower Bound},2)
              ${MAC Address Bits 25-48 in Base16-Lower Bound} = '{0,0:x4}' -f ${MAC Address Bits 25-48 in Base10-Lower Bound}
              $MacAddressMinimum = '00155d' + ${MAC Address Bits 25-48 in Base16-Lower Bound}

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion
              #endregion
              @{
                Resource_Title            = "Hyper-V Host on $NodeMgmtCname prior to domain-join"
                IsSingleInstance          = 'Yes'
                EnableEnhancedSessionMode = $true
                #MacAddressMaximum         = $MacAddressMaximum
                #MacAddressMinimum         = $MacAddressMinimum
                VirtualMachinePath        = ${env:VM Folder Path}
                VirtualHardDiskPath       = ${env:VHD Folder Path}
                NumaSpanningEnabled       = $true
                PsDscRunAsCredential      = $PsDscRunAsCredential
              }
            }
          )
          #endregion
          #region | "Hyper-V VM + Components (Version 1) with System account.ps1" |
          'All VM-related Environment Data for All VMs' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              ${Collection of Environment Data for All VMs} = $ConfigurationData.AllNodes | Where-Object -FilterScript {$_.Empire -eq 'VM'}
              #endregion
              foreach (${All Environment Data for this Individual VM} in ${Collection of Environment Data for All VMs}) {
                @{
                  'Cname of Mgmt Net IP Int on CfgTgt'          = ${All Environment Data for this Individual VM}.NodeMgmtCname
                  'System Disk'                                 = ${All Environment Data for this Individual VM}.'System Disk'
                  'Non-System Virtual Disks'                    = ${All Environment Data for this Individual VM}.'OS-level non-system disks'
                  'Hyper-V Virtual Machine'                     = ${All Environment Data for this Individual VM}.'Hyper-V Virtual Machine'
                  'vCPU in Virtual Machine'                     = ${All Environment Data for this Individual VM}.'vCPU in Virtual Machine'
                  'Hyper-V Virtual Network Adapter Definitions' = ${All Environment Data for this Individual VM}.'Hyper-V Virtual Network Adapter Definitions'
                }
              }
            }
          )
          #endregion
          #region | "Hyper-V VM + Components (Version 1) with System account.ps1" |
          'Most VM-related Environment Data for All VMs' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              ${Collection of Environment Data for All VMs} = $ConfigurationData.AllNodes | Where-Object -FilterScript {$_.Empire -eq 'VM'}
              #endregion
              foreach (${All Environment Data for this Individual VM} in ${Collection of Environment Data for All VMs}) {
                @{
                  'Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM' = ${All Environment Data for this Individual VM}.NodeMgmtCname
                  'System Disk'                                 = ${All Environment Data for this Individual VM}.'System Disk'
                  'Non-System Virtual Disks'                    = ${All Environment Data for this Individual VM}.'OS-level non-system disks'
                  'Hyper-V Virtual Machine'                     = ${All Environment Data for this Individual VM}.'Hyper-V Virtual Machine'
                  'vCPU in Virtual Machine'                     = ${All Environment Data for this Individual VM}.'vCPU in Virtual Machine'
                }
              }
            }
          )
          #endregion
          #region | DSC AUTHORING STATION ONLY |
          #region | "Accumulated System VHDX Cascades with System account.ps1" |
          'VhdxFileFromIsoImage Set' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              $IsoFilePath = "$env:DSC_CFG_ROOT\Hyper-V Prep\Images\Patched\Windows Server 2025.iso"
              $IsIsoFilePresent = Test-Path -Path $IsoFilePath

              $AllExcludedDscResourceModuleZips = $ExcludedDscResourceModuleZIPs + $AuthoredDscResourceModuleZIPs | Sort-Object | Get-Unique
              $FullNames0 = Get-ChildItem -Path "$env:DSC_CFG_ROOT\DSC Resource Modules\*.zip" -Exclude $AllExcludedDscResourceModuleZips -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'FullName'
              $FullNames1 = Get-Item -Path "$env:DSC_CFG_ROOT\Modules\5.1\PSPKI.zip" -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'FullName'
              #$DscResModZipFilePaths = $FullNames0 + $FullNames1
              $DscResModZipFilePaths = $FullNames0

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion
              #endregion
              if (
                ($null -ne $DscResModZipFilePaths) -and ($IsIsoFilePresent)
              ) {
                ${Windows Server Image Index Set} = $ConfigurationData.AllNodes.Where({
                  $_.Life        -eq $true            -and `
                  $_.SuperEmpire -eq 'Microsoft'      -and `
                  $_.Empire      -eq 'VM'             -and `
                  $_.SubEmpire   -eq 'Windows Server'
                }).'Windows Server Image Index' | Sort-Object | Get-Unique
                foreach (${Windows Server Image Index} in ${Windows Server Image Index Set}) {
                  #region |  |
                  $Resource_Title = "Deploy .vhdx file of Server 2025 edition with image index ${Windows Server Image Index} into \VHDX 0-General\ directory"
                  $VhdxFilePath = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 0-General\${Windows Server Image Index}\Windows Server 2025.vhdx"
                  #endregion
                  @{
                    Resource_Title          =   $Resource_Title
                    VhdxFilePath            =   $VhdxFilePath
                    IndexOfImage            =   ${Windows Server Image Index}
                    IsoFilePath             =   $IsoFilePath
                    DscResModZipFilePaths   =   $DscResModZipFilePaths
                    Ensure                  =   'Present'
                    PsDscRunAsCredential    =   $PsDscRunAsCredential
                  }
                }
              }
            }
          )
          'System VHDX Cascades' = $(
            if ($null -ne $ConfigurationData) {
              ${System VHDX Cascades} = $ConfigurationData.AllNodes.Where({$_.Empire -eq 'VM'}).'System VHDX Cascade'
              if ($null -ne ${System VHDX Cascades}) {
                $ConfigurationData.AllNodes.Where({
                  $_.Empire -eq 'VM'
                }).'System VHDX Cascade'
              }
            }
          )
          #endregion
          #region | VHDX Excluded from Storage Spaces Virtual Disk participation-DSC Configuration Root with System account.ps1 |
          'No SSVDs-DSC Config Root Set' = $(
            if ($null -ne $ConfigurationData) {
              #${No SSVDs-DSC Config Root Set} = $ConfigurationData.AllNodes.Where({$_.Empire -eq 'VM'}).'OS-level non-system disks'.Where({$_.'Storage Resiliency Reference' -eq [StorageResiliencyReference]::DSC})

            }
          )
          #endregion

          #region | "One-time Write of VLAN Title and New Random VLAN ID with System account.ps1" "Sample Without Replacement Random IPv4 Addresses to Ensure Uniqueness Revision 2 with System account.ps1" |
          'DHCPv4 Exclusion-Inclusion Address Space Collection' = $(
            if ($null -ne $ConfigurationData) {
              ${All Vlan Titles-Unsorted with Duplicates} = $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'Network Refined v2'.'Adapters Config'.'VLAN Title'

              ${All Vlan Titles} = ${All Vlan Titles-Unsorted with Duplicates} | Sort-Object | Get-Unique

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              foreach (${Single Vlan Title} in ${All Vlan Titles}) {
                $IsVlanIdDefined = Test-Path -Path "$env:Statics\MaxIP\VLANs\${Single Vlan Title}.txt"
                if ($IsVlanIdDefined) {
                  ${Vlan ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${Single Vlan Title}.txt"
                  ${Vlan ID-Base10} = [System.Convert]::ToInt32(${Vlan ID-Binary},2)

                  $Resource_Title = "${Single Vlan Title} ${Vlan ID-Base10}" -replace '[^a-z0-9- _\.]','\'
                  $FilePath = "$env:Statics\MaxIP\IPv4\${Single Vlan Title} $(${Vlan ID-Base10}.ToString('0000'))\DHCPv4 Exclusion-Inclusion HT.clixml"
                  @{
                    Resource_Title       = $Resource_Title
                    FilePath             = $FilePath
                    VLAN_ID_Binary       = ${Vlan ID-Binary}
                    Ensure               = 'Present'
                    PsDscRunAsCredential = $PsDscRunAsCredential
                  }
                }
              }
            }
          )
          'All Defined VLAN Titles' = $(
            if ($null -ne $ConfigurationData) {
              ${All Vlan Titles-Unsorted with Duplicates} = $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'Network Refined v2'.'Adapters Config'.'VLAN Title'
              ${All Vlan Titles} = ${All Vlan Titles-Unsorted with Duplicates} | Sort-Object | Get-Unique
              ${All Vlan Titles}
            }
          )
          'Randomly Assign Unique IPv4 Addresses to Net IP Interfaces' = $(
            if ($null -ne $ConfigurationData) {
              ${Static or Dynamic IP Addresses of IPv4 Interfaces} = $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'Network Refined v2'.'Adapters Config'.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static or Dynamic IP Address of IPv4 Interface'

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Credential = [PSCredential]::New($un,$pw)

              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Randomly Assign Unique IPv4 Addresses to Net IP Interfaces} = ${Static or Dynamic IP Addresses of IPv4 Interfaces} | ForEach-Object -Process {
                $DestinationPath   = $_.IPAddressFilePath
                ${IP Address File} = [System.IO.FileInfo]$DestinationPath
            
                ${IP Address File}.Directory.Name -match '^(?<VLAN_Title>.+) (?<VLAN_ID_Base10_Padded>\d{4})$' | Out-Null
                $VLAN_Title = [System.String]$Matches['VLAN_Title']
                $VLAN_ID_Base10_Padded = [System.String]$Matches['VLAN_ID_Base10_Padded']

                #${IP Address File}.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<Network_Adapter_Index>[0-9a-z]) (?<Adapter_Hardware_Type>.+)$' | Out-Null
                ${IP Address File}.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<Network_Adapter_Index>[0-9a-z])$' | Out-Null
                $Config_Target_Mgmt_Cname = [System.String]$Matches['Config_Target_Mgmt_Cname']
                $Network_Adapter_Index = [System.String]$Matches['Network_Adapter_Index']
                $Adapter_Hardware_Type = [System.String]$Matches['Adapter_Hardware_Type']

                @{
                  #Resource_Title           =      "One-time generation of .txt file that holds IPv4 Address of the IP Interface with alias $VLAN_Title $Network_Adapter_Index $Adapter_Hardware_Type on $Config_Target_Mgmt_Cname"
                  Resource_Title            =      "One-time generation of .txt file that holds IPv4 Address of the IP Interface with alias $VLAN_Title $Network_Adapter_Index on $Config_Target_Mgmt_Cname"
                  DestinationPath           =      $DestinationPath
                  Attributes                =      @('ReadOnly')
                  Type                      =      'File'
                  Force                     =      $true
                  Ensure                    =      'Present'
                  Credential                =      $Credential
                  Dhcp                      =      $_.Dhcp
                  PsDscRunAsCredential      =      $PsDscRunAsCredential
                }
              }
              ${Randomly Assign Unique IPv4 Addresses to Net IP Interfaces}
            }
          )
          #endregion

          #region | "Non-System .vhdx File-System Objects with System account.ps1" |
          'Non-System VHD Files for All Hyper-V VMs' = $(
            if ($null -ne $ConfigurationData) {
              ${OS-level non-system disks-All VMs} = $ConfigurationData.AllNodes.Where({
                $_.Empire -eq 'VM'
              }).'OS-level non-system disks'

              foreach (${OS-level non-system disks} in ${OS-level non-system disks-All VMs}) {
                ${OS-level non-system disks}
              }
            }
          )
          #endregion

          #region | "One-time Write of VLAN Title and New Random VLAN ID with System account.ps1" |
          'VLAN .txt Files' = $(
            if ($null -ne $ConfigurationData) {
              ${All Vlan Titles-Unsorted with Duplicates} = $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'Network Refined v2'.'Adapters Config'.'VLAN Title'

              ${All Vlan Titles} = ${All Vlan Titles-Unsorted with Duplicates} | Sort-Object | Get-Unique

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Credential = [PSCredential]::New($un,$pw)

              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion


              foreach (${Vlan Title} in ${All Vlan Titles}) {
                $DestinationPath = "$env:Statics\MaxIP\VLANs\${Vlan Title}.txt"
                $Resource_Title = "TXT file containing VLAN ID of the ${Vlan Title} VLAN" -replace '[^a-z0-9- _\.]','\'
                @{
                  Resource_Title       = $Resource_Title
                  DestinationPath      = $DestinationPath
                  Type                 = 'File'
                  Attributes           = @('ReadOnly')
                  #Contents            = $()
                  # One-time generation of random values with DSC v1.1 must take place in 
                  # Structural data and conditioned on the existence of a persistent entity,
                  # like a file-system object.
                  Force                = $true
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion
          #region | "One-time Write of VM Switch UUID with System account.ps1" |
          'VM Switch UUID .txt Files' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Credential = [PSCredential]::New($un,$pw)

              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Environmental Data of All Hyper-V Hosts} = $ConfigurationData.AllNodes.Where({$_.Dominion -eq 'Hyper-V'})
              ${All Virtual Switch Key Titles} = ${Environmental Data of All Hyper-V Hosts} `
              | Select-Object -ExpandProperty 'Keys' `
              | Where-Object -FilterScript {
                $_ -match '^Virtual Switch Clade \d\d---'
              }

              foreach (${EnvData of HvH} in ${Environmental Data of All Hyper-V Hosts}) {
                foreach (${Virtual Switch Key Title} in ${All Virtual Switch Key Titles}) {
                  if (
                    $null -ne ${EnvData of HvH}.${Virtual Switch Key Title}
                  ) {
                    ${vSwitch UUID .txt File BaseName} = ${EnvData of HvH}.${Virtual Switch Key Title}.Resource_Title -replace '\\','_'
                    $Resource_Title = ${EnvData of HvH}.${Virtual Switch Key Title}.Resource_Title
                    #${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\$Resource_Title.txt"
                    ${vSwitch UUID .txt File FullName} = "$env:Statics\vHW\sw\${vSwitch UUID .txt File BaseName}.txt"
                    @{
                      Resource_Title       = $Resource_Title
                      DestinationPath      = ${vSwitch UUID .txt File FullName}
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      #Contents            = $()
                      # One-time generation of random values with DSC v1.1 must take place in 
                      # Structural data and conditioned on the existence of a persistent entity,
                      # like a file-system object.
                      Force                = $true
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )
          #endregion

          #region | "MAC Address Set v3 on Unclustered Hyper-V Host with System account.ps1" |
          'MAC Address Set v3 on Unclustered Hyper-V Host' = $(
            if ($null -ne $ConfigurationData) {
              ${Mac Addr Max on Unclustered Hyper-V Host} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq $NodeMgmtCname
              }).'Hyper-V Host Phase I'.MacAddressMaximum

              ${Mac Addr Min on Unclustered Hyper-V Host} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq $NodeMgmtCname
              }).'Hyper-V Host Phase I'.MacAddressMinimum

              if (
                #$null -ne ${Mac Addr Max on Unclustered Hyper-V Host} -and `
                #$null -ne ${Mac Addr Min on Unclustered Hyper-V Host}
                $true
              ) {
                $SelfRef = $(
                  ${Collection of HTs-VMs} = $ConfigurationData.AllNodes | Where-Object -PipelineVariable 'C0nfigTarget' -FilterScript {
                    $_.Life        -eq $true       -and `
                    $_.SuperEmpire -eq 'Microsoft' -and `
                    $_.Empire      -eq 'VM'
                  } | ForEach-Object -Process {
                    $Empire = $C0nfigTarget.Empire
                    $ConfigTargetMgmtCname = $C0nfigTarget.NodeMgmtCname
                    #${Net Adapter Names} = $ConfigTarget.'Network Refined v2'.'Adapters Config'.'Net Adapter Name'.NewName
                    ${Adapters Configs} = $C0nfigTarget.'Network Refined v2'.'Adapters Config'
                    foreach (${Adapters Config} in ${Adapters Configs}) {
                      #${Motherboard-attached Network Adapter Name} = ${Net Adapter Name} -replace ' (Motherboard-conntected|Abstraction-based) Network Adapter',''
                      #$Resource_Title = "$ConfigTargetCname ${Motherboard-attached Network Adapter Name} MAC Address" -replace '[^a-z0-9- _\.]','\'
                      #$DestinationPath = "$env:Statics\MAC Address Space\$ConfigTargetCname ${Motherboard-attached Network Adapter Name}.txt"

                      $Resource_Title = "$ConfigTargetMgmtCname $(${Adapters Config}.'VLAN Title') $(${Adapters Config}.'Network Adapter Index') MAC Address" -replace '[^a-z0-9- _\.]','\'
                      $DestinationPath = "$env:Statics\MAC Address Space\$ConfigTargetMgmtCname $(${Adapters Config}.'VLAN Title') $(${Adapters Config}.'Network Adapter Index').txt"

                      @{
                        Resource_Title = $Resource_Title
                        #DestinationPath = "$env:Statics\MAC Address Space\$($Empire)s\$ConfigTargetCname ${Motherboard-attached Network Adapter Name} MAC Address.txt"
                        #DestinationPath = "$env:Statics\MAC Address Space\$ConfigTargetCname ${Motherboard-attached Network Adapter Name} MAC Address.txt"
                        DestinationPath = $DestinationPath
                      }
                    }
                  }

                  <#
                    ${Collection of HTs-PMs} = $ConfigurationData.AllNodes | Where-Object -PipelineVariable 'ConfigTarget' -FilterScript {
                      $_.Life        -eq $true       -and `
                      $_.SuperEmpire -eq 'Microsoft' -and `
                      $_.Empire      -eq 'PM'
                    } | ForEach-Object -Process {
                      $Empire = $ConfigTarget.Empire
                      # This ended up causing BIG problems! $NodeMgmtCname = $ConfigTarget.NodeMgmtCname
                      $ConfigTargetCname = $ConfigTarget.NodeMgmtCname
                      ${Net Adapter Names} = $ConfigTarget.'ManagementOS Network Adapter Settings'.'Net Adapter Name'.NewName
                      foreach (${Net Adapter Name} in ${Net Adapter Names}) {
                        ${Motherboard-attached Network Adapter Name} = ${Net Adapter Name} -replace ' (Motherboard-conntected|Abstraction-based) Network Adapter',''
                        @{
                          #Resource_Title = "$ConfigTargetCname ${Net Adapter Name} MAC Address" -replace '[^a-z0-9- _\.]','\'
                          Resource_Title = "$ConfigTargetCname ${Motherboard-attached Network Adapter Name} MAC Address" -replace '[^a-z0-9- _\.]','\'
                        }
                      }
                    }
                  #>
                  
                  # ${Collection of HTs} = ${Collection of HTs-VMs} + ${Collection of HTs-PMs}
                  # Was I wrong about the network adapter with InterfaceDescription = 'Hyper-V Virtual Ethernet Adapter'
                  ${Collection of HTs} = ${Collection of HTs-VMs} # requiring a MAC from this pool? 

                  #region | Credentials |
                  $Target = "$NodeMgmtCname 544"
                  $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                  $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                  $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                  $Credential = [PSCredential]::New($un,$pw)

                  $Target = "$NodeMgmtCname 544"
                  $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                  $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                  $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                  $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                  #endregion
                )
                foreach ($HT in ${Collection of HTs}) {
                  @{
                    Resource_Title       = $HT.Resource_Title
                    DestinationPath      = $HT.DestinationPath
                    Type                 = 'File'
                    Attributes           = @("ReadOnly")
                    #Contents            = 'Defined in Structural Data'
                    Force                = $true
                    Credential           = $Credential
                    Ensure               = 'Present'
                    PsDscRunAsCredential = $PsDscRunAsCredential
                  }
                }
              }
            }
          )
          #endregion

          #region | "Preboots Directory Set on DSC Authoring Station with System account.ps1" |
          'Preboots Directory Set on DSC Authoring Station' = $(
            if ($null -ne $ConfigurationData) {
              $SelfRef = $(
                # $ConfigTargetMgmtCnames = $ConfigurationData.AllNodes.Where({
                #   $_.Life        -eq $true       -and `
                #   $_.SuperEmpire -eq 'Microsoft' -and `
                #   $_.Empire      -eq 'VM'
                # }).NodeMgmtCname

                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Credential = [PSCredential]::New($un,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
              )
              foreach ($ConfigTargetMgmtCname in ${All Configuration Target Mgmt Cnames}) {
                #$DestinationPath = Join-Path -Path "$env:DSC_CFG_ROOT\Preboots" -ChildPath $ConfigTargetMgmtCname
                $DestinationPath = Join-Path -Path "$env:DSC_CFG_ROOT\Preboots\$ConfigTargetMgmtCname" -ChildPath 'CliXmls'
                $Resource_Title = "Preboots Directory for $ConfigTargetMgmtCname on DSC Authoring Station"
                @{
                  Resource_Title       = $Resource_Title
                  DestinationPath      = $DestinationPath
                  Type                 = 'Directory'
                  Force                = $true
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion

          #region | "One-time Selection of Mac Address Space and New Random %ComputerNames% with System account.ps1" |
          'Static NetIpInt Mgmt Cname Files for Hyper-V Hosts' = $(
            if ($null -ne $ConfigurationData) {
              $SelfRef = $(
                $ConfigTargetMgmtCnames = $ConfigurationData.AllNodes.Where({
                  $_.Life        -eq $true            -and `
                  $_.SuperEmpire -eq 'Microsoft'      -and `
                  $_.Empire      -eq 'PM'             -and `
                  $_.SubEmpire   -eq 'Windows Server'
                }).NodeMgmtCname

                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Credential = [PSCredential]::New($un,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Credential_mas = [PSCredential]::New($un,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential_mas = [PSCredential]::New($un,$pw)
                #endregion
              )
              foreach ($ConfigTargetMgmtCname in $ConfigTargetMgmtCnames) {
                $DestinationPath = "$env:Statics\CNs\$ConfigTargetMgmtCname ComputerName.txt"
                @{
                  Resource_Title       = "Static File $ConfigTargetMgmtCname ComputerName"
                  DestinationPath      = $DestinationPath
                  Type                 = 'File'
                  Attributes           = @('ReadOnly')
                  #Contents            = $(('WIN-' + ([System.IO.Path]::GetRandomFileName()) -replace '\.','' -join '').ToUpper())
                  # One-time generation of random values with DSC v1.1 must take place in 
                  # Structural data and conditioned on the existence of a persistent entity,
                  # like a file-system object.
                  Force                = $true
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential

                  Resource_Title_mas       = "Static File $ConfigTargetMgmtCname MAC Address Space"
                  #DestinationPath_mas      = "$env:Statics\MAC Address Space\$ConfigTargetMgmtCname MAC Address Space.txt"
                  DestinationPath_mas      = "$env:Statics\MAC Address Space\$ConfigTargetMgmtCname.txt"
                  Type_mas                 = 'File'
                  Attributes_mas           = @('ReadOnly')
                  Force_mas                = $true
                  Credential_mas           = $Credential
                  Ensure_mas               = 'Present'
                  PsDscRunAsCredential_mas = $PsDscRunAsCredential
                }
              }
            }
          )
          'Static NetIpInt Mgmt Cname Files for Hyper-V VMs' = $(
            if ($null -ne $ConfigurationData) {
              #region |  |
              ${Config Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({
                $_.Life        -eq $true            -and `
                $_.SuperEmpire -eq 'Microsoft'      -and `
                $_.Empire      -eq 'VM'             -and `
                $_.SubEmpire   -eq 'Windows Server'
              }).NodeMgmtCname

              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Credential = [PSCredential]::New($un,$pw)

              $Target = "$NodeMgmtCname 544"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              #endregion

              foreach ($ConfigTargetMgmtCname in ${Config Target Mgmt Cnames}) {
                $DestinationPath = "$env:Statics\CNs\$ConfigTargetMgmtCname ComputerName.txt"
                $Resource_Title = "Static File $ConfigTargetMgmtCname ComputerName" -replace '[^\w\d-\\ \.]','\\'
                @{
                  Resource_Title       = $Resource_Title
                  DestinationPath      = $DestinationPath
                  Type                 = 'File'
                  Attributes           = @('ReadOnly')
                  #Contents            = $(('WIN-' + ([System.IO.Path]::GetRandomFileName()) -replace '\.','' -join '').ToUpper())
                  Force                = $true
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              }
            }
          )
          'Infrastructure Version File' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = 'Static File Infrastructure Version'
              DestinationPath      = "$env:Statics\Accy\Infrastructure Version.txt"
              Type                 = 'File'
              Attributes           = @('ReadOnly')
              #Contents             = $(Call-DateVar)
              Force                = $true
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "File-based Predefined non-Random Variables with System account.ps1" |
          'Organization Naming File Names' = $(
            #region |  |
            ${Variable Set} = @(
              Get-Variable -Name 'Registered Owner'
              Get-Variable -Name 'Organization Name'
              Get-Variable -Name 'Organization Legal Name'
              Get-Variable -Name 'Registered Organization'
            )
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Variable} in ${Variable Set}) {
              @{
                Reference = $(
                  $Name = ${Variable}.Name
                )
                Resource_Title       = "$($Name -replace '[^a-z0-9- _\.]','\') File"
                DestinationPath      = "$env:Statics\Org Names\$Name.txt"
                Type                 = 'File'
                Attributes           = @('ReadOnly')
                Contents             = ${Variable}.Value
                Force                = $true
                Credential           = $Credential
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'UPN Suffix Set 02' = $(
            #region |  |
            ${Variable Set} = @(
              Get-Variable -Name 'Upn Suffix Gamma'
              Get-Variable -Name 'Upn Suffix Theta'
              Get-Variable -Name 'Upn Suffix Kappa'
              Get-Variable -Name 'Upn Suffix Omega'
            )
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Variable} in ${Variable Set}) {
              @{
                Reference = $(
                  ${Variable}.Name -match '^(?<LHS>Upn Suffix) (?<TierName>.+)$' | Out-Null
                  $Name = $Matches['TierName']
                )
                Resource_Title       = "$($Name -replace '[^a-z0-9- _\.]','\') File"
                DestinationPath      = "$env:Statics\AD\UPNs\Suffix Set 02\$Name.txt"
                Type                 = 'File'
                Attributes           = @('ReadOnly')
                Contents             = ${Variable}.Value
                Force                = $true
                Credential           = $Credential
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'Public Key Infrastructure File Names' = $( 
            #region |  |
            # see 'https://learn.microsoft.com/en-us/troubleshoot/windows-server/certificates-and-public-key-infrastructure-pki/approval-required-certificate-renewals-autoenrollment' 
            # To identify the validity period and renewal period, use the certutil -dstemplate <CertificateTemplateName> cmdlet, and search for pKIExpirationPeriod (the validity period) and pKIOverlapPeriod (the renewal period).
            # For normal renewal behaviors, set the renewal period to more than 8 hours and less than 20% of the validity period.
            ${Variable Set} = @(
              Get-Variable -Name 'Root CA Name'
              Get-Variable -Name 'Root CA Validity Period'       # Is the 'Validity Period' different  from 'Renewal Validity period?!'
              Get-Variable -Name 'Root CA Validity Period Units' # Delete this line once 'AdHocDsc.Common.psm1' is corrected!

              Get-Variable -Name 'Root CA Renewal Period'
              Get-Variable -Name 'Root CA Renewal Period Units'
              #Get-Variable -Name 'Root CA RenewalValidityPeriodUnits'  # Delete this line once 'AdHocDsc.Common.psm1' is corrected!
              #Get-Variable -Name 'Root CA RenewalValidityPeriod'       # Delete this line once 'AdHocDsc.Common.psm1' is corrected!
              Get-Variable -Name 'Policy CA1 Name'
              Get-Variable -Name 'Leaf CA1 Name'
              Get-Variable -Name 'Leaf CA2 Name'
              Get-Variable -Name 'Leaf CA3 Name'
              Get-Variable -Name 'Policy CA2 Name'
              Get-Variable -Name 'End-Entity CA1 Name'
              Get-Variable -Name 'End-Entity CA2 Name'
              Get-Variable -Name 'SubjectDN-Country-2 Char'
            )
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Variable} in ${Variable Set}) {
              @{
                Reference = $(
                  $Name = ${Variable}.Name
                )
                Resource_Title       = "$($Name -replace '[^a-z0-9- _\.]','\') File"
                DestinationPath      = "$env:Statics\PKI\$Name.txt"
                Type                 = 'File'
                Attributes           = @('ReadOnly')
                Contents             = ${Variable}.Value
                Force                = $true
                Credential           = $Credential
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'Location Culture Geography File Names' = $(
            #region |  |
            ${Variable Set} = @(
              Get-Variable -Name 'SetupUILanguage-UILanguage'
              Get-Variable -Name 'InputLocale'
              Get-Variable -Name 'SystemLocale'
              Get-Variable -Name 'UILanguage'
              Get-Variable -Name 'UserLocale'
            )
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Variable} in ${Variable Set}) {
              @{
                Reference = $(
                  $Name = ${Variable}.Name
                )
                Resource_Title       = "$($Name -replace '[^a-z0-9- _\.]','\') File"
                DestinationPath      = "$env:Statics\GeoInfo\$Name.txt"
                Type                 = 'File'
                Attributes           = @('ReadOnly')
                Contents             = ${Variable}.Value
                Force                = $true
                Credential           = $Credential
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'Physical RAM on this DSC Authoring Station File Name' = $(
            #region |  |
            $Contents = Get-CimInstance -ClassName 'Win32_PhysicalMemory' `
            | Select-Object -ExpandProperty 'Capacity' `
            | Measure-Object -Sum `
            | Select-Object -ExpandProperty 'Sum'

            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "Physical RAM on this DSC Authoring Station File"
              DestinationPath      = "$env:Statics\HW\DSC Authoring Station\$NodeMgmtCname Physical_RAM.txt"
              Type                 = 'File'
              Attributes           = @('ReadOnly')
              Contents             = $Contents
              Force                = $true
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Windows ADK 2026-09-Archive Extraction with System account.ps1" |
          'Windows ADK 2026-09-Archive Extraction' = $(
            #region |  |
            $ZipFileBaseName = 'Windows ADK 2026-09'
            $Resource_Title = "$($ZipFileBaseName)-Archive Extraction" -replace '[^a-z0-9- _\.]','\'
            $Path = "$env:DSC_CFG_ROOT\Installs\$ZipFileBaseName\$ZipFileBaseName.zip"
            $File = [System.IO.FileInfo]$Path

            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Destination          = $File.DirectoryName
              Path                 = $Path
              Checksum             = 'SHA-256'
              Force                = $false
              Validate             = $true
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Windows ADK 2026-09-Offline Installation with System account.ps1" |
          'Windows ADK 2026-09-Offline Installation' = $(
            #region |  |
            $ZipFileBaseName = 'Windows ADK 2026-09'
            $Resource_Title = "$($ZipFileBaseName)-Offline Installation" -replace '[^a-z0-9- _\.]','\'
            $Path = "$env:DSC_CFG_ROOT\Installs\$ZipFileBaseName\$ZipFileBaseName Extracted\adksetup.exe"
            $File = [System.IO.FileInfo]$Path

            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Name                 = $ZipFileBaseName
              ProductId            = ${Windows ADK 2026-09 ProductId}
              Path                 = $Path
              Arguments            = "/quiet /ceip on /features OptionId.DeploymentTools"
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "WinPE 2026-09-Archive Extraction with System account.ps1" |
          'WinPE 2026-09-Archive Extraction' = $(
            #region |  |
            $ZipFileBaseName = 'WinPE 2026-09'
            $Resource_Title = "$($ZipFileBaseName)-Archive Extraction" -replace '[^a-z0-9- _\.]','\'
            $Path = "$env:DSC_CFG_ROOT\Installs\$ZipFileBaseName\$ZipFileBaseName.zip"
            $File = [System.IO.FileInfo]$Path

            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Destination          = $File.DirectoryName
              Path                 = $Path
              Checksum             = 'SHA-256'
              Force                = $false
              Validate             = $true
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "WinPE 2026-09-Offline Installation with System account.ps1" |
          'WinPE 2026-09-Offline Installation' = $(
            #region |  |
            $ZipFileBaseName = 'WinPE 2026-09'
            $Resource_Title = "$($ZipFileBaseName)-Offline Installation" -replace '[^a-z0-9- _\.]','\'
            $Path = "$env:DSC_CFG_ROOT\Installs\$ZipFileBaseName\$ZipFileBaseName Extracted\adkwinpesetup.exe"
            $File = [System.IO.FileInfo]$Path

            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Name                 = $ZipFileBaseName
              ProductId            = ${WinPE 2026-09 ProductId}
              Path                 = $Path
              Arguments            = "/quiet /ceip on /features OptionId.WindowsPreinstallationEnvironment"
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion

          #region | "Catalog of pre-PKI X.509v3 Certificates with System account.ps1" |
          'Pre-PKI Global Certificate Signer-Sequence 0' = $(
            #region |  |
            $FriendlyName = 'Pre-PKI Global Certificate Signer'
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'Pre-PKI Global Code Signer-Sequence 0' = $(
            #region |  |
            $FriendlyName = 'Pre-PKI Global Code Signer'
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'Pre-PKI Global Certificate Signer-Sequence 1' = $(
            #region |  |
            $FriendlyName = 'Pre-PKI Global Certificate Signer'
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'Pre-PKI Global Code Signer-Sequence 1' = $(
            #region |  |
            $FriendlyName = 'Pre-PKI Global Code Signer'
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )

          'New pre-PKI Document Encryption Certs for MOF Password Protection' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'New pre-PKI Document Encryption Cert for MOF Password Protection'
            }
          )
          'New pre-PKI Document Encryption Certs for Event Log Privacy' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'New pre-PKI Document Encryption Cert for Event Log Privacy'
            }
          )
          'New pre-PKI Server Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'New pre-PKI Server Authentication cert for Mutual Authentication'
            }
          )
          'New Collection Set of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).NodeMgmtCname

              foreach (${Configuration Target Mgmt Cname} in ${All Configuration Target Mgmt Cnames}) {
                ${New Collection of pre-PKI Client Authentication certs for Mutual Authentication} = $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq ${Configuration Target Mgmt Cname}
                }).'New Collection of pre-PKI Client Authentication certs for Mutual Authentication'

                if ($null -ne ${New Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                  foreach (${New pre-PKI Client Authentication cert for Mutual Authentication} in ${New Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                    @{
                      Resource_Title       = ${New pre-PKI Client Authentication cert for Mutual Authentication}.Resource_Title
                      FriendlyName         = ${New pre-PKI Client Authentication cert for Mutual Authentication}.FriendlyName
                      Ensure               = ${New pre-PKI Client Authentication cert for Mutual Authentication}.Ensure
                      PsDscRunAsCredential = ${New pre-PKI Client Authentication cert for Mutual Authentication}.PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )

          'CER Files of pre-PKI Document Encryption certs for MOF Password Protection' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'CER File of pre-PKI Document Encryption cert for MOF Password Protection'
            }
          )
          'CER Files of pre-PKI Document Encryption certs for Event Log Privacy' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'CER File of Document Encryption cert for Event Log Privacy'
            }
          )
          'CER Files of pre-PKI Server Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'CER File of pre-PKI Server Authentication cert for Mutual Authentication'
            }
          )
          'CER File Collection Set of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).NodeMgmtCname

              foreach (${Configuration Target Mgmt Cname} in ${All Configuration Target Mgmt Cnames}) {
                ${CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication} = $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq ${Configuration Target Mgmt Cname}
                }).'CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication'

                if ($null -ne ${CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                  foreach (${CER File of Client Authentication cert for Mutual Authentication} in ${CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                    @{
                      Resource_Title       = ${CER File of Client Authentication cert for Mutual Authentication}.Resource_Title
                      FriendlyName         = ${CER File of Client Authentication cert for Mutual Authentication}.FriendlyName
                      Ensure               = ${CER File of Client Authentication cert for Mutual Authentication}.Ensure
                      PsDscRunAsCredential = ${CER File of Client Authentication cert for Mutual Authentication}.PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )

          'PFX Files of pre-PKI Document Encryption certs for MOF Password Protection' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'PFX File of pre-PKI Document Encryption cert for MOF Password Protection'
            }
          )
          'PFX Files of pre-PKI Document Encryption certs for Event Log Privacy' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'PFX File of pre-PKI Document Encryption cert for Event Log Privacy'
            }
          )
          'PFX Files of pre-PKI Server Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              $ConfigurationData.AllNodes.Where({
                $null -ne $_.NodeMgmtCname
              }).'PFX File of pre-PKI Server Authentication cert for Mutual Authentication'
            }
          )
          'PFX File Collection Set of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            if ($null -ne $ConfigurationData) {
              ${All Configuration Target Mgmt Cnames} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).NodeMgmtCname

              foreach (${Configuration Target Mgmt Cname} in ${All Configuration Target Mgmt Cnames}) {
                ${PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication} = $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq ${Configuration Target Mgmt Cname}
                }).'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication'

                if ($null -ne ${PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                  foreach (${PFX File of pre-PKI Client Authentication cert for Mutual Authentication} in ${PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication}) {
                    @{
                      Resource_Title       = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.Resource_Title
                      Path                 = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.Path
                      FriendlyName         = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.FriendlyName
                      Thumbprint           = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.Thumbprint
                      Type                 = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.Type
                      Password             = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.Password
                      PsDscRunAsCredential = ${PFX File of pre-PKI Client Authentication cert for Mutual Authentication}.PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )
          #endregion
          #endregion
        }
        Write-Host -Object "\____/ `$NodeMgmtCname = '$NodeMgmtCname'-FINISH" -NoNewLine; ${Onion4 FINISH} = [System.DateTime]::Now; ${Onion4 Timespan} = ${Onion4 FINISH} - ${Onion4 START}; Write-Host -Object "  $(${Onion4 Timespan}.TotalSeconds.ToString('n3'))s"
      )
      $( # DSC Web Server |
        #region |  |
        $NodeMgmtCname = ${DSC WebServer Mgmt Cname}
        Write-Host -Object "\____/ `$NodeMgmtCname = '$NodeMgmtCname'-START"; ${Onion4 START} = [System.DateTime]::Now
        $NodeName = $(
          if (([QuickMgmtCnameConversion]::CN($NodeMgmtCname)).Length -eq 0) {
            ('WIN-' + ([System.IO.Path]::GetRandomFileName()) -replace '\.','' -join '').ToUpper()
          } else {[QuickMgmtCnameConversion]::CN($NodeMgmtCname)}
        )
        $label = $LabelGamma
        ${Windows Server Image Index} = [System.Int32][WindowsServerImageIndex]::StandardServerCore
        #${Windows Server Image Index} = [System.Int32][WindowsServerImageIndex]::StandardDesktopExperience
        ${CertificateID of Cert for Protecting Passwords in MOF File} = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -ErrorAction 'SilentlyContinue' `
        | Where-Object -FilterScript {
          $_.Name -eq "Encrypt Passwords in MOF for LCM on $NodeMgmtCname.txt"
        } | Get-Content
        #region | PSCredential object the LCM can accept? |
        $Target = "$NodeMgmtCname 544"
        $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
        $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
        $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
        ${PSCredential object the LCM can accept?} = [PSCredential]::New($un,$pw)
        #endregion
        #endregion
        @{
          #region | Structural Data Taxonomic Ranks |
          Life          = $true
          SuperEmpire   = 'Microsoft'
          Empire        = 'VM'
          SubEmpire     = 'Windows Server'
          SuperDominion = 'No Computer object for this machine should exist in Active Directory'
          Dominion      = ''
          Kingdom       = 'DSC'
          Phyllum       = ''
          Class         = ''
          Order         = 'Pull'
          SuperFamily   = ''
          Family        = ''
          Tribe         = 'Web'
          Genus         = ''
          Species       = ''
          #endregion
          #region | Essential Key-Value Pairs | Local Configuration Manager |
          NodeName      = $NodeName
          NodeMgmtCname = $NodeMgmtCname
          'Windows Server Image Index' = ${Windows Server Image Index}
          'Local Configuration Manager-PUSH MODE' = $(
            @{
              Settings = $(
                @{
                  ActionAfterReboot              = 'ContinueConfiguration' # 'StopConfiguration' 'ContinueConfiguration' #
                  AllowModuleOverwrite           = $true
                  CertificateID                  = ${CertificateID of Cert for Protecting Passwords in MOF File}
                  ConfigurationMode              = 'ApplyAndAutoCorrect' # 'ApplyOnly' 'ApplyAndMonitor' 'ApplyAndAutoCorrect' 'MonitorOnly'
                  ConfigurationModeFrequencyMins = 15
                  RefreshFrequencyMins           = 30
                  RebootNodeIfNeeded             = $true
                  RefreshMode                    = 'Push'
                  StatusRetentionTimeInDays      = 20
                  DebugMode                      = @('None')
                }
              )
              SignatureValidation = $(
                @{
                  MetaResource_Title = "$NodeMgmtCname LCMSignatureValidation"
                  TrustedStorePath   = "Cert:\LocalMachine\My\"
                  SignedItemType     = 'Configuration','Module'
                }
              )
            }
          )
          #Does this have a purpose? # Credential = ${PSCredential object the LCM can accept?}
          CertificateID = ${CertificateID of Cert for Protecting Passwords in MOF File}
          #endregion

          #region | "Security Logging PowerShell 5.1-Base Instances with System account.ps1" |
          'Strict PowerShell 5.1 Trackers' = $(
            #region |  |
            $ParentPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $($ValueName = "EnableModuleLogging"; $Key = "$ParentPath\ModuleLogging"; # PowerShell 5.1 Module Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Module Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableScriptBlockLogging"; $Key = "$ParentPath\ScriptBlockLogging"; # PowerShell 5.1 ScriptBlock Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 ScriptBlock Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableScriptBlockInvocationLogging"; $Key = "$ParentPath\ScriptBlockLogging"; # PowerShell 5.1 ScriptBlock Invocation Logging |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 ScriptBlock Invocation Logging"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableTranscribing"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Transcribing |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Transcribing"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'String'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "EnableTranscripting"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Transcripting |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Transcripting"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($ValueName = "OutputDirectory"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Output Directory |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Output Directory"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = "$env:ProgramData\Transcript-PowerShell 5.1"
                  ValueType            = 'String'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          'Overkill PowerShell 5.1 Trackers' = $(
            #region |  |
            $ParentPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShell"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $($ValueName = "EnableInvocationHeader"; $Key = "$ParentPath\Transcription"; # PowerShell 5.1 Transcription-Enable Invocation Header |
                #region |  |
                #endregion
                @{
                  Resource_Title       = "PowerShell 5.1 Transcription-Enable Invocation Header"
                  ValueName            = $ValueName
                  Key                  = $Key
                  ValueData            = '1'
                  ValueType            = 'Dword'
                  Force                = $true
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Local Accounts and Group Membership with System account.ps1" |
          'Local User Accounts' = $(
            @(
              $($Role = 'Administrator'; # Administrators 544 |
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 220"
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Account has complete and unrestricted access to the computer"
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
              $($Role = 'Administrator'; # Administrators 220 |
                #region | Credentials |
                $Target = $NodeMgmtCname + ' ' + 220
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Account for updating the 544 administrator"
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
              $($Role = 'Remote Management User'; # Remote Management Users 580 |
                #region | Credentials |
                $Target = $NodeMgmtCname + ' ' + 580
                $UserName = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 580
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Password = [PSCredential]::New($UserName,$pw)

                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                @{
                  Resource_Title           = "Local User Account $UserName"
                  UserName                 = $UserName
                  FullName                 = $UserName
                  Password                 = $Password
                  Description              = "Access WMI resources over management protocols (such as WS-Management via the WinRM service). Applies only to WMI namespaces where access was granted to the user."
                  Disabled                 = $false
                  PasswordChangeNotAllowed = $false
                  PasswordChangeRequired   = $false
                  PasswordNeverExpires     = $true
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                }
              )
            )
          )
          'DISABLED Local User Accounts' = $(
            if ($null -ne $ConfigurationData) {
              if (
                $null -ne $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }).'Local User Accounts'
              ) {
                $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq $NodeMgmtCname
                }).'Local User Accounts'.Where({
                  $_.UserName -ne [QuickMgmtCnameConversion]::Un($NodeMgmtCname)
                })
              }
            }
          )
          'Local Groups' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)            

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @(
              $($GroupName = 'Administrators'; 
                #region |  |
                $Description = 'Administrators have complete and unrestricted access to the computer/domain'
                $MembersToInclude = @(
                  [QuickMgmtCnameConversion]::Un($NodeMgmtCname)
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 220
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                )
                #endregion
                @{
                  Resource_Title       = "Local Group $GroupName"
                  GroupName            = $GroupName
                  Description          = $Description
                  MembersToInclude     = $MembersToInclude
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $($GroupName = 'Remote Management Users'; 
                #region |  |
                $Description = 'Members of this group can access WMI resources over management protocols (such as WS-Management via the Windows Remote Management service). This applies only to WMI namespaces that grant access to the user.'
                $MembersToInclude = @(
                  [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 580
                )
                #endregion
                @{
                  Resource_Title       = "Local Group $GroupName"
                  GroupName            = $GroupName
                  Description          = $Description
                  MembersToInclude     = $MembersToInclude
                  Credential           = $Credential
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Event Logs-Activate Channels of Microsoft-Windows-Dsc Provider with System account.ps1" |
          'Channels in the Event Log Provider Microsoft-Windows-Dsc' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $( # Operational channel |
                @{
                  Resource_Title       = "Operational channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Operational'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $( # Analytic channel |
                @{
                  Resource_Title       = "Analytic channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Analytic'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $( # Debug channel |
                @{
                  Resource_Title       = "Debug channel for the Microsoft-Windows-Dsc event log provider on $NodeMgmtCname"
                  Channel              = 'Debug'
                  Ensure               = 'Present'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Enable BuiltIn Administrator on instances of Desktop Experience with System account.ps1" |
          'Built-In Administrator Account' = $(
            #region |  |
            $UserName = 'Administrator'; $RID = 500; $Target = "$NodeMgmtCname $RID"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($UserName,$pw)

            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @{
              Resource_Title           = "Built-In Administrator Acct on $NodeMgmtCname"
              UserName                 = $UserName
              FullName                 = "Built-in local Administrator on $NodeMgmtCname"
              Password                 = $Password
              Description              = "Built-in account for administering the computer/domain"
              Disabled                 = $false
              PasswordChangeNotAllowed = $false
              PasswordChangeRequired   = $false
              PasswordNeverExpires     = $true
              Ensure                   = 'Present'
              PsDscRunAsCredential     = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Environment Variable Definitions with System account.ps1" |
          # Also see GCD node in $ConfigurationData
          'Environment Variable Definitions Credential' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )  
          #endregion
          #region | "Directory Structure inside DSC_CFG_ROOT with System account.ps1" |
          'DSC_CFG_ROOT Directory Tree Credentials' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "WinRM Part 1-WS-Man Client Config, WinRM Windows Service, WS-Man Service Settings with System account.ps1" | "WinRM Part 2-HTTPS-Protected PowerShell Remoting with System account.ps1" |
          'Web Services Management' = $(
            @{
              'WS-Man Client Config' = $(
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title       = "Max Envelope Size on $NodeMgmtCname"
                  IsSingleInstance     = 'Yes'
                  MaxEnvelopeSizekb    = ${WSMan MaxEnvelopeSizeKb}
                  MaxTimeoutms         = 120000 # 180000 milliseconds is 3 minutes
                  MaxBatchItems        = 64000
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              'WS-Man Listeners' = $(
                @{
                  'WS-Management HTTPS Listener' = $(
                    #region |  |
                    ${Thumbprint of Server Authentication certificate installed on client attempting PowerShell Remoting connection into this server} = $(
                      Get-ChildItem -Path "Cert:\LocalMachine\My" | Where-Object -FilterScript {
                        $_.FriendlyName -eq "WS-Man Connection Into $NodeMgmtCname"
                      } | Select-Object -ExpandProperty 'Thumbprint'
                    )
                    #region | Credentials |
                    $Target = "$NodeMgmtCname 544"
                    $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                    $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                    #endregion
                    #endregion
                    @{
                      Resource_Title        = "HTTPS Listener_$($NodeMgmtCname)_Pre-PKI"
                      Transport             = 'HTTPS'
                      CertificateThumbprint = ${Thumbprint of Server Authentication certificate installed on client attempting PowerShell Remoting connection into this server}
                      Address               = '*'
                      Ensure                = 'Present'
                      PsDscRunAsCredential  = $PsDscRunAsCredential
                    }
                  )
                  'WS-Management HTTP Listener' = $(
                    #region |  |
                    #region | Credentials |
                    $Target = "$NodeMgmtCname 544"
                    $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                    $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                    #endregion
                    #endregion
                    @{
                      Resource_Title       = "HTTP Listener_$($NodeMgmtCname)_Pre-PKI"
                      Transport            = 'HTTP'
                      Address              = '*'
                      Ensure               = 'Defined in configuration document'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              'WS-Man Service settings' = $(
                #region |  |
                #region | Credentials |
                $Target = "$NodeMgmtCname 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{
                  Resource_Title                   = "WS-Man_Allow Certificate Authentication on $NodeMgmtCname"
                  IsSingleInstance                 = 'Yes'
                  RootSDDL                         = 'O:NSG:BAD:P(A;;GA;;;BA)(A;;GR;;;IU)S:P(AU;FA;GA;;;WD)(AU;SA;GXGW;;;WD)'
                  AllowUnencrypted                 = $false
                  AuthBasic                        = $false
                  AuthCbtHardeningLevel            = 'Strict'
                  AuthCertificate                  = $true
                  AuthCredSSP                      = $false
                  AuthKerberos                     = $true
                  AuthNegotiate                    = $true
                  EnableCompatibilityHttpListener  = $false
                  EnableCompatibilityHttpsListener = $false
                  EnumerationTimeoutMS             = 240000
                  MaxConcurrentOperationsPerUser   = 1500
                  MaxConnections                   = 300
                  MaxPacketRetrievalTimeSeconds    = 120
                  PsDscRunAsCredential             = $PsDscRunAsCredential
                }
              )
            }
          )
          'xService Windows Remote Management' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Resource_Title = "Service WinRM on $NodeMgmtCname-Functional for DSC" -replace '[^\w\d-\\ \.]','\\'
            #endregion
            @{
              Resource_Title       = $Resource_Title
              Name                 = 'WinRM'
              BuiltInAccount       = 'NetworkService'
              StartupType          = 'Automatic'
              State                = 'Running'
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "NVMe Native Support on Server 2025-Enable with System account.ps1" |
          'Native NVME Storage Driver' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "Native NVMe Support on Server 2025"
              Key                  = "HKLM:\SYSTEM\CurrentControlSet\Policies\Microsoft\FeatureManagement\Overrides"
              ValueName            = "1176759950"
              Force                = $true
              ValueData            = '1'
              ValueType            = "DWORD"
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "UAC (User Account Control) on instances of Desktop Experience with System account.ps1" |
          'User Account Control' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "UAC-Leave default of NotifyChanges"
              IsSingleInstance     = 'Yes'
              NotificationLevel    = 'NotifyChanges'
              SuppressRestart      = $false
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Power Plan on instances of Desktop Experience with System account.ps1" |
          'Power Plan' = $(
            #region |  |
            $Name = 'High Performance'
            $Resource_Title = "Power Plan-$Name"
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              Name                 = $Name
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Time Zone via DSC + System Time via GPO with System account.ps1" |
          TimeZone = $(
            #region |  |
            $TimeZone = [System.TimeZoneInfo]::Local.StandardName
            $Resource_Title = $TimeZone
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              TimeZone             = $TimeZone
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Execution Policy-Multiple Scopes with System account.ps1" |
          'Execution Policy Collection' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $(
                $SelfRef = $(
                  $ExecutionPolicyScope = 'Process'
                  $ExecutionPolicy = 'RemoteSigned'
                  $Resource_Title = "Execution Policy at $ExecutionPolicyScope Scope is set to $ExecutionPolicy on $NodeMgmtCname"
                )
                @{
                  Resource_Title       = $Resource_Title
                  ExecutionPolicyScope = $ExecutionPolicyScope
                  ExecutionPolicy      = $ExecutionPolicy
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Ransomware Deployment Protocol (RDP) with System account.ps1" |
          'RDP-Ransomware Deployment Protocol' = $(
            #region |  |
            $Resource_Title = 'RDP-Ransomware Deployment Protocol'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              IsSingleInstance     = 'Yes'
              Ensure               = 'ABSENT'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "IE Enhanced Security Configuration on instances of Desktop Experience with System account.ps1" |
          'IE Enhanced Security Configuration' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $(
                $Role = 'Users'
                @{
                  Resource_Title       = "IE Enhanced Security Configuration of $Role on $NodeMgmtCname"
                  Role                 = $Role
                  Enabled              = $true
                  SuppressRestart      = $false
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              $(
                $Role = 'Administrators'
                @{
                  Resource_Title       = "IE Enhanced Security Configuration of $Role on $NodeMgmtCname"
                  Role                 = $Role
                  Enabled              = $true
                  SuppressRestart      = $false
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )  
          #endregion
          #region | "PowerShell 7 Credential.ps1" |
          # Also see GCD node in $ConfigurationData
          'pwsh Credential' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @{
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'PowerShell 7 profile.ps1 for All Users All Hosts' = $(
            @{
              Resource_Title        =        'PowerShell 7 profile.ps1 for All Users All Hosts'
              DestinationPath       =        "$env:ProgramFiles\PowerShell\7\profile.ps1"
              SourcePath            =        "$env:DSC_CFG_ROOT\OfflineDSC\profiles\7\AUAH\profile.ps1"
              Ensure                =        'Present'
            }
          )
          #endregion




          #region | Node-specific Environment Data referenced by Configuration Target that generates the Pre-PKI Global Certificate Signer |
          #region | Define certs in Personal store + Export thumbprint to .txt | Export to CER or PFX does NOT take place at this stage |
          'New pre-PKI Document Encryption Cert for MOF Password Protection' = $(
            #region |  |
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New pre-PKI Document Encryption Cert for Event Log Privacy' = $(
            #region |  |
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $DnsZoneName = ${env:Zone Title 00_Non-AD DNS}
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              DnsZoneName          = $DnsZoneName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'New Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                FriendlyName         = $FriendlyName
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          #endregion
          #region | Export cert from Windows Certificate Store to ${env:Pre-PKI CertFSOs} directory in file system |
          'CER File of pre-PKI Document Encryption cert for MOF Password Protection' = $(
            #region |  |
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File of Document Encryption cert for Event Log Privacy' = $(
            #region |  |
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File of pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = $Resource_Title
              FriendlyName         = $FriendlyName
              DnsZoneName          = $DnsZoneName
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'CER File Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                FriendlyName         = $FriendlyName
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          #endregion
          #region | Export cert + private key to PFX |
          'PFX File of pre-PKI Document Encryption cert for MOF Password Protection' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Document Encryption;LCM Host=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "Encrypt Passwords in MOF for LCM on $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File of pre-PKI Document Encryption cert for Event Log Privacy' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Document Encryption;Event Log Record Origin Point=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "Encrypt Event Log Records Originating from $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File of pre-PKI Server Authentication cert for Mutual Authentication' = $(
            #region |  |
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $Target = "pre-PKI PFX Protection;EKU=Server Authentication;Target Machine=$([System.Char]39)$NodeMgmtCname$([System.Char]39)"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Password = [PSCredential]::New($Target,$pw)
            
            $FriendlyName = "WS-Man Connection Into $NodeMgmtCname"
            $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
            if ($null -ne $FullName) {
              ${Variable Representation String} = '${' + $FullName + '}'
              $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

              $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
              @{
                Resource_Title       = $Resource_Title
                Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                FriendlyName         = $FriendlyName
                Thumbprint           = $Thumbprint
                Type                 = 'PFX'
                Password             = $Password
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' = $(
            #region |  |
            ${Pseudo Primary Group IDs} = (${Relative ID Set B} + '220')
            #region | Credentials |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            foreach (${Pseudo Primary Group ID} in ${Pseudo Primary Group IDs}) {
              $Target = "pre-PKI PFX Protection;EKU=Client Authentication;Local Account=$([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $Password = [PSCredential]::New($Target,$pw)

              $FriendlyName = "Local Account $([System.Char]39)$NodeMgmtCname ${Pseudo Primary Group ID}$([System.Char]39)"
              $FullName = Get-ChildItem -Path ${env:Pre-PKI CertFSOs} -Filter "$FriendlyName.txt" | Select-Object -ExpandProperty 'FullName'
              if ($null -ne $FullName) {
                ${Variable Representation String} = '${' + $FullName + '}'
                $Thumbprint = Invoke-Expression -Command ${Variable Representation String}

                $Resource_Title = $FriendlyName -replace '[^a-z0-9- _\.]','\'
                @{
                  Resource_Title       = $Resource_Title
                  Path                 = "${env:Pre-PKI CertFSOs}\$FriendlyName.pfx"
                  FriendlyName         = $FriendlyName
                  Thumbprint           = $Thumbprint
                  Type                 = 'PFX'
                  Password             = $Password
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              }
            }
          )
          #endregion
          #endregion
          #region | Node-specific Environment Data referenced by Unclustered Hyper-V Host |
          'System VHDX Cascade' = $(
            #region |  |
            [QuickMgmtCnameConversion]::VM($NodeMgmtCname) -match '^(?<Ordinal>\d\d\.\d\d)\s(?<Colloquial>.+)$' | Out-Null
            $VmOrdinal = $Matches['Ordinal']
            $VmColloquial = $Matches['Colloquial']
            #endregion
            @{
              'VHDX 1-Special__Copy Operation' = $(
                #region |  |
                $SourceFile = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 0-General\${Windows Server Image Index}\Windows Server 2025.vhdx"
                #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                $Target = "${DSC Authoring Station Mgmt Cname} 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $Credential = [PSCredential]::New($un,$pw)

                $Target = "${DSC Authoring Station Mgmt Cname} 544"
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                #endregion
                @{ # File |
                  Resource_Title           = "COPY OPERATION from General to Special for $NodeMgmtCname"
                  DestinationPath          = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 1-Special\$NodeMgmtCname\${Windows Server Image Index}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                  SourcePath               = $SourceFile.FullName
                  Force                    = $false
                  Type                     = 'File'
                  Credential               = $Credential
                  Ensure                   = 'Present'
                  PsDscRunAsCredential     = $PsDscRunAsCredential
                  'Prepare VHDX 1-Special' = $(
                    #region |  |
                    $VhdFile = [System.IO.FileInfo](
                      -join @(
                        "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 1-Special\"
                        "$NodeMgmtCname\"
                        "${Windows Server Image Index}\"
                        "$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                      )
                    )
                    #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                    $Target = "${DSC Authoring Station Mgmt Cname} 544"
                    $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                    $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                    #endregion
                    #endregion
                    @{ # VhdFile | How to write an object of type DSC_FileDirectory[] into the environmental data?! |
                      Resource_Title                  = "Prepare 1-Special VHDX File for $NodeMgmtCname"
                      VhdPath                         = $VhdFile.FullName
                      CheckSum                        = 'ModifiedDate' # 'SHA-256'
                      PsDscRunAsCredential            = $PsDscRunAsCredential
                      'VHDX 2-Unique__Copy Operation' = $(
                        #region |  |
                        $SourceFile = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 1-Special\$NodeMgmtCname\${Windows Server Image Index}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                        #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                        $Target = "${DSC Authoring Station Mgmt Cname} 544"
                        $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                        $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                        $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                        $Credential = [PSCredential]::New($un,$pw)

                        $Target = "${DSC Authoring Station Mgmt Cname} 544"
                        $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                        $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                        $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                        $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                        #endregion
                        #endregion
                        @{ # File |
                          Resource_Title          = "COPY OPERATION from Special to Unique for $NodeMgmtCname"
                          DestinationPath         = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Windows Server Image Index}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                          SourcePath              = $SourceFile.FullName
                          Force                   = $false
                          Type                    = 'File'
                          Credential              = $Credential
                          Ensure                  = 'Present'
                          PsDscRunAsCredential    = $PsDscRunAsCredential
                          'Prepare VHDX 2-Unique' = $(
                            #region |  |
                            $VhdFile = [System.IO.FileInfo](
                              -join @(
                                "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\"
                                "$NodeMgmtCname\"
                                "${Windows Server Image Index}\"
                                "$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                              )
                            )
                            #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                            $Target = "${DSC Authoring Station Mgmt Cname} 544"
                            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                            #endregion
                            #endregion
                            @{ # VhdFile |
                              Resource_Title                                      = "Prepare 2-Unique VHDX File for $NodeMgmtCname"
                              VhdPath                                             = $VhdFile.FullName
                              CheckSum                                            = 'ModifiedDate' # 'SHA-256'
                              PsDscRunAsCredential                                = $PsDscRunAsCredential
                              'VHDX Virtual Hard Disks directory__Copy Operation' = $(
                                #region |  |
                                $SourceFile = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Windows Server Image Index}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                                #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                                $Target = "${DSC Authoring Station Mgmt Cname} 544"
                                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                                $Credential = [PSCredential]::New($un,$pw)

                                $Target = "${DSC Authoring Station Mgmt Cname} 544"
                                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                                #endregion
                                #endregion
                                @{ # File |
                                  Resource_Title       = "COPY OPERATION from Unique to Virtual Hard Disks directory for $NodeMgmtCname"
                                  DestinationPath      = "${env:VHD Folder Path}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
                                  SourcePath           = $SourceFile.FullName
                                  Force                = $false
                                  Type                 = 'File'
                                  Credential           = $Credential
                                  Ensure               = 'Present'
                                  PsDscRunAsCredential = $PsDscRunAsCredential
                                }
                              )
                            }
                          )
                        }
                      )
                    }
                  )
                }
              )
            }
          )
          'System Disk' = $(
            #region |  |
            [QuickMgmtCnameConversion]::VM($NodeMgmtCname) -match '^(?<Ordinal>\d\d\.\d\d)\s(?<Colloquial>.+)$' | Out-Null
            $VmOrdinal = $Matches['Ordinal']
            $VmColloquial = $Matches['Colloquial']
            ${System Disk File} = [System.IO.FileInfo]"${env:VHD Folder Path}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"
            #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title       = "System Disk-Copy from \Hyper-V Prep\VHDX 2-Unique\ into VHDs Directory $NodeMgmtCname"
              DestinationPath      = ${System Disk File}.FullName
              SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Windows Server Image Index}\$(${System Disk File}.Name)"
              Type                 = 'File'
              Force                = $false
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          #region | Supplied to "Non-System .vhdx File-System Objects with System account.ps1" on unclustered Hyper-V Host |
          'OS-level non-system disks' = $(
            #region |  |
            [QuickMgmtCnameConversion]::VM($NodeMgmtCname) -match '^(?<Ordinal>\d\d\.\d\d)\s(?<Colloquial>.+)$' | Out-Null
            $VmOrdinal = $Matches['Ordinal']
            $DiskIdType = 'UniqueId'
            # SSVD = Storage Spaces Virtual Disk

            #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New($un,$pw)

            $Target = "${DSC Authoring Station Mgmt Cname} 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $(${Controller Index} = '0'; ${Location Index} = 57; ${Storage Resiliency Reference} = [StorageResiliencyReference]::DSC;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '0'; ${Location Index} = 4;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '1'; ${Location Index} = 8;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '2'; ${Location Index} = 12;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '3'; ${Location Index} = 16;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '0'; ${Location Index} = 20;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '1'; ${Location Index} = 24;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '2'; ${Location Index} = 28;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '3'; ${Location Index} = 32;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '0'; ${Location Index} = 36;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '1'; ${Location Index} = 40;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '2'; ${Location Index} = 44;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '3'; ${Location Index} = 48;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '0'; ${Location Index} = 52;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '1'; ${Location Index} = 56;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '2'; ${Location Index} = 60;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              $(${Controller Index} = '3'; ${Location Index} = 0;
                #region | |
                ${Location Index Padded} = (${Location Index}).ToString('00')
                ${Vhdx File BaseName} = "$($VmOrdinal) Ctrl ${Controller Index} Loc ${Location Index Padded}"
                ${Storage Resiliency Reference} = [StorageResiliencyReference]::SSVD
                #endregion
                @{
                  'Storage Resiliency Reference' = ${Storage Resiliency Reference}
                  VirtualHardDisk = $(
                    @{
                      Resource_Title       = $NodeMgmtCname + ' ' + ${Vhdx File BaseName}
                      FilePath             = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      DiskFormat           = 'vhdx'
                      DiskSize             = 256GB
                      DiskType             = 'Dynamic'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Text File with UniqueId' = $(
                    @{
                      Resource_Title       = "UniqueId for ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "$env:Statics\VHDs\$NodeMgmtCname\${Vhdx File BaseName}.txt"
                      Type                 = 'File'
                      Attributes           = @('ReadOnly')
                      Contents             = "Value for UniqueId resolved in structural data"
                      Checksum             = 'SHA-256'
                      Force                = $false
                      MatchSource          = $false
                      Recurse              = $false
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'VHDX File' = $(
                    @{
                      Resource_Title       = "VHDX File ${Vhdx File BaseName} on $NodeMgmtCname"
                      DestinationPath      = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      SourcePath           = "$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique\$NodeMgmtCname\${Vhdx File BaseName}.vhdx"
                      Type                 = 'File'
                      Attributes           = @()
                      Credential           = $Credential
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  VMHardDiskDrive = $(
                    @{
                      Resource_Title       = "${Vhdx File BaseName} on $NodeMgmtCname"
                      Path                 = "${env:VHD Folder Path}\${Vhdx File BaseName}.vhdx"
                      VMName               = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                      ControllerNumber     = ${Controller Index}
                      ControllerLocation   = [System.Int32]${Location Index Padded}
                      ControllerType       = 'SCSI'
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
            )
          )
          #endregion
          'Hyper-V Virtual Machine' = $(${Virtual Switch Name} = 'MonoVLAN vSwitch'; [System.UInt16]${Memory Divisor} = 8; $vCpuQty = 4; $StartupMemoryScale = 1.00; 
            #region |  |
            [QuickMgmtCnameConversion]::VM($NodeMgmtCname) -match '^(?<Ordinal>\d\d\.\d\d)\s(?<Colloquial>.+)$' | Out-Null
            $VmOrdinal = $Matches['Ordinal']
            $VmColloquial = $Matches['Colloquial']
            ${System Disk File} = [System.IO.FileInfo]"${env:VHD Folder Path}\$VmOrdinal Ctrl 0 Loc 00~$VmColloquial.vhdx"

            # Default quantity of RAM assigned to the VM is 1/${Memory Divisor} total physical RAM, so install the maximum amount on your Hyper-V hosts!
            ${Total Memory Capacity on Hyper-V Host as Double} = Get-CimInstance -ClassName 'Win32_PhysicalMemory' | Select-Object -ExpandProperty 'Capacity' | Measure-Object -Sum | Select-Object -ExpandProperty 'Sum'
            ${Total Memory Capacity on Hyper-V Host as UInt64} = [System.UInt64]${Total Memory Capacity on Hyper-V Host as Double}
            $MaximumMemory = 2.0 * (1MB * [System.Math]::Round((${Total Memory Capacity on Hyper-V Host as UInt64}/(${Memory Divisor} * 1024 * 1024)),0))
            $StartupMemory = [System.Math]::Round($StartupMemoryScale * $MaximumMemory,0)

            #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
            $Target = ${DSC Authoring Station Mgmt Cname} + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title              = "Hyper-V Virtual Machine $NodeMgmtCname"
              Name                        = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
              VhdPath                     = ${System Disk File}.FullName
              State                       = 'Running'
              AutomaticCheckpointsEnabled = $false
              EnableGuestService          = $true
              Generation                  = 2
              #MACAddress                 = Leave omitted. Original vNIC gets deleted in our workflow. 
              MaximumMemory               = $MaximumMemory
              MinimumMemory               = 256MB
              StartupMemory               = $StartupMemory
              Notes                       = [QuickMgmtCnameConversion]::VMNotes($NodeMgmtCname)
              Path                        = ${env:VM Folder Path}
              ProcessorCount              = $vCpuQty
              RestartIfNeeded             = $true
              WaitForIP                   = $false
              SecureBoot                  = $true
              SwitchName                  = ${Virtual Switch Name}
              Ensure                      = 'Present'
              PsDscRunAsCredential        = $PsDscRunAsCredential
            }
          )
          'vCPU in Virtual Machine' = $(
            #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
            $Target = ${DSC Authoring Station Mgmt Cname} + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            @{
              Resource_Title                               = "vCPU $NodeMgmtCname"
              VMName                                       = [QuickMgmtCnameConversion]::VM($NodeMgmtCname) 
              CompatibilityForMigrationEnabled             = $false
              CompatibilityForOlderOperatingSystemsEnabled = $false
              EnableHostResourceProtection                 = $false
              ExposeVirtualizationExtensions               = $false
              HwThreadCountPerCore                         = 1
              Maximum                                      = 100
              MaximumCountPerNumaNode                      = 24
              MaximumCountPerNumaSocket                    = 1
              RelativeWeight                               = 100
              Reserve                                      = 0
              ResourcePoolName                             = 'Primordial'
              RestartIfNeeded                              = $true
              PsDscRunAsCredential                         = $PsDscRunAsCredential
            }
          )
          'Hyper-V Virtual Network Adapter Definitions' = $(
            if ($true) {
              ${Adapters Config on Config Target Node VM} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq $NodeMgmtCname
              }).'Network Refined v2'.'Adapters Config'

              if ($true) {
                #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                $Target = ${DSC Authoring Station Mgmt Cname} + ' ' + 544
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                ${Hyper-V Virtual Network Adapter Definitions on Instance} = foreach (${Adapter Config on Config Target Node VM} in ${Adapters Config on Config Target Node VM}) {
                  #region |  |
                  ${Title of Connected VLAN} = ${Adapter Config on Config Target Node VM}.'VLAN Title'
                  ${vlanid in Base10 without leading Zeroes} = [System.Int32]${Adapter Config on Config Target Node VM}.'VLAN ID-Base10'
                  ${Layer 2 Address} = ${Adapter Config on Config Target Node VM}.'MAC Address Raw'
                  ${Address Info on IPv4 Net IP Interface} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static or Dynamic IP Address of IPv4 Interface'
                  ${State of DHCPv4 Client on Net IP Interface} = ${Address Info on IPv4 Net IP Interface}.Dhcp
                  ${Layer 3 Address of IPv4 Net IP Interface-DDN} = ${Address Info on IPv4 Net IP Interface}.IPAddress -replace '/22',''
                  ${Layer 3 Address of IPv4 Default Gateway-DDN} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of Default Gateway on Static IPv4 Interface'.Address
                  if (${Layer 3 Address of IPv4 Net IP Interface-DDN}.Length -ne 0) {
                    ${32-bit Subnet Mask-DDN} = Get-NetworkSummary ${Address Info on IPv4 Net IP Interface}.IPAddress -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'Mask' | Select-Object -ExpandProperty 'IPAddressToString'
                  }
                  ${Destination IPv4 Address for DNS queries emitted from this Net IP Interface-DDN} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of DNS Server on Static IPv4 Interface'.Address

                  ${Layer 3 IPv4 Address File Path} = ${Address Info on IPv4 Net IP Interface}.IPAddressFilePath
                  ${Layer 3 IPv4 Address File} = [System.IO.FileInfo]${Layer 3 IPv4 Address File Path}
                  ${Layer 3 IPv4 Address File}.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<NetAdapter_Index>[0-9a-z])$' | Out-Null
                  $NetAdapter_Index = [System.Char]$Matches['NetAdapter_Index']

                  ${ID to Distinguish VMNetworkAdapter} = ${Adapter Config on Config Target Node VM}.'Net Adapter Name'.Resource_Title
                  ${Name of VMNetworkAdapter} = ${Adapter Config on Config Target Node VM}.'Net Adapter Name'.NewName
                  ${Connected vSwitch Name} = ${Adapter Config on Config Target Node VM}.'Connected vSwitch Name'
                  ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound} = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                  #endregion
                  ${Environmental Data Consumed by an Instance of the VMNetworkAdapter DSC Resource provided by HyperVDsc} = $(
                    switch (${State of DHCPv4 Client on Net IP Interface}) {
                      'Enabled' {
                        $Resource_Title = "VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                        @{
                          Resource_Title       = $Resource_Title
                          Id                   = ${ID to Distinguish VMNetworkAdapter}
                          Name                 = ${Name of VMNetworkAdapter}
                          SwitchName           = ${Connected vSwitch Name}
                          VMName               = ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                          MacAddress           = ${Layer 2 Address}
                          VlanId               = ${vlanid in Base10 without leading Zeroes}
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      }
                      'Disabled' {
                        $Resource_Title = "VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                        @{
                          Resource_Title       = $Resource_Title
                          Id                   = ${ID to Distinguish VMNetworkAdapter}
                          Name                 = ${Name of VMNetworkAdapter}
                          SwitchName           = ${Connected vSwitch Name}
                          VMName               = ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                          MacAddress           = ${Layer 2 Address}
                          NetworkSetting       = $(
                            @{
                              Subnet         = ${32-bit Subnet Mask-DDN}
                              DefaultGateway = ${Layer 3 Address of IPv4 Default Gateway-DDN}
                              DnsServer      = ${Destination IPv4 Address for DNS queries emitted from this Net IP Interface-DDN}
                              IpAddress      = ${Layer 3 Address of IPv4 Net IP Interface-DDN}
                            }
                          )
                          VlanId               = ${vlanid in Base10 without leading Zeroes}
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      }
                    }
                  )
                  ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterSettings DSC Resource provided by cHyper-V} = $(
                    $Resource_Title = "Settings for VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                    @{
                      Resource_Title             =   $Resource_Title
                      Id                         =   ${ID to Distinguish VMNetworkAdapter}
                      Name                       =   ${Name of VMNetworkAdapter}
                      SwitchName                 =   ${Connected vSwitch Name}
                      VMName                     =   ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                      AllowTeaming               =   'Off'
                      DeviceNaming               =   'On' # NetAdapterRename will handle os-level renaming
                      DhcpGuard                  =   'On'
                      IeeePriorityTag            =   'On'
                      MacAddressSpoofing         =   'Off'
                      #MaximumBandwidth          =   ""
                      #MinimumBandwidthAbsolute  =   ""
                      #MinimumBandwidthWeight    =   ""
                      PortMirroring              =   'None'
                      RouterGuard                =   'On'
                      #VmqWeight                 =   ""
                      PsDscRunAsCredential       =   $PsDscRunAsCredential
                    }
                  )
                  ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterVlan DSC Resource provided by cHyper-V} = $(
                    $Resource_Title = "Settings for VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                    @{
                      Resource_Title       = $Resource_Title
                      Id                   = ${ID to Distinguish VMNetworkAdapter}
                      Name                 = ${Name of VMNetworkAdapter}
                      VMName               = ${Connected vSwitch Name}
                      AdapterMode          = 'Access'
                      AllowedVlanIdList    = ""
                      NativeVlanId         = ""
                      PrimaryVlanId        = ""
                      SecondaryVlanId      = ""
                      SecondaryVlanIdList  = ""
                      VlanId               = ${vlanid in Base10 without leading Zeroes}
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  @{
                    'State of DHCPv4 Client on Net IP Interface' = ${State of DHCPv4 Client on Net IP Interface}
                    VMNetworkAdapter                             = ${Environmental Data Consumed by an Instance of the VMNetworkAdapter DSC Resource provided by HyperVDsc}
                    cVMNetworkAdapterSettings                    = ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterSettings DSC Resource provided by cHyper-V}
                    cVMNetworkAdapterVlan                        = ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterVlan DSC Resource provided by cHyper-V}
                  }
                }

                foreach (${Hyper-V Virtual Network Adapter Definition} in ${Hyper-V Virtual Network Adapter Definitions on Instance}) {
                  @{
                    'State of DHCPv4 Client on Net IP Interface' = ${Hyper-V Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
                    VMNetworkAdapter                             = ${Hyper-V Virtual Network Adapter Definition}.VMNetworkAdapter
                    cVMNetworkAdapterSettings                    = ${Hyper-V Virtual Network Adapter Definition}.cVMNetworkAdapterSettings
                    cVMNetworkAdapterVlan                        = ${Hyper-V Virtual Network Adapter Definition}.cVMNetworkAdapterVlan
                  }
                }
              }
            }
          )
          #endregion
          #region | Node-specific Environment Data for unattend.xml/autounattend.xml file |
          'Abstract Structures of Storage Spaces Virtual Disks' = $(
            #region |  |
            $ResiliencySettingName   = 'Parity'
            $StoragePoolFriendlyName = 'Storage Pool'
            $ProvisioningType        = 'Thin'
            $Size                    = 128GB
            #endregion
            @(
              $($FriendlyName = [StoragePoolVirtualDiskFriendlyName]::Helium; ${Volume Label} = 'DSC Alpha';
                @{
                  FriendlyName            = $FriendlyName
                  ResiliencySettingName   = $ResiliencySettingName
                  StoragePoolFriendlyName = $StoragePoolFriendlyName
                  ProvisioningType        = $ProvisioningType
                  Size                    = $Size
                  'Volume Label'          = ${Volume Label}
                }
              )
              $($FriendlyName = [StoragePoolVirtualDiskFriendlyName]::Neon; ${Volume Label} = 'DSC v1.1';
                @{
                  FriendlyName            = $FriendlyName
                  ResiliencySettingName   = $ResiliencySettingName
                  StoragePoolFriendlyName = $StoragePoolFriendlyName
                  ProvisioningType        = $ProvisioningType
                  Size                    = $Size
                  'Volume Label'          = ${Volume Label}
                }
              )
              $($FriendlyName = [StoragePoolVirtualDiskFriendlyName]::Argon; ${Volume Label} = 'Apps-00';
                @{
                  FriendlyName            = $FriendlyName
                  ResiliencySettingName   = $ResiliencySettingName
                  StoragePoolFriendlyName = $StoragePoolFriendlyName
                  ProvisioningType        = $ProvisioningType
                  Size                    = $Size
                  'Volume Label'          = ${Volume Label}
                }
              )
              $($FriendlyName = [StoragePoolVirtualDiskFriendlyName]::Krypton; ${Volume Label} = 'Cold Backup';
                @{
                  FriendlyName            = $FriendlyName
                  ResiliencySettingName   = $ResiliencySettingName
                  StoragePoolFriendlyName = $StoragePoolFriendlyName
                  ProvisioningType        = $ProvisioningType
                  Size                    = $Size
                  'Volume Label'          = ${Volume Label}
                }
              )
            )
          )
          #endregion
          #region | "Firewall-Allow Inbound HTTPS-secured WinRM with System account.ps1" |
          'Firewall-Allow Inbound HTTPS-secured WinRM' = $(
            #region |  |
            $Name = 'Windows Remote Management (HTTPS-In)'
            $DisplayName = 'Windows Remote Management (HTTPS-In)'
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              Resource_Title         = $Name -replace '[^a-z0-9- _\.]','\'
              Name                   = $Name
              DisplayName            = $DisplayName
              Group                  = 'Windows Remote Management'
              Description            = "Local inbound rule for WinRM via WS-Man (TCP 5986) that demonstrates an HTTPS-secured PowerShell Remoting connection into $NodeMgmtCname."
              Enabled                = 'True'
              Action                 = 'Allow'
              Direction              = 'Inbound'
              Protocol               = 'TCP'
              LocalPort              = ('5986')
              # Service              = 'WinRM'
              RemoteAddress          = ('Any')
              # Authentication       = 'Required' # 'NoEncap','NotRequired'
              # Encryption           = 'Required' # 'Dynamic','NotRequired','Required'
              Profile                = ('Domain','Private','Public')
              # DynamicTransport     = [System.String]{ Any | ProximityApps | ProximitySharing | WifiDirectDevices | WifiDirectDisplay | WifiDirectPrinting }
              # EdgeTraversalPolicy  = [System.String]{ Allow | Block | DeferToApp | DeferToUser }
              # IcmpType             = [System.String[]]
              # InterfaceAlias       = [System.String[]]
              # InterfaceType        = [System.String]{ Any | RemoteAccess | Wired | Wireless }
              # LocalAddress         = [System.String[]]
              # LocalOnlyMapping     = [System.Boolean]
              # LocalUser            = [System.String]
              # LooseSourceMapping   = [System.Boolean]
              # OverrideBlockRules   = [System.Boolean]
              # Owner                = [System.String]
              # Package              = [System.String]
              # Platform             = [System.String[]]
              # Program              = [System.String]
              # RemoteMachine        = [System.String]
              # RemotePort           = [System.String[]]
              # RemoteUser           = [System.String]
              Ensure                 = 'Present'
              PsDscRunAsCredential   = $PsDscRunAsCredential
            }
          )
          #endregion
          #region | "Permissions Entries of WMI Namespaces on Remote Machines with System account.ps1" |
          'WMI Namespace Access Right Set Collection' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @(
              $( # Remote Management Users-Read DSCproxy |
                @{
                  Resource_Title       = 'Remote Management Users-Read DSCproxy'
                  AccountName          = '.\Remote Management Users'
                  <#
                    ACL = @(
                      cim_acl {
                        AceFlags = 'NameSpaceOnly'          # ChildOnly # WithChild
                        Allow    = $true
                        right    = 'Enable','MethodExecute','ProviderWrite','RemoteAccess' # 'FullWrite','PartialWrite','Subscribe','Publish','ReadSecurity','WriteSecurity'
                      }
                    )
                  #>
                  NameSpace            = 'root\Microsoft\Windows\DesiredStateConfigurationProxy'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
            )
          )
          #endregion
          #region | "Update ComputerName with System account.ps1" "Reboot after ComputerName Update with System account.ps1" |
          '%ComputerName% Update' = $(
            $NodeComputerName = Get-Content -ErrorAction 'SilentlyContinue' -Path "$env:Statics\CNs\$NodeMgmtCname ComputerName.txt"
            #region |  |
            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $Credential = [PSCredential]::New(${User Name},$pw)

            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New(${User Name},$pw)
            #endregion
            @{
              Resource_Title       = "Update system $NodeMgmtCname with randomly generated ComputerName"
              Name                 = $NodeComputerName
              Description          = [QuickMgmtCnameConversion]::ComputerDescriptionBeforeDomainJoin($NodeMgmtCname)
              Credential           = $Credential
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          )
          'Reboot After Updating %ComputerName%' = $(
            #region |  |
            ${User Name} = $([QuickMgmtCnameConversion]::Un($NodeMgmtCname))
            $HT = @{Target = ${User Name}; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New(${User Name},$pw)
            #endregion
            @{
              Resource_Title              = "Hostname change on $NodeMgmtCname leads to Pending Reboot"
              Name                        = "PendingComputerRename"
              SkipPendingComputerRename   = $false
              SkipCcmClientSDK            = $false # Must be false for domain-join to prompt a reboot
              SkipComponentBasedServicing = $false
              SkipPendingFileRename       = $false
              SkipWindowsUpdate           = $false # do we want to skip reboots resulting from new Windows Updates?
              PsDscRunAsCredential        = $PsDscRunAsCredential
            }
          )
          #endregion

          #region | Space Saver (Temporary) |
          #region | "Pre-PKI Cert Imports with System account.ps1" and !"Accumulated System VHDX Cascades with System account.ps1" on Unclustered Hyper-V Host |
          'Import Pre-PKI Global Certificate Signer' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $FriendlyName = 'Pre-PKI Global Certificate Signer'
            ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\$FriendlyName.cer"
            $Resource_Title = $FriendlyName -replace '[^\w\d-\\ \.]','\\'

            ${Thumbprint File Path} = "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
            if (Test-Path -Path ${Thumbprint File Path}) {
              $Thumbprint = Get-Content -Path "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
              @{
                Resource_Title       = $Resource_Title
                Location             = 'LocalMachine'
                Store                = 'Root'
                Thumbprint           = $Thumbprint
                FriendlyName         = $FriendlyName
                Path                 = ${.cer File FullName}
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
            #endregion
          )
          'Import Pre-PKI Global Code Signer' = $(
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            $FriendlyName = 'Pre-PKI Global Code Signer'
            ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\$FriendlyName.cer"
            $Resource_Title = $FriendlyName -replace '[^\w\d-\\ \.]','\\'

            ${Thumbprint File Path} = "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
            if (Test-Path -Path ${Thumbprint File Path}) {
              $Thumbprint = Get-Content -Path "${env:Pre-PKI CertFSOs}\$FriendlyName.txt"
              @{
                Resource_Title       = $Resource_Title
                Location             = 'LocalMachine'
                Store                = 'My'
                Thumbprint           = $Thumbprint
                FriendlyName         = $FriendlyName
                Path                 = ${.cer File FullName}
                Ensure               = 'Present'
                PsDscRunAsCredential = $PsDscRunAsCredential
              }
            }
          )
          'Import Pre-PKI Server Authentication CER Files' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion

              ${Mgmt Cnames of Net IP Interfaces of ALL OTHER WinRM Remoting Targets} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -ne $NodeMgmtCname
              }).NodeMgmtCname

              foreach (${Mgmt Cname of Net IP Interface of other WinRM Remoting Target} in ${Mgmt Cnames of Net IP Interfaces of ALL OTHER WinRM Remoting Targets}) {
                #region |  |
                ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX} = $ConfigurationData.AllNodes.Where({
                  $_.NodeMgmtCname -eq ${Mgmt Cname of Net IP Interface of other WinRM Remoting Target}
                }).'PFX File of pre-PKI Server Authentication cert for Mutual Authentication'
                # We want to use the 'PFX File of pre-PKI Server Authentication cert for Mutual Authentication' key-value pair because 
                # no other key-value pair provides the thumbprint for the Server Authentication certs being imported. 
                #endregion
                if ($null -ne ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}) {
                  #region |  |
                  $Resource_Title_Precursor = -join $(
                    "Import on $NodeMgmtCname the cert allowing"
                    [System.Char]32
                    ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.Resource_Title
                  )
                  $Resource_Title = $Resource_Title_Precursor -replace '[^\w\d-\\ \.]','\\'
                  ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target} = ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.Thumbprint
                  #\\#Write-Host -Object "`${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target} = ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target}"
                  ${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target} = ${X.509v3 pre-PKI Server Authentication Certificate Info from PFX}.FriendlyName
                  ${.cer File FullName} = "${env:Pre-PKI CertFSOs}\${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target}.cer"
                  #endregion
                  @{
                    Resource_Title       = $Resource_Title
                    Location             = 'LocalMachine'
                    Store                = 'My'
                    Thumbprint           = ${Thumbprint of pre-PKI Server Auth Cert Issued by Remoting Target}
                    FriendlyName         = ${FriendlyName of pre-PKI Server Auth Cert Issued by Remoting Target}
                    Path                 = ${.cer File FullName}
                    Ensure               = 'Present'
                    PsDscRunAsCredential = $PsDscRunAsCredential
                  }
                }
              }
            }
          )
          'Import Pre-PKI Client Authentication CER Files' = $(
            if ($null -ne $ConfigurationData) {
              #region | Credentials |
              $Target = "$NodeMgmtCname 544"
              $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
              $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
              $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
              $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
              #endregion
              # We want to use the 'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' key-value pair because 
              # no other key-value pair provides the thumbprint for the Client Authentication certs being imported. 
              ${Information for Client Authentication CER Files Undergoing Import} = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq $NodeMgmtCname
              }).'PFX File Collection of pre-PKI Client Authentication certs for Mutual Authentication' # <----- Yes, this is correct!
              if ($null -ne ${Information for Client Authentication CER Files Undergoing Import}) {
                foreach (${Information for Client Authentication CER File Undergoing Import} in ${Information for Client Authentication CER Files Undergoing Import}) {
                  #${Information for Client Authentication CER File Undergoing Import}.Resource_Title -match '^(?<Ignore>.+)\s(?<Three_Digit_Code>\d{3})$' > $null
                  ${Information for Client Authentication CER File Undergoing Import}.FriendlyName -match "^(?<Ignore_These_Characters>Local Account) $([System.Char]39)(?<Domain_NetBIOS_Name_OR_Cname_of_Config_Target_Mgmt_Interface>[0-9a-z-]+) (?<Three_Digit_Code>\d{3})$([System.Char]39)$([System.Char]36)" | Out-Null
                  #   "Local Account $([System.Char]39)$AD_NetBIOS ${Pseudo Primary Group ID}$([System.Char]39)"
                  $Resource_Title_Precursor = -join $(
                    "Import Client Authentication cert corresponding to"
                    [System.Char]32
                    "Local Account $([QuickMgmtCnameConversion]::CN($NodeMgmtCname)) $($Matches['Three_Digit_Code'])"
                  )
                  $Resource_Title = $Resource_Title_Precursor -replace '[^\w\d-\\ \.]','\\'
                  $Thumbprint = ${Information for Client Authentication CER File Undergoing Import}.Thumbprint
                  $FriendlyName = ${Information for Client Authentication CER File Undergoing Import}.FriendlyName
                  ${.cer File FullName} = ${Information for Client Authentication CER File Undergoing Import}.Path -replace '\.pfx$','.cer'
                  if (Test-Path -Path ${.cer File FullName}) {
                    $Content = [System.Convert]::ToBase64String([System.IO.File]::ReadAllBytes(${.cer File FullName}))
                    @{
                      Resource_Title       = $Resource_Title
                      Location             = 'LocalMachine'
                      Store                = 'My'
                      Thumbprint           = $Thumbprint
                      FriendlyName         = $FriendlyName
                      Path                 = ${.cer File FullName}
                      Content              = $Content
                      Ensure               = 'Present'
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  }
                }
              }
            }
          )
          #endregion
          #endregion

          #region | !"Network Refined v2 with System account.ps1" |
          'Network Refined v2' = $(
            #region |  |
            #region | Credentials |
            $Target = "$NodeMgmtCname 544"
            $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $un = [QuickMgmtCnameConversion]::CN($NodeMgmtCname) + ' ' + 544
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion
            #endregion
            @{
              #region | OS Instance-level Network Items |
              'Cname of Net IP Interface for Managing the OS Instance' = $NodeMgmtCname
              'OS Instance' = $(
                @{
                  'Dns Client Global Setting' = $(
                    #region |  |
                    $SuffixSearchList = $(
                      ${Registered Organization}
                      "ad.${Registered Organization}"
                      'abc.def.xyz'
                      'fabrikam.com'
                      'fourthcoffee.com'
                    )
                    $Resource_Title = "DnsClientGlobalSetting on the $NodeMgmtCname OS Instance"
                    #endregion
                    @{
                      Resource_Title       = $Resource_Title
                      IsSingleInstance     = 'Yes'
                      DevolutionLevel      = 0
                      SuffixSearchList     = $SuffixSearchList
                      UseDevolution        = $true
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  'Hosts File Entry Collection' = $(
                    @(
                      $(
                        $HostName = 'NoHost0'
                        @{
                          Resource_Title       = "Hosts file entry for $HostName on $NodeMgmtCname"
                          HostName             = $HostName
                          IPAddress            = '192.168.11.10'
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      $(
                        $HostName = 'NoHost1'
                        @{
                          Resource_Title       = "Hosts file entry for $HostName on $NodeMgmtCname"
                          HostName             = $HostName
                          IPAddress            = '192.168.11.11'
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                    )
                  )
                  'Windows Internet Name Service' = $(
                    @{
                      Resource_Title       = "Legacy WINS Settings on $NodeMgmtCname"
                      IsSingleInstance     = 'Yes'
                      EnableDns            = $false # DISABLE using DNS for WINS name resolution
                      EnableLmHosts        = $false
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                }
              )
              #endregion
              #region | Network Adapters Config + IPv4/IPv6 Interface Settings |
              'Adapters Config' = $(
                @(
                  $(${VLAN Title} = 'Administrative Control'; ${Network Adapter Index} = '7'; ${Adapter Hardware Type} = [AdapterHardwareType]::Mc;
                    #region |  |
                    ${VLAN ID-Binary} = Get-Content -Path "$env:Statics\MaxIP\VLANs\${VLAN Title}.txt" -ErrorAction 'SilentlyContinue'
                    if ($null -ne ${VLAN ID-Binary}) {
                      ${VLAN ID-Base10} = [System.Convert]::ToInt32(${VLAN ID-Binary},2)
                      ${VLAN ID-Base10 Padded} = ${VLAN ID-Base10}.ToString('0000')
                    }
                    $InterfaceName = "${VLAN Title} ${Network Adapter Index} ${Adapter Hardware Type} Network Adapter"
                    ${MAC Address Raw} = $(
                      $HT = @{
                        Path             = "$env:Statics\MAC Address Space"
                        Recurse          = $true
                        File             = $true
                        ErrorAction      = 'SilentlyContinue'
                        PipelineVariable = 'Text File of MAC Address'
                      }
                      Get-ChildItem @HT | Where-Object -FilterScript {
                        ${Text File of MAC Address}.Name -eq "$NodeMgmtCname ${VLAN Title} ${Network Adapter Index}.txt"
                      } | Get-Content
                    )
                    ${MAC Address Hypenated} = $(
                      if ($null -ne ${MAC Address Raw}) {
                        $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
                          [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
                          [System.Void]$foreach.MoveNext()
                        }
                        [System.String]::Join('-',$ByteArray).ToUpper()
                      }
                    )
                    ${MAC Address Colons} = ${MAC Address Hypenated} -replace '-',':'

                    $DriverDescription    = 'Microsoft Hyper-V Network Adapter'
                    $InterfaceDescription = 'Microsoft Hyper-V Network Adapter'
                    $PhysicalMediaType    = 'Unspecified'

                    ${State of DHCP Client on IPv4 Interface}  = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.Dhcp]::Enabled
                    ${Connected vSwitch Name} = 'MonoVLAN vSwitch'
                    ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound} = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                    #endregion
                    @{
                      #region | Network Adapter |
                      #region |  |
                      'VLAN Title'             = ${VLAN Title}
                      'Network Adapter Index'  = ${Network Adapter Index}.ToLower()
                      'Adapter Hardware Type'  = ${Adapter Hardware Type}
                      'VLAN ID-Binary'         = ${VLAN ID-Binary}
                      'VLAN ID-Base10'         = ${VLAN ID-Base10}
                      DriverDescription        = $DriverDescription
                      PhysicalMediaType        = $PhysicalMediaType
                      'MAC Address Raw'        = ${MAC Address Raw}
                      'Connected vSwitch Name' = ${Connected vSwitch Name}
                      #endregion
                      'Net Adapter Name' = $(
                        #region |  |
                        $NewName = $InterfaceName
                        $Status = 'Up'
                        $Resource_Title = "$NewName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          NewName              = $NewName
                          MacAddress           = ${MAC Address Hypenated}
                          DriverDescription    = $DriverDescription
                          Status               = $Status
                          PhysicalMediaType    = $PhysicalMediaType
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Net Adapter State' = $(
                        #region |  |
                        $Name = $InterfaceName
                        $State = 'Enabled'
                        $Resource_Title = "Enable $Name Network Adapter on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          State                = $State
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Set of Advanced Properties for this Network Adapter' = $(
                        #region |  |
                        $NetworkAdapterName = $InterfaceName
                        # $NetworkAdapterName = ''
                        # Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Sort-Object -Property 'DisplayName' | Format-Table -AutoSize
                        # Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | Format-Table -AutoSize
                        # Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName -RegistryKeyword $RegistryKeyword | % 'DisplayName' | Set-Clipboard
                        # Get-NetAdapterAdvancedProperty -Name $NetworkAdapterName | Select-Object -Property 'DisplayName','DisplayValue','RegistryKeyword','RegistryValue' | Format-Table -AutoSize
                        #endregion
                        @(
                          $($RegistryKeyword = 'VlanID'; $RegistryValue = '0'; # <----- This has to be zero?
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # VLAN ID
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'NetworkAddress'; $RegistryValue = ${MAC Address Raw};
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Address
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPv4 Checksum Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv4)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv4'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload Version 2 (IPv4)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*LsoV2IPv6'; $RegistryValue = '0';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Large Send Offload Version 2 (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*TCPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # TCP Checksum Offload (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*IPsecOffloadV2'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # IPSec Offload
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*JumboPacket'; $RegistryValue = '9014';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Jumbo Packet
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*MaxRssProcessors'; $RegistryValue = '16';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Max Number of RSS Processors
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NetworkDirect'; $RegistryValue = '1'; # NetworkDirect is RDMA while Packet Direct is something else. 
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Network Direct (RDMA) | Also inspect the 'Remote Direct Memory Access' key-value pair for this Network Adapter |
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*NumRssQueues'; $RegistryValue = '16';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum Number of RSS Queues
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*PacketDirect'; $RegistryValue = '0'; # <----- Related to SDN/Network Virtualization/Network ATC... so just leave alone for now |
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Packet Direct
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RscIPv4'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Recv Segment Coalescing (IPv4)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RscIPv6'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Recv Segment Coalescing (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSS'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Side Scaling
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RssBaseProcNumber'; $RegistryValue = '0'; 
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # RSS Base Processor Number
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RssMaxProcNumber'; $RegistryValue = '63';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Maximum RSS Processor Number
                            @{
                              Resource_Title       = "Advanced property of $($InterfaceName -replace '[^a-z0-9- _\.]','\') on $NodeMgmtCname-Set value of property $($RegistryKeyword -replace '[^a-z0-9- _\.]','\') to $([System.String]$RegistryValue)"
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*RSSProfile'; $RegistryValue = '4'; 
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # RSS Profile
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv4'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv4)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = '*UDPChecksumOffloadIPv6'; $RegistryValue = '3';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # UDP Checksum Offload (IPv6)
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'ForwardingOptimization'; $RegistryValue = '1';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Forwarding Optimization
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'ReceiveBufferSize'; $RegistryValue = '8192';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Receive Buffer Size
                            @{
                              Resource_Title       = $Resource_Title
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($RegistryKeyword = 'SendBufferSize'; $RegistryValue = '1024';
                            $Resource_Title = "Advanced property of $InterfaceName on $NodeMgmtCname-Set value of property $RegistryKeyword to $RegistryValue" -replace '[^a-z0-9- _\.]','\'
                            # Send Buffer Size
                            @{
                              Resource_Title       = "Advanced property of $($InterfaceName -replace '[^a-z0-9- _\.]','\') on $NodeMgmtCname-Set value of property $($RegistryKeyword -replace '[^a-z0-9- _\.]','\') to $([System.String]$RegistryValue)"
                              NetworkAdapterName   = $NetworkAdapterName
                              RegistryKeyword      = $RegistryKeyword
                              RegistryValue        = $RegistryValue
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      'Binding States on this Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        <# A 'transport' or 'filter' on a network adapter has an associated 'binding state'. |
                          According to this document: 
                          start msedge.exe 'https://learn.microsoft.com/en-us/powershell/module/netadapter/set-netadapterbinding'
                          enabling or disabling a network adapter binding can automatically alter the Enabled/Disabled state of other network adapter bindings. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $AllBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding -AllBindings | Sort-Object 'ComponentId'
                          $AllBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID     Enabled
                          -----------                                     -----------     -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat         False
                          Nested Network Virtualization                   ms_l1vhlwf         True
                          Microsoft LLDP Protocol Driver                  ms_lldp            True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio          True
                          Client for Microsoft Networks                   ms_msclient        True
                          Microsoft NDIS Capture                          ms_ndiscap         True
                          NDIS Usermode I/O Protocol                      ms_ndisuio         True
                          NetBIOS Interface                               ms_netbios         True
                          WINS Client(TCP/IP) Protocol                    ms_netbt           True
                          QoS Packet Scheduler                            ms_pacer           True
                          Point to Point Protocol Over Ethernet           ms_pppoe           True
                          Microsoft RDMA - NDK                            ms_rdma_ndk        True
                          Link-Layer Topology Discovery Responder         ms_rspndr          True
                          File and Printer Sharing for Microsoft Networks ms_server          True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip           True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6          True
                          WFP Native MAC Layer LightWeight Filter         ms_wfplwf_lower    True
                          WFP 802.3 MAC Layer LightWeight Filter          ms_wfplwf_upper    True
                          Hyper-V Extensible Virtual Switch               vms_pp            False   <--- Prior to defining the External Hyper-V Switch & rebinding
                          the IP Interface from the mobo-connected network adapter to the abstraction-based network adapter. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                          $VisibleBindings = Get-NetAdapter -Name $InterfaceName | Get-NetAdapterBinding | Sort-Object 'ComponentId'
                          $VisibleBindings | Select-Object -Property 'DisplayName','ComponentID','Enabled' | Format-Table -AutoSize | clip.exe

                          DisplayName                                     ComponentID Enabled
                          -----------                                     ----------- -------
                          Microsoft Network Adapter Multiplexor Protocol  ms_implat     False
                          Nested Network Virtualization                   ms_l1vhlwf     True
                          Microsoft LLDP Protocol Driver                  ms_lldp        True
                          Link-Layer Topology Discovery Mapper I/O Driver ms_lltdio      True
                          Client for Microsoft Networks                   ms_msclient    True
                          QoS Packet Scheduler                            ms_pacer       True
                          Link-Layer Topology Discovery Responder         ms_rspndr      True
                          File and Printer Sharing for Microsoft Networks ms_server      True
                          Internet Protocol Version 4 (TCP/IPv4)          ms_tcpip       True
                          Internet Protocol Version 6 (TCP/IPv6)          ms_tcpip6      True
                          Hyper-V Extensible Virtual Switch               vms_pp        False   <--- Prior to defining the External Hyper-V Switch & rebinding
                          the IP Interface from the mobo-connected network adapter to the abstraction-based network adapter. 
                          #~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#~#
                        #>
                        #endregion
                        @( # Binding States of transports and filters on this 'Intel(R) Ethernet Connection (17) I219-LM' network adapter |
                          $($ComponentId = 'ms_implat'; $State = 'Disabled' # Microsoft Network Adapter Multiplexor Protocol |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lldp'; $State = 'Enabled' # Microsoft LLDP Protocol Driver | IEEE 802.1AB Link Layer Discovery Protocol. Supports Microsoft Data Center Networking (DCN) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_lltdio'; $State = 'Enabled' # Link-Layer Topology Discovery Mapper I/O Driver |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_msclient'; $State = 'Enabled' # Client for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_pacer'; $State = 'Enabled' # QoS Packet Scheduler |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_rspndr'; $State = 'Enabled' # Link-Layer Topology Discovery Responder |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_server'; $State = 'Enabled' # File and Printer Sharing for Microsoft Networks |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip'; $State = 'Enabled' # Internet Protocol Version 4 (TCP/IPv4) |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                          $($ComponentId = 'ms_tcpip6'; $State = 'Enabled' # Internet Protocol Version 6 (TCP/IPv6) | Do not disable IPv6 on the network adapter |
                            $Resource_Title = "Binding for $InterfaceName on $NodeMgmtCname-Ensure that network adapter component $ComponentID is $State" -replace '[^a-z0-9- _\.]','\'
                            @{
                              Resource_Title       = $Resource_Title
                              ComponentId          = $ComponentId
                              InterfaceAlias       = $InterfaceAlias
                              State                = $State
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }
                          )
                        )
                      )
                      '_Firewall Rule Set' = $(@(@{}))
                      '_Firewall Profile Set' = $(@(@{}))
                      'Remote Direct Memory Access' = $( # Also inspect the 'Network Direct (RDMA)' Advanced Property on the Network Adapter |
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRdma -Name $Name | Format-List
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRdma -Name $_ -IncludeHidden}
                        $Resource_Title = "RDMA for interface $Name on $NodeMgmtCname"
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                          DriverDescription    = $DriverDescription
                        }
                      )
                      'Receive Side Scaling' = $(
                        #region |  |
                        $Name  = $InterfaceName
                        # Get-NetAdapterRss -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRss -Name $_ -IncludeHidden}
                        $Resource_Title = "RSS for interface $Name on $NodeMgmtCname"
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Enabled              = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Receive Segment Coalescing' = $( # Also see the Rsc Advanced Properties on the Network Adapter | 
                        #region |  |
                        $Name = $InterfaceName
                        # Get-NetAdapterRsc -Name $Name
                        # Get-NetAdapter | % 'Name' | % {Get-NetAdapterRsc -Name $_ -IncludeHidden | Format-Table -AutoSize}
                        $Resource_Title = "RSC for IPv4 and IPv6 on $Name $NodeMgmtCname"
                        #endregion
                        @{
                          Resource_Title       = $Resource_Title
                          Name                 = $Name
                          Protocol             = 'All'
                          State                = $true
                          PsDscRunAsCredential = $PsDscRunAsCredential
                          DriverDescription    = $DriverDescription
                        }
                      )
                      'Disable NetBIOS on Network Adapter?' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        #endregion
                        @{
                          Resource_Title       = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname"
                          InterfaceAlias       = $InterfaceAlias
                          Address              = "Exclude to remove all WINS servers"
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      'Disable WINS Client on Network Adapter' = $(
                        #region |  |
                        $InterfaceAlias = $InterfaceName
                        #endregion
                        @{
                          Resource_Title       = "Eliminate WinsServerAddress for $InterfaceAlias on $NodeMgmtCname"
                          InterfaceAlias       = $InterfaceAlias
                          Address              = "Exclude to remove all WINS servers"
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv4 Interface on the Network Adapter |
                      'All Settings on the IPv4 Interface bound to this Network Adapter' = $(
                        #region |  |
                        $AddressFamily = [Microsoft.PowerShell.Cmdletization.GeneratedTypes.NetIPInterface.AddressFamily]::IPv4
                        $InterfaceAlias = $InterfaceName # The 'InterfaceName' attribute of a Network Adapter is the 'InterfaceAlias' of the Net IP Interface

                        $IPAddressFilePath = "$env:Statics\MaxIP\IPv4\${VLAN Title} ${VLAN ID-Base10 Padded}\$NodeMgmtCname ${Network Adapter Index}.txt"
                        $IsIPAddressFilePresent = Test-Path -Path $IPAddressFilePath
                        if ($IsIPAddressFilePresent) {
                          ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                          ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                        }
                        #endregion
                        @{
                          'Consumed by DHCP Server' = $(
                            #region |  |
                            ${Name of DHCP Reservation} = "$NodeMgmtCname ${Network Adapter Index} ${Adapter Hardware Type} within ${VLAN Title}"
                            $Resource_Title = "DHCP Reservation Titled ${Name of DHCP Reservation}"  -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            if ($IsIPAddressFilePresent) {
                              ${IPAddress No CIDR} = Get-Content -Path $IPAddressFilePath | ConvertTo-DottedDecimalIP | Select-Object -ExpandProperty 'IPAddressToString'
                              ${IPAddress + CIDR} = ${IPAddress No CIDR} + '/' + '22'
                              $ScopeId = Get-NetworkSummary -IPAddress ${IPAddress + CIDR} | Select-Object -ExpandProperty 'NetworkAddress' | Select-Object -ExpandProperty 'IPAddressToString'
                              @{
                                'Reservation' = $(
                                  @{
                                    Resource_Title   = $Resource_Title
                                    IPAddress        = ${IPAddress No CIDR}
                                    ScopeID          = $ScopeID
                                    ClientMACAddress = ${MAC Address Hypenated}
                                    AddressFamily    = $AddressFamily
                                    Name             = ${Name of DHCP Reservation}
                                    Ensure           = 'Present'
                                  }
                                )
                                'Net IP Interface-level Options' = $(
                                  @{
                                    'Option 001' = $()
                                    'Option 003' = $()
                                    'Option 006' = $()
                                    'Option 015' = $()
                                  }
                                )
                              }
                            }
                          )
                          'DNS Resource Record Precursor for Net IP Interface' = $()
                          'State of DHCP Client on IPv4 Interface' = ${State of DHCP Client on IPv4 Interface}
                          'IPv4 Interface on Network Adapter' = $()
                          'Static or Dynamic IP Address of IPv4 Interface' = $(
                            #region |  |
                            # Get-NetIPAddress -AddressFamily $AddressFamily -InterfaceAlias $InterfaceAlias
                            $Resource_Title = "$AddressFamily Address with alias $InterfaceAlias on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              AddressFamily        = $AddressFamily
                              InterfaceAlias       = $InterfaceAlias
                              IPAddress            = ${IPAddress + CIDR}
                              KeepExistingAddress  = $false
                              PsDscRunAsCredential = $PsDscRunAsCredential
                              # While the below key-value pairs are *NOT* properties on the 'IPAddress' DSC Resource,
                              # they're used in other areas of this Environment Data file. 
                              Dhcp                 = ${State of DHCP Client on IPv4 Interface}
                              IPAddressFilePath    = $IPAddressFilePath
                            }
                          )
                        }
                      )
                      #endregion
                      #region | Collections of Settings for the IPv6 Interface on the Network Adapter |
                      'All Settings on the IPv6 Interface bound to this Network Adapter' = $()
                      #endregion
                      #region | Synthetic |
                      'Synthetic Network Hardware Hashtable' = $(
                        #region |  |
                        #region | Credentials | NOTE: This key-value pair is referenced by the structural data that configures the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                        $Target = ${DSC Authoring Station Mgmt Cname} + ' ' + 544
                        $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                        $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                        $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                        $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                        #endregion
                        #endregion
                        @{
                          'State of DHCP Client on IPv4 Interface' = $(${State of DHCP Client on IPv4 Interface})
                          'Virtual Machine Network Adapter'        = $(
                            #region |  |
                            $Resource_Title = "VMNetworkAdapter ${Network Adapter Index} connected to ${VLAN Title} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                            ${ID to Distinguish VMNetworkAdapter} = "$InterfaceName on $NodeMgmtCname" -replace '[^a-z0-9- _\.]','\'
                            ${Name of VMNetworkAdapter} = $InterfaceName
                            ${Layer 2 Address} = ${MAC Address Raw}





                            #          ${Address Info on IPv4 Net IP Interface} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static or Dynamic IP Address of IPv4 Interface'
                            #          ${State of DHCPv4 Client on Net IP Interface} = ${Address Info on IPv4 Net IP Interface}.Dhcp
                            #          ${Layer 3 Address of IPv4 Net IP Interface-DDN} = ${Address Info on IPv4 Net IP Interface}.IPAddress -replace '/22',''
                            #          ${Layer 3 Address of IPv4 Default Gateway-DDN} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of Default Gateway on Static IPv4 Interface'.Address
                            #          if (${Layer 3 Address of IPv4 Net IP Interface-DDN}.Length -ne 0) {
                            #            ${32-bit Subnet Mask-DDN} = Get-NetworkSummary ${Address Info on IPv4 Net IP Interface}.IPAddress -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'Mask' | Select-Object -ExpandProperty 'IPAddressToString'
                            #          }




                            #endregion
                            @{
                              Resource_Title       = $Resource_Title
                              Id                   = ${ID to Distinguish VMNetworkAdapter}
                              Name                 = ${Name of VMNetworkAdapter}
                              SwitchName           = ${Connected vSwitch Name}
                              VMName               = ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                              MacAddress           = ${Layer 2 Address}
                              NetworkSetting       = $(
                                @{
                                  Subnet         = ${32-bit Subnet Mask-DDN}
                                  DefaultGateway = ${Layer 3 Address of IPv4 Default Gateway-DDN}
                                  DnsServer      = ${Destination IPv4 Address for DNS queries emitted from this Net IP Interface-DDN}
                                  IpAddress      = ${Layer 3 Address of IPv4 Net IP Interface-DDN}
                                }
                              )
                              VlanId               = ${vlanid in Base10 without leading Zeroes}
                              Ensure               = 'Present'
                              PsDscRunAsCredential = $PsDscRunAsCredential
                            }






                          )
                          'Settings on VM Network Adapter'         = $()
                          'VLAN Connections for VMNetworkAdapter'  = $()

                        }
                      )
                      #endregion
                    }
                  )
                )
              )
              #endregion
            }
          )
          #endregion

        }
        Write-Host -Object "\____/ `$NodeMgmtCname = '$NodeMgmtCname'-FINISH" -NoNewLine; ${Onion4 FINISH} = [System.DateTime]::Now; ${Onion4 Timespan} = ${Onion4 FINISH} - ${Onion4 START}; Write-Host -Object "  $(${Onion4 Timespan}.TotalSeconds.ToString('n3'))s"
      )



      $( # Key-Value Pairs that apply to All Configuration Targets, unless already defined in the corresponding hashtable |
        <# Reference |
          start msedge.exe 'https://learn.microsoft.com/en-us/powershell/dsc/managing-nodes/metaconfig?view=dsc-1.1'
        #>
        @{
          NodeName                       = "*"
          PsDscAllowPlainTextPassword    = $false
          PSDscAllowDomainUser           = $false
          RefreshMode                    = 'Push'
          ConfigurationMode              = 'ApplyOnly' # 'ApplyOnly' 'ApplyAndMonitor' 'ApplyAndAutoCorrect' 'MonitorOnly'
          ActionAfterReboot              = 'StopConfiguration' # 'StopConfiguration' 'ContinueConfiguration' #
          AllowModuleOverwrite           = $true
          ConfigurationModeFrequencyMins = 15
          RebootNodeIfNeeded             = $true
          StatusRetentionTimeInDays      = 15
          DebugMode                      = @('None') # 'ForceModuleImport' # 'All' # 'ResourceScriptBreakAll' #
        }
      )
    )
  )
  #endregion
  #region | Non-Node Data |
  GCD = $( # GCD = General Configuration Data | Data not specific to any node and not important enough for a dedicated top-level key (AD/DHCP/DNS/etc.) in the ConfigurationData hashtable | Formerly known as 'NonNodeData' |
    #region |  |
    #endregion
    @{
      'DSC_CFG_ROOT Directory Tree Set' = $(
        $SelfRef = $(
          ${Partial Paths 0} = @(
            'DSC\MOFs\Pendings'                 # meta.mof & .mof files that eventually get renamed to MetaConfig.mof & Pending.mof for the bootstrap process during VM spin-up
            'DSC\MOFs\Tshoot'                   # Mainly for the development of our custom authored DSC Resources
          )
          ${Partial Paths 1} = $(
            ${Partial Path Epochs} = @(
              #'DSC\MOFs\Epoch A_Pre-Document Encryption'        # Commands prior to the support of secure strings in the .MOF files
              #'DSC\MOFs\Epoch A_Pre-Credential'                 # Commands prior to restoring the Credential Manager, and therefore also prior to executing the ${Define ConfigurationData Variable} scriptblock for the 1st time. 
              'DSC\MOFs\Epoch_A__PreDocument_Encryption'        # Packed into the autounattend.xml file for the primordial unclustered Hyper-V Host / DSC Authoring Station
              #'DSC\MOFs\Epoch B_IdDef Builds'                  # Define random values generated once per bare-metal deployment.
              'DSC\MOFs\Epoch_B__HvH_with_VMs'                  # C:\_AA\DSC\MOFs\Epoch_B__HvH_with_VMs\Wave_00
              #'DSC\MOFs\Epoch C_VHDX Builds'                   # Generate VHDX files of guest OS instances
              'DSC\MOFs\Epoch_C__Cert_Exch'                     # C:\_AA\DSC\MOFs\Epoch_C__Cert_Exch\Wave_00
              #'DSC\MOFs\Epoch D_Push'                          # Push Server Epoch
              #'DSC\MOFs\Epoch E_Pull'                          # Pull Server Epoch
            )
            ${Mof Wave Dir Names} = [System.String[]]@(
              0..8 | ForEach-Object -Process {
                #"Wave__$(($_).ToString('00'))"
                "Wave_$(($_).ToString('00'))"
              }
            )
            foreach (${Partial Path Epoch} in ${Partial Path Epochs}) {
              foreach (${Mof Wave Dir Name} in ${Mof Wave Dir Names}) {
                Join-Path -Path ${Partial Path Epoch} -ChildPath ${Mof Wave Dir Name}
              }
            }
          )
          ${Partial Paths 2} = @(
            'DSC\Statics\PMs'                       # Statics contains text files that contain a single string whose value is changed with each deployment of the primordial original Hyper-V Host that doubles as a DSC push server
            'DSC\Statics\PMs\mas'                   # mas = MAC Address Space
            'DSC\Statics\VMs'                       # Hostnames of VMs
            'DSC\Statics\VMs\VHDs'                  # Empty VHDX files for eventual storage. Non-System disks!
            'DSC\Statics\CNOs'                      # Hostnames of Cluster Name Objects
            'DSC\Statics\Org Names'                 # Organizational Naming
            'DSC\Statics\HW\DSC Authoring Station'  # Hardware
            'DSC\Statics\GeoInfo'                   # Location/Culture/Geography/etc.
            'DSC\Statics\MaxIP'                     # Directory supporting advanced network configuration

            'DSC\ResMod'                        # DSC Resource modules stored in .ZIP files
            'modules\5.1'                       # Modules Directory: Non-DSC Resource PowerShell modules like 'NtObjectManager' and 'PSPKI' |
            'Installs'                          # Application files
            'Hyper-V Prep\Images'               # .img/.iso files of operating systems
            'Hyper-V Prep\VHDX 0-General'       # VHDXs loaded with files NOT specific to any CNAME and NOT specific to any MetaConfig.mof/Pending.mof
            'Hyper-V Prep\VHDX 1-Special'       # VHDXs loaded with files specific to a CNAME but NOT specific to any individual MetaConfig.mof/Pending.mof
            'Hyper-V Prep\VHDX 2-Unique'        # VHDXs loaded with the precise MetaConfig.mof/Pending.mof corresponding to the CNAME
            'Preboots'                          # 
          )
          ${Final Partial Paths} = ${Partial Paths 0} + ${Partial Paths 1} + ${Partial Paths 2}
        )

        $SelfR3f = $(
          $Folders = @(
            [System.IO.DirectoryInfo]"$env:Statics\MAC Address Space"
            [System.IO.DirectoryInfo]"$env:Statics\VHDs"
            [System.IO.DirectoryInfo]"$env:Statics\Org Names"
            [System.IO.DirectoryInfo]"$env:Statics\GeoInfo"
            [System.IO.DirectoryInfo]"$env:Statics\Accy"
            #[System.IO.DirectoryInfo]"$env:Statics\MaxIP\Physical Non-Removable PCIe Adapter MACs"
            [System.IO.DirectoryInfo]"$env:Statics\MaxIP\VLANs"
            [System.IO.DirectoryInfo]$env:ResMod
            [System.IO.DirectoryInfo]${env:Pre-PKI CertFSOs}
            [System.IO.DirectoryInfo]"$env:MOFs\Pendings"
            [System.IO.DirectoryInfo]"$env:MOFs\Tshoot"
            [System.IO.DirectoryInfo]"$env:MOFs\00 Hadean"
            [System.IO.DirectoryInfo]"$env:MOFs\01 Eoarchean"
            [System.IO.DirectoryInfo]"$env:MOFs\02 Paleoarchean"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Installs\Modules\5.1"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\Images"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 0-General"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 1-Special"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Hyper-V Prep\VHDX 2-Unique"
            [System.IO.DirectoryInfo]"$env:DSC_CFG_ROOT\Preboots"
          )
        )
        foreach ($Folder in $Folders) {
          @{
            Resource_Title       =     "Directory Tree $($Folder.FullName -replace '[^a-z0-9- _\.]','\') under DSC_CFG_ROOT"
            DestinationPath      =     "$Folder"
            Type                 =     'Directory'
            Force                =     $true
            Ensure               =     'Present'
          }
        }
      )
      Apps = $(
        #region |  |
        #endregion
        @{
          'PowerShell 7' = $(
            #region |  |
            #endregion
            @{
              Logging = $(
                #region |  |
                $BasePath = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\PowerShellCore'
                #endregion
                @(
                  $($ValueName = 'EnableScriptBlockLogging'; $Key = "$BasePath\ScriptBlockLogging"; $ValueData = '1'; 
                    @{
                      Resource_Title = "PowerShell 7 ScriptBlock Logging"
                      Key            = $Key
                      ValueName      = $ValueName
                      ValueData      = $ValueData
                      ValueType      = 'String'
                      Force          = $true
                      Ensure         = 'Present'
                    }
                  )
                  $($ValueName = 'EnableModuleLogging'; $Key = "$BasePath\ModuleLogging"; $ValueData = '1'; 
                    @{
                      Resource_Title = "PowerShell 7 Module Logging"
                      Key            = $Key
                      ValueName      = $ValueName
                      ValueData      = $ValueData
                      ValueType      = 'String'
                      Force          = $true
                      Ensure         = 'Present'
                    }
                  )
                  $($ValueName = 'EnableTranscribing'; $Key = "$BasePath\Transcription"; $ValueData = '1'; 
                    @{
                      Resource_Title = "PowerShell 7 Transcription 1"
                      Key            = $Key
                      ValueName      = $ValueName
                      ValueData      = $ValueData
                      ValueType      = 'String'
                      Force          = $true
                      Ensure         = 'Present'
                    }
                  )
                  $($ValueName = 'EnableInvocationHeader'; $Key = "$BasePath\Transcription"; $ValueData = '1'; 
                    @{
                      Resource_Title = "PowerShell 7 Transcription 2"
                      Key            = $Key
                      ValueName      = $ValueName
                      ValueData      = $ValueData
                      ValueType      = 'String'
                      Force          = $true
                      Ensure         = 'Present'
                    }
                  )
                )
              )
              '4.22' = $($Minor = 4; $Patch = 22;
                #region |  |
                $file = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Installs\PowerShell 7\7.$Minor\PowerShell-7.$Minor.$Patch-win-x64.msi"
                #endregion
                @{
                  Resource_Title = "Install $($file.Name)"
                  Name           = 'PowerShell 7-x64'
                  Path           = $file.FullName
                  ProductId      = '{16D13295-B1C3-4845-A8C0-9226164A8273}'
                  Arguments      = "/forcerestart ADD_PATH=0 REGISTER_MANIFEST=1 ENABLE_PSREMOTING=0 ADD_EXPLORER_CONTEXT_MENU_OPENPOWERSHELL=0 ADD_FILE_CONTEXT_MENU_RUNPOWERSHELL=0 USE_MU=0 ENABLE_MU=0 DISABLE_TELEMETRY=0"
                  LogPath        = "$env:ProgramData\$($file.Name) Install.log"
                  Ensure         = 'Present'
                }
              )
              '5.13' = $($Minor = 5; $Patch = 13;
                #region |  |
                $file = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Installs\PowerShell 7\7.$Minor\PowerShell-7.$Minor.$Patch-win-x64.msi"
                #endregion
                @{
                  Resource_Title = "Install $($file.Name)"
                  Name           = 'PowerShell 7-x64'
                  Path           = $file.FullName
                  ProductId      = '{61ADCE17-7A56-42C6-8761-D3A09CC8EFA7}'
                  Arguments      = "/forcerestart ADD_PATH=0 REGISTER_MANIFEST=1 ENABLE_PSREMOTING=0 ADD_EXPLORER_CONTEXT_MENU_OPENPOWERSHELL=0 ADD_FILE_CONTEXT_MENU_RUNPOWERSHELL=0 USE_MU=0 ENABLE_MU=0 DISABLE_TELEMETRY=0"
                  LogPath        = "$env:ProgramData\$($file.Name) Install.log"
                  Ensure         = 'Present'
                }
              )
              '6.10'  = $($Minor = 6; $Patch = 10;
                #region |  |
                $file = [System.IO.FileInfo]"$env:DSC_CFG_ROOT\Installs\PowerShell 7\7.$Minor\PowerShell-7.$Minor.$Patch-win-x64.msi"
                #endregion
                @{
                  Resource_Title = "Install $($file.Name)"
                  Name           = 'PowerShell 7-x64'
                  Path           = $file.FullName
                  ProductId      = '{2E334F2C-291A-46DA-9D05-1697F697E04D}'
                  Arguments      = "/forcerestart ADD_PATH=0 REGISTER_MANIFEST=1 ENABLE_PSREMOTING=0 ADD_EXPLORER_CONTEXT_MENU_OPENPOWERSHELL=0 ADD_FILE_CONTEXT_MENU_RUNPOWERSHELL=0 USE_MU=0 ENABLE_MU=0 DISABLE_TELEMETRY=0"
                  LogPath        = "$env:ProgramData\$($file.Name) Install.log"
                  Ensure         = 'Present'
                }
              )
            }
          )
        }
      )
    }
  )
  #endregion
  #region | Mammoth DNS |
  'Mammoth DNS' = $(${Mgmt Cname of DNS Server} = ${AD Forest Creator Mgmt Cname};
    if ($null -ne $ConfigurationData) {
      Write-host -OBject "Mammoth DNS detected in `$ConfigurationData <-----------------------------------------------"
      
      #region |  |
      #region | Credentials |

      <#
      
        ${Mgmt Cname of DNS Server}
      
      #>

      #endregion
      #endregion
      @{
        'Directory Holding .log File for DNS Diagnostics' = $(

        )
      }
      
      $ConfigurationData.AllNodes `
      | Select-Object -PipelineVariable 'Config Target Node HT' `
      | Where-Object -FilterScript {$null -ne ${Config Target Node HT}.'Network Refined v2'} | ForEach-Object -Process {
        ${Network Refined v2}.'Adapters Config' | Select-Object -PipelineVariable 'Adapter Config' | ForEach-Object -Process {

          #  ${Adapter Config}.'VLAN Title'
          #  ${Adapter Config}.'Network Adapter Index'
          #  ${Adapter Config}.'Adapter Hardware Type'
          #  ${Adapter Config}.'VLAN ID-Binary'
          #  ${Adapter Config}.'VLAN ID-Base10'
          #  ${Adapter Config}.DriverDescription
          #  ${Adapter Config}.PhysicalMediaType
          #  ${Adapter Config}.'MAC Address Raw'
          #  ${Adapter Config}.'Connected vSwitch Name'

          #  ${Adapter Config}.'Net Adapter Name'
          #  ${Adapter Config}.'Net Adapter State'
          #  ${Adapter Config}.'Set of Advanced Properties for this Network Adapter'
          #  ${Adapter Config}.'Binding States on this Network Adapter'
          #  ${Adapter Config}.'Remote Direct Memory Access'
          #  ${Adapter Config}.'Receive Side Scaling'
          #  ${Adapter Config}.'Receive Segment Coalescing'
          #  ${Adapter Config}.'Disable NetBIOS on Network Adapter?'
          #  ${Adapter Config}.'Disable WINS Client on Network Adapter'

          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'State of DHCP Client on IPv4 Interface'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IPv4 Interface on Network Adapter'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static or Dynamic IP Address of IPv4 Interface'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Option for Static IPv4 Address'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of Default Gateway on Static IPv4 Interface'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of DNS Server on Static IPv4 Interface'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static IPv4 Route Set'
          #  ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Large Send Offload version 2'
          ${DNS RR Precursor} = ${Adapter Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'DNS Resource Record Precursor for Net IP Interface'



          #  ${Adapter Config}.'All Settings on the IPv6 Interface bound to this Network Adapter'
        }
      }

    }
  )
  'DNS Server / Zones / Resource Records' = $(
    @{
      #region | DNS Server / Zones / Resource Records |
      #region | SCREW WITH THIS LATER | "A-D Convert from file-based to AD-integrated DNS Zone.ps1" | SCREW WITH THIS LATER |
      <#
        @{
          Resource_Title = "DNS Zone $AD_DNS"
          Name           = $AD_DNS
          DynamicUpdate  = 'NonSecureAndSecure' # Default is 'None'
          # ZoneFile     = # Avoid specifying the filename of the zone file. Default of 'Zone_Name_of_the_primary_DNS_Zone.dns' is what we would want anyway. 
          Ensure         = 'Present'
        }
        DnsZone_AD_Integrated = @(
          @{
            Resource_Title = "DNS Zone $AD_DNS"
            Name           = $AD_DNS
            DynamicUpdate  = 'NonSecureAndSecure' # Default is 'None'
            # ZoneFile     = # Avoid specifying the filename of the zone file. Default of 'Zone_Name_of_the_primary_DNS_Zone.dns' is what we would want anyway. 
            Ensure         = 'Present'
          }
        )
      #>
      #endregion
      #region | "File-backed DNS Zone + Settings at the DNS server-level.ps1" |
      <# Split-Horizon DNS is unfairly maligned |
        Reference: start msedge 'https://learn.microsoft.com/en-us/training/modules/secure-windows-server-domain-name-system/2-implement-split-horizon-domain-name-system'
        Internal DNS name of AD domain can be non-routable/non-resolvable/incompatible on the Public DNS. That's fine. 
        E.Smirnov advises to publish 'WIN-STIWDIRX1ZB.DOMAIN.INT' as 'crm.our-company.com' which I guess implies a CNAME record in the public DNS and a VPN to the corporate network.
      #>
      DnsZone_Primary_FileBased = @{
        Reference = $(
          #region | Credentials |
          $un = "$AD_NetBIOS 544"
          $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
          #endregion
        )
        Resource_Title = "primary DNS Zone_$AD_DNS"
        Name           = $AD_DNS
        DynamicUpdate  = 'NonSecureAndSecure' # Default is 'None'
        # ZoneFile     = # Avoid specifying the filename of the zone file. Default of 'Zone_Name_of_the_primary_DNS_Zone.dns' is what we would want anyway. 
        Ensure         = 'Present'
        PsDscRunAsCredential = $PsDscRunAsCredential
      }
      #endregion
      #region | "DNS Resource Records.ps1" |
      'All Resource Records in AD Zone_v1' = $(
        if (
          $null -ne $ConfigurationData.AllNodes.Where({$_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}}).'DHCP Scopes-Options-Exclusions-Reservations Collection'
        ) {
          $SelfRef = $(
            ${DHCP Config} = $ConfigurationData.AllNodes.Where({$_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}}).'DHCP Scopes-Options-Exclusions-Reservations Collection'
            $xDhcpServerScope = ${DHCP Config}.xDhcpServerScope
            $DhcpServerExclusionRanges = ${DHCP Config}.DhcpServerExclusionRanges
            $DhcpScopeOptionValues = ${DHCP Config}.DhcpScopeOptionValues
            $xDhcpServerReservations = ${DHCP Config}.xDhcpServerReservations
            ${xDhcpServerReservation-DHCP Server Authorized in AD Database} = ${DHCP Config}.'xDhcpServerReservation-DHCP Server Authorized in AD Database'
            #region | Credentials |
            $un = "$AD_NetBIOS 544"
            $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
            #endregion

            #region | A Records |
            # Q: What's the point of manual A records if IP config on the network adapter is statically set? 
            # A: Because we don't want any local admin to match their IP address with a DC and cause problems
            #${A Records} = 
            #endregion
          )


        }
      )
      #endregion
      #region | "DNS Resource Records-All Zones with System account.ps1" |
      <#
        'DNS CNAME Collection Set' = $(
          $SelfRef = $(
            $un = "$AD_NetBIOS 544"
            $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
            $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
            $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
          )
          if ($null -ne $ConfigurationData) {
            $SelfRef = $()
            $ConfigurationData.AllNodes.''
            if ($null -ne ) {}
          }
        )
      #>
      #endregion

      #region | Directory Holding .log File for DNS Diagnostics |
      'Directory Holding .log File for DNS Diagnostics' = $(
        $SelfRef = $(
          if ($null -ne $ConfigurationData) {
            if (
              $null -ne $ConfigurationData.AllNodes.Where({$_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}}).'Virtual Disk Structure'.Where({$_.'Volume Label' -eq 'Apps-00'}).'Volume Letter'
            ) {
              $VolumeLetter = $ConfigurationData.AllNodes.Where({
                $_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}
              }).'Virtual Disk Structure'.Where({
                $_.'Volume Label' -eq 'Apps-00'
              }).'Volume Letter'

              $volume = $VolumeLetter + ':'

              $DnsDiagnosticsLogFile = [System.IO.FileInfo]"$volume\DNS\DnsDiagnostics\DnsDiagnostics.log"
            }
          }
          #region | Credentials |
          $un = "$AD_NetBIOS 544"
          $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $Credential = [PSCredential]::New($un,$pw)

          $un = "$AD_NetBIOS 544"
          $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
          #endregion
        )
        @{
          Resource_Title        = 'Directory Holding .log File for DNS Diagnostics'
          DestinationPath       = $DnsDiagnosticsLogFile.Directory.FullName
          Type                  = 'Directory'
          Force                 = $true
          Credential            = $Credential
          Ensure                = 'Present'
          PsDscRunAsCredential  = $PsDscRunAsCredential
          DnsDiagnosticsLogFile = $DnsDiagnosticsLogFile   # <-- used elsewhere, so don't delete
        }
      )
      #endregion

      'DNS Build' = $(
        $SelfRef = $(
          #region | Credentials |
          $un = "$AD_NetBIOS 544"
          $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
          #endregion
        )
        @{
          'Server Settings' = $(
            $SelfRef = $(
              # Specify a DNS server with $DnsServer. Options to specify the target DNS server include...
              # 'localhost' to indicate local machine 
              # An IP address of a Net IP Interface connected to the target server
              # or any value that resolves to an IP, like an FQDN, a %ComputerName%, or NETBIOS name.
              $DnsServer = 'localhost'
            )
            @{
              Scavenging = $(
                @{
                  Resource_Title       = "Enable the _ABILITY_ for the DNS server on to scavenge DNS resource records"
                  DnsServer            = $DnsServer
                  ScavengingState      = $true
                  NoRefreshInterval    = '7.00:00:00'
                  RefreshInterval      = '7.00:00:00'
                  ScavengingInterval   = '01:00:00'
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              DnsForwarder = $(
                $SelfRef = $(
                  $IPAddresses = @(
                    ${env:RESERVED IPv4 Addr-DnsForwarder Global}
                  )
                )
                @{
                  Resource_Title       = "DNS server Forwarder on hardware router_MikroTik r0"
                  IsSingleInstance     = 'Yes'
                  EnableReordering     = $false
                  IPAddresses          = $IPAddresses
                  Timeout              = 6
                  UseRootHint          = $false
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              'Recursive Lookups for Inbound DNS Queries' = $(
                @{
                  Resource_Title       = "Settings for how this DNS server should treat incoming queries for non-authoritative resource records"
                  DnsServer            = $DnsServer
                  Enable               = $true
                  Timeout              = 1
                  AdditionalTimeout    = 15
                  RetryInterval        = 3
                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )
              'Cache of Information from Successfully Resolved DNS Queries' = $(
                @{
                  Resource_Title                   = "Settings of DNS Server Cache on local DNS Server" 
                  DnsServer                        = $DnsServer
                  EnablePollutionProtection        = $true
                  IgnorePolicies                   = $false
                  LockingPercent                   = 100
                  MaxKBSize                        = 0
                  # For some reason MaxTtl being interpreted as type [TimeSpan] 
                  #MaxTtl                          = [System.String]'30.00:00:00'
                  MaxTtl                           = '30.00:00:00'
                  MaxNegativeTtl                   = '00:15:00' # '0.00:15:00' is being converted from [System.String] to [TimeSpan] upon compliation for some reason
                  StoreEmptyAuthenticationResponse = $true
                  PsDscRunAsCredential             = $PsDscRunAsCredential
                }
              )
              'DNS Server Logging-Eventing-Debugging' = $(
                $SelfRef = $(
                  if (
                    $null -ne $ConfigurationData.AllNodes.Where({
                      $_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}
                    }).'Directory Holding .log File for DNS Diagnostics'.DnsDiagnosticsLogFile
                  ) {
                    $DnsDiagnosticsLogFile = $ConfigurationData.AllNodes.Where({
                      $_.NodeMgmtCname -eq ${DHCP Server 00 Mgmt Cname}
                    }).'Directory Holding .log File for DNS Diagnostics'.DnsDiagnosticsLogFile
                    $LogFilePath = $DnsDiagnosticsLogFile.FullName
                  }
                )
                @{
                  Resource_Title = "DNS Diagnostics_Logging-Eventing-Debugging on local DNS Server"
                  DnsServer      = $DnsServer

                  FullPackets          = $false
                  ReceivePackets       = $true
                  SendPackets          = $false
                  TcpPackets           = $true
                  UdpPackets           = $false
                  Notifications        = $true
                  Queries              = $true
                  Update               = $true
                  QuestionTransactions = $true
                  Answers              = $true

                  EventLogLevel       = 7
                  FilterIPAddressList = @()

                  LogFilePath                 = $LogFilePath
                  EnableLogFileRollover       = $true
                  EnableLoggingToFile         = $true
                  MaxMBFileSize               = [System.UInt32]::MaxValue
                  SaveLogsToPersistentStorage = $true

                  #region | Event-Specific Logging |
                  EnableLoggingForLocalLookupEvent     = $true
                  EnableLoggingForRecursiveLookupEvent = $true
                  EnableLoggingForPluginDllEvent       = $true
                  EnableLoggingForRemoteServerEvent    = $true
                  EnableLoggingForServerStartStopEvent = $true
                  EnableLoggingForTombstoneEvent       = $true
                  EnableLoggingForZoneDataWriteEvent   = $true
                  EnableLoggingForZoneLoadingEvent     = $true
                  #endregion

                  UnmatchedResponse = $true
                  UseSystemEventLog = $true
                  WriteThrough      = $true

                  PsDscRunAsCredential = $PsDscRunAsCredential
                }
              )

              General = $( # Get-DnsServerSetting -All |
                @{
                  Resource_Title       = "DNS Server General Settings"
                  DnsServer            = $DnsServer
                  EnableDnsSec         = $true
                  EnableIPv6           = $true
                  PsDscRunAsCredential = $PsDscRunAsCredential
                  #region | Other Settings |
                  AddressAnswerLimit                      = ""
                  AdminConfigured                         = ""
                  AllowCnameAtNs                          = ""
                  AllowReadOnlyZoneTransfer               = ""
                  AllowUpdate                             = ""
                  AppendMsZoneTransferTag                 = ""
                  AutoCacheUpdate                         = ""
                  AutoConfigFileZones                     = ""
                  AutoCreateDelegation                    = ""
                  BindSecondaries                         = ""
                  BootMethod                              = ""
                  DeleteOutsideGlue                       = ""
                  DisableAutoReverseZone                  = ""
                  EnableDirectoryPartitions               = ""
                  EnableDuplicateQuerySuppression         = ""
                  EnableIQueryResponseGeneration          = ""
                  EnableOnlineSigning                     = ""
                  EnableRsoForRodc                        = ""
                  EnableSendErrorSuppression              = ""
                  EnableUpdateForwarding                  = ""
                  EnableVersionQuery                      = ""
                  EnableWinsR                             = ""
                  ForwardDelegations                      = ""
                  IgnoreAllPolicies                       = ""
                  IgnoreServerLevelPolicies               = ""
                  LameDelegationTTL                       = ""
                  ListeningIPAddress                      = ""
                  LocalNetPriority                        = ""
                  LocalNetPriorityMask                    = ""
                  LooseWildcarding                        = ""
                  MaximumRodcRsoAttemptsPerCycle          = ""
                  MaximumRodcRsoQueueLength               = ""
                  MaximumSignatureScanPeriod              = ""
                  MaximumTrustAnchorActiveRefreshInterval = ""
                  MaximumUdpPacketSize                    = ""
                  MaxResourceRecordsInNonSecureUpdate     = ""
                  NameCheckFlag                           = ""
                  NoUpdateDelegations                     = ""
                  OpenAclOnProxyUpdates                   = ""
                  PublishAutoNet                          = ""
                  QuietRecvFaultInterval                  = ""
                  QuietRecvLogInterval                    = ""
                  ReloadException                         = ""
                  RemoteIPv4RankBoost                     = ""
                  RemoteIPv6RankBoost                     = ""
                  RootTrustAnchorsURL                     = ""
                  RoundRobin                              = ""
                  RpcProtocol                             = ""
                  ScopeOptionValue                        = ""
                  SelfTest                                = ""
                  SendPort                                = ""
                  ServerLevelPluginDll                    = ""
                  SilentlyIgnoreCnameUpdateConflicts      = ""
                  SocketPoolExcludedPortRanges            = ""
                  SocketPoolSize                          = ""
                  StrictFileParsing                       = ""
                  SyncDsZoneSerial                        = ""
                  TcpReceivePacketSize                    = ""
                  UpdateOptions                           = ""
                  VirtualizationInstanceOptionValue       = ""
                  WriteAuthorityNS                        = ""
                  XfrConnectTimeout                       = ""
                  XfrThrottleMultiplier                   = ""
                  ZoneWritebackInterval                   = ""
                  #endregion
                }
              )
            }
          )
          Zones = $(
            @(
              @{ # DNS Zone Title = $AD_DNS |
                Reference = $(
                  $Name = $AD_DNS
                )
                Config = $(
                  @{
                    PrimaryZone = $(
                      @{
                        Resource_Title       = "Primary DNS Zone $Name"
                        Name                 = $Name
                        DynamicUpdate        = 'None'
                        ZoneFile             = "$Name.dns"
                        Ensure               = 'Present'
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    'RR Aging for this DNS Zone' = $(
                      @{
                        Resource_Title       = "Enable Aging of DNS RRs in the $Name primary DNS Zone"
                        Name                 = $Name
                        Enabled              = $true
                        NoRefreshInterval    = 168 # 168 hours = 7 days
                        RefreshInterval      = 168 # 168 hours = 7 days
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    Data = $(
                      if ($null -ne $ConfigurationData) {
                        $SelfRef = $(
                          ${Network Refined} = $ConfigurationData.AllNodes.Where({$null -ne $_.NodeMgmtCname}).'Network Refined'
                          ${Adapters Config} = ${Network Refined}.'Adapters Config'
                          ${IPv4 Interfaces} = ${Adapters Config}.'All Settings on the IPv4 Interface bound to this Network Adapter'
                          ${IPv6 Interfaces} = ${Adapters Config}.'All Settings on the IPv6 Interface bound to this Network Adapter'

                          $RRs = ${IPv4 Interfaces}.'DNS Resource Record Precursor for Net IP Interface' # + ${IPv6 Interfaces}.'DNS Resource Record Precursor for Net IP Interface'
                        )
                        foreach ($RR in $RRs) {
                          switch ($RR.RRType) {
                            'A'     {
                              @{
                                Resource_Title       = $RR.Resource_Title
                                IPv4Address          = $RR.IPv4Address
                                Name                 = $RR.Name
                                ZoneName             = $RR.ZoneName
                                TimeToLive           = $RR.TimeToLive
                                DnsServer            = $DnsServer
                                Ensure               = $RR.Ensure
                                PsDscRunAsCredential = $PsDscRunAsCredential
                                RRType               = $RR.RRType
                              }
                            }
                            'CNAME' {
                              @{
                                Resource_Title       = $RR.Resource_Title
                                HostNameAlias        = $RR.HostNameAlias
                                Name                 = $RR.Name
                                ZoneName             = $RR.ZoneName
                                DnsServer            = $DnsServer
                                TimeToLive           = $RR.TimeToLive
                                Ensure               = $RR.Ensure
                                PsDscRunAsCredential = $PsDscRunAsCredential
                                RRType               = $RR.RRType
                              }
                            }
                          }
                          <#
                            @{RRType = 'NS'
                              Resource_Title = "what?"

                              NS = @(
                                # Is this necessary? 
                                @{
                                  Reference = $(
                                    $cname = "I-Have"

                                    $un = "$AD_NetBIOS 544"
                                    $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw) #<>Experiment<># if ($null -ne $pw) {$PsDscRunAsCredential = [PSCredential]::New($un,$pw)}
                                  )
                                  Resource_Title = "DNS Resource Record NS_$($cname)"
                                  DomainName         = $AD_DNS
                                  #NameServerHostName = 'dcApple' | ForEach-Object -Process {Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"} | Get-Content
                                  NameServerHostName = $(
                                    $DomainCtrl00Cname | ForEach-Object -Process {
                                      Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"
                                    } | Get-Content
                                  )
                                  #NameServer         = "$('dcApple' | ForEach-Object -Process {Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"} | Get-Content).$AD_DNS"
                                  NameServer         = $(
                                    $NodeComputerName = $DomainCtrl00Cname | ForEach-Object -Process {
                                      Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"
                                    } | Get-Content
                            
                                    $NodeComputerName + '.' + $AD_DNS
                                  )
                                  ZoneName           = $AD_DNS
                                  DnsServer          = 'localhost'
                                  TimeToLive         = '30.23:59:59' # '0.01:00:00'
                                  Ensure             = 'Present'
                                }
                                # Remind me again why we needed this?
                                @{
                                  Reference = $(
                                    $cname = "No-Idea"

                                    $un = "$AD_NetBIOS 544"
                                    $HT = @{Target = $un; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                                    $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                                    $PsDscRunAsCredential = [PSCredential]::New($un,$pw) #<>Experiment<># if ($null -ne $pw) {$PsDscRunAsCredential = [PSCredential]::New($un,$pw)}
                                  )
                                  Resource_Title = "DNS Resource Record NS_$($cname)"
                                  DomainName         = $AD_DNS
                                  NameServerHostName = $(
                                    $DomainCtrl00Cname | ForEach-Object -Process {
                                      Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"
                                    } | Get-Content
                                  )
                                  NameServer         = $(
                                    $NodeComputerName = $DomainCtrl00Cname | ForEach-Object -Process {
                                      Get-ChildItem -ErrorAction 'SilentlyContinue' -Path $env:Statics -Recurse -Filter "*$_ ComputerName.txt"
                                    } | Get-Content
                            
                                    $NodeComputerName + '.'
                                  )
                                  ZoneName           = $AD_DNS
                                  DnsServer          = 'localhost'
                                  TimeToLive         = '30.23:59:59' # '0.01:00:00'
                                  Ensure             = "Absent"
                                }
                              )
                            }
                          #>
                        }
                      }
                    )
                  }
                )
              }
              <#
                $a = (Get-RandomFileName).ToLower(); $b = (Get-RandomFileName).ToLower(); $c = (Get-RandomFileName).ToLower(); $d = (Get-RandomFileName).ToLower(); ($a + $b + $c + $d) | Set-Clipboard
              #>
              @{
                Reference = $(
                  $Name = 'hh52kecr.tz45fffbqfv.bzaruikf51k.qzbqxscnrhk.hns'
                )
                Config = $(
                  @{
                    PrimaryZone = $(
                      @{
                        Resource_Title       = "Primary DNS Zone $Name"
                        Name                 = $Name
                        DynamicUpdate        = 'None'
                        ZoneFile             = "$Name.dns"
                        Ensure               = 'Present'
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    'RR Aging for this DNS Zone' = $(
                      @{
                        Resource_Title       = "Enable RRs Aging in the $Name primary DNS Zone"
                        Name                 = $Name
                        Enabled              = $true
                        NoRefreshInterval    = 168 # 168 hours = 7 days
                        RefreshInterval      = 168 # 168 hours = 7 days
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                  }
                )
              }
              @{
                Reference = $(
                  $Name = '4ajndzsz.g1cnwgzhapq.bpyx34ek11w.arooi5hauwz.xhx'
                )
                Config = $(
                  @{
                    PrimaryZone = $(
                      @{
                        Resource_Title       = "Primary DNS Zone $Name"
                        Name                 = $Name
                        DynamicUpdate        = 'None'
                        ZoneFile             = "$Name.dns"
                        Ensure               = 'Present'
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    'RR Aging for this DNS Zone' = $(
                      @{
                        Resource_Title       = "Enable RRs Aging in the $Name primary DNS Zone"
                        Name                 = $Name
                        Enabled              = $true
                        NoRefreshInterval    = 168 # 168 hours = 7 days
                        RefreshInterval      = 168 # 168 hours = 7 days
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                  }
                )
              }
              @{
                Reference = $(
                  $Name = '2e5xosi2.v22mcdh1mso.vhskbkwbrda.nvqhklmygcd.b0a'
                )
                Config = $(
                  @{
                    PrimaryZone = $(
                      @{
                        Resource_Title       = "Primary DNS Zone $Name"
                        Name                 = $Name
                        DynamicUpdate        = 'None'
                        ZoneFile             = "$Name.dns"
                        Ensure               = 'Present'
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    'RR Aging for this DNS Zone' = $(
                      @{
                        Resource_Title       = "Enable RRs Aging in the $Name primary DNS Zone"
                        Name                 = $Name
                        Enabled              = $true
                        NoRefreshInterval    = 168 # 168 hours = 7 days
                        RefreshInterval      = 168 # 168 hours = 7 days
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                  }
                )
              }
              @{
                Reference = $(
                  $Name = 'hy1a445v.wy0gjyozsz5.3fmkmfr1pdm.ovapeoni1ig.in5'
                )
                Config = $(
                  @{
                    PrimaryZone = $(
                      @{
                        Resource_Title       = "Primary DNS Zone $Name"
                        Name                 = $Name
                        DynamicUpdate        = 'None'
                        ZoneFile             = "$Name.dns"
                        Ensure               = 'Present'
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                    'RR Aging for this DNS Zone' = $(
                      @{
                        Resource_Title       = "Enable RRs Aging in the $Name primary DNS Zone"
                        Name                 = $Name
                        Enabled              = $true
                        NoRefreshInterval    = 168 # 168 hours = 7 days
                        RefreshInterval      = 168 # 168 hours = 7 days
                        PsDscRunAsCredential = $PsDscRunAsCredential
                      }
                    )
                  }
                )
              }
            )
          )
        }
      )
      #endregion
    }
  )
  'Mamm0th DNS Template' = $(
    #region |  |
    #endregion
    @(
      $(
        #region |  |
        #region | Credentials |
        #endregion
        #endregion
        @{
          'Dothan, Alabama' = $(
            #region |  |
            #region | Credentials |
            #endregion
            #endregion
            @(
              $()
              $()
              $()
            )
          )
        }
      )
      $(
        #region |  |
        #region | Credentials |
        #endregion
        #endregion
        @{
          'Dania, Florida' = $(
            #region |  |
            #region | Credentials |
            #endregion
            #endregion
            @(
              $()
              $()
              $()
            )
          )
        }
      )
      $(
        #region |  |
        #region | Credentials |
        #endregion
        #endregion
        @{
          'East St. Louis, Illinois' = $(
            #region |  |
            #region | Credentials |
            #endregion
            #endregion
            @(
              $()
              $()
              $()
            )
          )
        }
      )
      $(
        #region |  |
        #region | Credentials |
        #endregion
        #endregion
        @{
          'Earth, Texas' = $(
            #region |  |
            #region | Credentials |
            #endregion
            #endregion
            @(
              $()
              $()
              $()
            )
          )
        }
      )
    )
  )
  #endregion
  #region | Mammoth AD |
  'Mammoth AD' = $()
  #endregion
  #region | "Hyper-V VM + Components (Version 2) with System account.ps1" |


  <#
    $ByteArray = foreach ($i in 0..(${MAC Address Raw}.Length - 1)) {
      [System.String]${MAC Address Raw}[$($foreach.Current)] + [System.String]${MAC Address Raw}[$($foreach.Current + 1)]  
      [System.Void]$foreach.MoveNext()
    }
    [System.String]::Join('-',$ByteArray).ToUpper()



    ${Collection of Environment Data for All VMs} = $ConfigurationData.AllNodes | Where-Object -FilterScript {$_.Empire -eq 'VM'}
    foreach ($index in 0..(${Collection of Environment Data for All VMs}.Count - 1)) {
      
    }
  #>




  'All VM-related Environment Data for All VMs' = $(
    if ($null -ne $ConfigurationData) {
      ${Collection of Environment Data for All VMs} = $ConfigurationData.AllNodes | Where-Object -FilterScript {$_.Empire -eq 'VM'}
      ${Network Refined v2 for All VMs} = ${Collection of Environment Data for All VMs}.'Network Refined v2'

      foreach (${All Environment Data for this Individual VM} in ${Collection of Environment Data for All VMs}) {
        foreach (${Network Refined v2 for this Individual VM} in ${Network Refined v2 for All VMs}) {
          if (${All Environment Data for this Individual VM}.NodeMgmtCname -eq ${Network Refined v2 for this Individual VM}.'Cname of Net IP Interface for Managing the OS Instance') {

            @{
              'Cname of Mgmt Net IP Int on CfgTgt'          = ${All Environment Data for this Individual VM}.NodeMgmtCname
              'System Disk'                                 = ${All Environment Data for this Individual VM}.'System Disk'
              'Non-System Virtual Disks'                    = ${All Environment Data for this Individual VM}.'OS-level non-system disks'
              'Hyper-V Virtual Machine'                     = ${All Environment Data for this Individual VM}.'Hyper-V Virtual Machine'
              'vCPU in Virtual Machine'                     = ${All Environment Data for this Individual VM}.'vCPU in Virtual Machine'
              'Hyper-V Virtual Network Adapter Definitions' = $(
                
                #${Network Refined v2} = ${All Environment Data for this Individual VM}.'Network Refined v2'
                ${Network Refined v2} = ${Network Refined v2 for this Individual VM}
                ${Adapters Config on Config Target Node VM} = ${Network Refined v2}.'Adapters Config'
                
                
                #if (${Adapters Config on Config Target Node VM}.'' -eq ${All Environment Data for this Individual VM}.NodeMgmtCname) {}




                #region | Credentials | NOTE: This key-value pair is fed into the config target providing the Hyper-V host. As such, $Target = "${DSC Authoring Station Mgmt Cname} 544" |
                $Target = ${DSC Authoring Station Mgmt Cname} + ' ' + 544
                $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
                $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
                $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
                $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
                #endregion
                ${Hyper-V Virtual Network Adapter Definitions on Instance} = foreach (${Adapter Config on Config Target Node VM} in ${Adapters Config on Config Target Node VM}) {
                  #region |  |
                  ${Title of Connected VLAN} = ${Adapter Config on Config Target Node VM}.'VLAN Title'
                  ${vlanid in Base10 without leading Zeroes} = [System.Int32]${Adapter Config on Config Target Node VM}.'VLAN ID-Base10'
                  ${Layer 2 Address} = ${Adapter Config on Config Target Node VM}.'MAC Address Raw'
                  ${Address Info on IPv4 Net IP Interface} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'Static or Dynamic IP Address of IPv4 Interface'
                  ${State of DHCPv4 Client on Net IP Interface} = ${Address Info on IPv4 Net IP Interface}.Dhcp
                  ${Layer 3 Address of IPv4 Net IP Interface-DDN} = ${Address Info on IPv4 Net IP Interface}.IPAddress -replace '/22',''
                  ${Layer 3 Address of IPv4 Default Gateway-DDN} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of Default Gateway on Static IPv4 Interface'.Address
                  if (${Layer 3 Address of IPv4 Net IP Interface-DDN}.Length -ne 0) {
                    ${32-bit Subnet Mask-DDN} = Get-NetworkSummary ${Address Info on IPv4 Net IP Interface}.IPAddress -ErrorAction 'SilentlyContinue' | Select-Object -ExpandProperty 'Mask' | Select-Object -ExpandProperty 'IPAddressToString'
                  }
                  ${Destination IPv4 Address for DNS queries emitted from this Net IP Interface-DDN} = ${Adapter Config on Config Target Node VM}.'All Settings on the IPv4 Interface bound to this Network Adapter'.'IP Address of DNS Server on Static IPv4 Interface'.Address

                  ${Layer 3 IPv4 Address File Path} = ${Address Info on IPv4 Net IP Interface}.IPAddressFilePath
                  ${Layer 3 IPv4 Address File} = [System.IO.FileInfo]${Layer 3 IPv4 Address File Path}
                  ${Layer 3 IPv4 Address File}.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<NetAdapter_Index>[0-9a-z])$' | Out-Null
                  $NetAdapter_Index = [System.Char]$Matches['NetAdapter_Index']

                  ${ID to Distinguish VMNetworkAdapter} = ${Adapter Config on Config Target Node VM}.'Net Adapter Name'.Resource_Title
                  ${Name of VMNetworkAdapter} = ${Adapter Config on Config Target Node VM}.'Net Adapter Name'.NewName
                  ${Connected vSwitch Name} = ${Adapter Config on Config Target Node VM}.'Connected vSwitch Name'
                  ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound} = [QuickMgmtCnameConversion]::VM($NodeMgmtCname)
                  #endregion
                  ${Environmental Data Consumed by an Instance of the VMNetworkAdapter DSC Resource provided by HyperVDsc} = $(
                    switch (${State of DHCPv4 Client on Net IP Interface}) {
                      'Enabled' {
                        $Resource_Title = "VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                        @{
                          Resource_Title       = $Resource_Title
                          Id                   = ${ID to Distinguish VMNetworkAdapter}
                          Name                 = ${Name of VMNetworkAdapter}
                          SwitchName           = ${Connected vSwitch Name}
                          VMName               = ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                          MacAddress           = ${Layer 2 Address}
                          VlanId               = ${vlanid in Base10 without leading Zeroes}
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      }
                      'Disabled' {
                        $Resource_Title = "VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                        @{
                          Resource_Title       = $Resource_Title
                          Id                   = ${ID to Distinguish VMNetworkAdapter}
                          Name                 = ${Name of VMNetworkAdapter}
                          SwitchName           = ${Connected vSwitch Name}
                          VMName               = ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                          MacAddress           = ${Layer 2 Address}
                          NetworkSetting       = $(
                            @{
                              Subnet         = ${32-bit Subnet Mask-DDN}
                              DefaultGateway = ${Layer 3 Address of IPv4 Default Gateway-DDN}
                              DnsServer      = ${Destination IPv4 Address for DNS queries emitted from this Net IP Interface-DDN}
                              IpAddress      = ${Layer 3 Address of IPv4 Net IP Interface-DDN}
                            }
                          )
                          VlanId               = ${vlanid in Base10 without leading Zeroes}
                          Ensure               = 'Present'
                          PsDscRunAsCredential = $PsDscRunAsCredential
                        }
                      }
                    }
                  )
                  ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterSettings DSC Resource provided by cHyper-V} = $(
                    $Resource_Title = "Settings for VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                    @{
                      Resource_Title             =   $Resource_Title
                      Id                         =   ${ID to Distinguish VMNetworkAdapter}
                      Name                       =   ${Name of VMNetworkAdapter}
                      SwitchName                 =   ${Connected vSwitch Name}
                      VMName                     =   ${Title of Hyper-V Virtual Machine to which this Net Adapter is Bound}
                      AllowTeaming               =   'Off'
                      DeviceNaming               =   'On' # NetAdapterRename will handle os-level renaming
                      DhcpGuard                  =   'On'
                      IeeePriorityTag            =   'On'
                      MacAddressSpoofing         =   'Off'
                      #MaximumBandwidth          =   ""
                      #MinimumBandwidthAbsolute  =   ""
                      #MinimumBandwidthWeight    =   ""
                      PortMirroring              =   'None'
                      RouterGuard                =   'On'
                      #VmqWeight                 =   ""
                      PsDscRunAsCredential       =   $PsDscRunAsCredential
                    }
                  )
                  ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterVlan DSC Resource provided by cHyper-V} = $(
                    $Resource_Title = "Settings for VMNetworkAdapter $NetAdapter_Index connected to ${Title of Connected VLAN} on the $NodeMgmtCname VM" -replace '[^\w\d-\\ \.]','\\'
                    @{
                      Resource_Title       = $Resource_Title
                      Id                   = ${ID to Distinguish VMNetworkAdapter}
                      Name                 = ${Name of VMNetworkAdapter}
                      VMName               = ${Connected vSwitch Name}
                      AdapterMode          = 'Access'
                      AllowedVlanIdList    = ""
                      NativeVlanId         = ""
                      PrimaryVlanId        = ""
                      SecondaryVlanId      = ""
                      SecondaryVlanIdList  = ""
                      VlanId               = ${vlanid in Base10 without leading Zeroes}
                      PsDscRunAsCredential = $PsDscRunAsCredential
                    }
                  )
                  @{
                    'State of DHCPv4 Client on Net IP Interface' = ${State of DHCPv4 Client on Net IP Interface}
                    VMNetworkAdapter                             = ${Environmental Data Consumed by an Instance of the VMNetworkAdapter DSC Resource provided by HyperVDsc}
                    cVMNetworkAdapterSettings                    = ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterSettings DSC Resource provided by cHyper-V}
                    cVMNetworkAdapterVlan                        = ${Environmental Data Consumed by an Instance of the cVMNetworkAdapterVlan DSC Resource provided by cHyper-V}
                  }
                }
                foreach (${Hyper-V Virtual Network Adapter Definition} in ${Hyper-V Virtual Network Adapter Definitions on Instance}) {
                  @{
                    'State of DHCPv4 Client on Net IP Interface' = ${Hyper-V Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
                    VMNetworkAdapter                             = ${Hyper-V Virtual Network Adapter Definition}.VMNetworkAdapter
                    cVMNetworkAdapterSettings                    = ${Hyper-V Virtual Network Adapter Definition}.cVMNetworkAdapterSettings
                    cVMNetworkAdapterVlan                        = ${Hyper-V Virtual Network Adapter Definition}.cVMNetworkAdapterVlan
                  }
                }




              )
            }



          }
        }


      }
    }
  )
  #endregion

  #region | "MAC Address Set v4 on Unclustered Hyper-V Host with System account.ps1" |
  <#
    'MAC Address Set v4 on Unclustered Hyper-V Host' = $(
      if ($null -ne $ConfigurationData) {
        ${Mac Addr Max on Unclustered Hyper-V Host} = $ConfigurationData.AllNodes.Where({
          $_.NodeMgmtCname -eq ${DSC Authoring Station Mgmt Cname}
        }).'Hyper-V Host Phase I'.MacAddressMaximum

        ${Mac Addr Min on Unclustered Hyper-V Host} = $ConfigurationData.AllNodes.Where({
          $_.NodeMgmtCname -eq ${DSC Authoring Station Mgmt Cname}
        }).'Hyper-V Host Phase I'.MacAddressMinimum

        if ($true) {
          #region |  |
          ${Collection of HTs-VMs} = $ConfigurationData.AllNodes | Where-Object -PipelineVariable 'C0nfigTarget' -FilterScript {
            $_.Life        -eq $true       -and `
            $_.SuperEmpire -eq 'Microsoft' -and `
            $_.Empire      -eq 'VM'
          } | ForEach-Object -Process {
            $Empire = $C0nfigTarget.Empire
            $ConfigTargetMgmtCname = $C0nfigTarget.NodeMgmtCname
            ${Adapters Configs} = $C0nfigTarget.'Network Refined v2'.'Adapters Config'
            foreach (${Adapters Config} in ${Adapters Configs}) {
              $Resource_Title = "$ConfigTargetMgmtCname $(${Adapters Config}.'VLAN Title') $(${Adapters Config}.'Network Adapter Index') MAC Address" -replace '[^a-z0-9- _\.]','\'
              $DestinationPath = "$env:Statics\MAC Address Space\$ConfigTargetMgmtCname $(${Adapters Config}.'VLAN Title') $(${Adapters Config}.'Network Adapter Index').txt"
              @{
                Resource_Title = $Resource_Title
                DestinationPath = $DestinationPath
              }
            }
          }
          ${Collection of HTs} = ${Collection of HTs-VMs}

          #region | Credentials |
          $Target = "${DSC Authoring Station Mgmt Cname} 544"
          $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
          $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $Credential = [PSCredential]::New($un,$pw)

          $Target = "${DSC Authoring Station Mgmt Cname} 544"
          $un = [QuickMgmtCnameConversion]::CN(${DSC Authoring Station Mgmt Cname}) + ' ' + 544
          $HT = @{Target = $Target; Type = 'Generic'; Verbose = $false; ErrorAction = 'Stop'}
          $pw = Get-StoredCredential @HT | Select-Object -ExpandProperty 'Password'
          $PsDscRunAsCredential = [PSCredential]::New($un,$pw)
          #endregion
          #endregion

          foreach ($HT in ${Collection of HTs}) {
            @{
              Resource_Title       = $HT.Resource_Title
              DestinationPath      = $HT.DestinationPath
              Type                 = 'File'
              Attributes           = @("ReadOnly")
              #Contents            = 'Defined in Structural Data'
              Force                = $true
              Credential           = $Credential
              Ensure               = 'Present'
              PsDscRunAsCredential = $PsDscRunAsCredential
            }
          }
        }
      }
    )
  #>
  #endregion
}