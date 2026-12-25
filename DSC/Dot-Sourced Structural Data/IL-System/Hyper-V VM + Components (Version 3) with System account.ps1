${Virtual Hardware} = $Node.'Most VM-related Environment Data for All VMs' | Where-Object -FilterScript {
  $_.'Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM' -eq ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM}
}
<#
  ${Most VM-related Environment Data for All VMs} = $ConfigurationData.'Most VM-related Environment Data for All VMs'
  ${All Environment Data for VM} = ${Most VM-related Environment Data for All VMs}[0]
  ${All Environment Data for VM}.'Non-System Virtual Disks'
  ${All Environment Data for VM}.'Hyper-V Virtual Network Adapter Definitions'
  ${All Environment Data for VM}.'Hyper-V Virtual Network Adapter Definitions'.cVMNetworkAdapterSettings

  ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target} = ${DHCP Server 00 Mgmt Cname}
  ${Virtual Hardware} = $ConfigurationData.'Most VM-related Environment Data for All VMs' | Where-Object -FilterScript {
    $_.'Cname of Mgmt Net IP Int on CfgTgt' -eq ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}
  }
  ${Virtual Hardware}
#>

if ($null -ne ${Virtual Hardware}) {
  ${Path of VM System Disk} = ${Virtual Hardware}.'System Disk'.DestinationPath
  ${Is System Disk Present In Hyper-V VHDs Directory at Time of MOF Compilation} = Test-Path -Path ${Path of VM System Disk}
  if (${Is System Disk Present In Hyper-V VHDs Directory at Time of MOF Compilation}) {
    #region | SIGNAL | Variable 'Hyper-V VM Signal' referencing a NON-NULL value is a signal that the virtual machine EXISTS |
    ${Hyper-V Virtual Machine} = ${Virtual Hardware}.'Hyper-V Virtual Machine'
    $_Var_Name = 'Hyper-V VM Signal'
    try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
    Set-Variable -Name $_Var_Name -Value $(
      Get-VM -VMName (${Hyper-V Virtual Machine}.Name) -ErrorAction 'SilentlyContinue'
    )
    #endregion
    if ($false) { # |$null -ne ${Hyper-V VM Signal}|    # If the Hyper-V VM has already been spun up (at time of MOF compilation) connect virtual SCSI controllers + associated VM Hard Disk Drives |
      #region | VM SCSI Controllers | The VMScsiController resource has been a problem for a long time (https://github.com/dsccommunity/HyperVDsc/issues/186) |
      ${VM SCSI Controller Index Set} = ${Virtual Hardware}.'Non-System Virtual Disks'.VMHardDiskDrive.ControllerNumber | Sort-Object | Get-Unique
      foreach (${VM SCSI Controller Index} in ${VM SCSI Controller Index Set}) {
        #region | SIGNAL | Variable 'VM SCSI Controller' referencing $null means the virtual iSCSI controller with that ControllerNumber is ABSENT |
        $_Var_Name = 'VM SCSI Controller'
        try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
        Set-Variable -Name $_Var_Name -Value $(
          Get-VMScsiController -VMName (${Hyper-V Virtual Machine}.Name) -ControllerNumber (${VM SCSI Controller Index}) -ErrorAction 'SilentlyContinue'
        )
        ${Is the Virtual SCSI Controller attached at Time of MOF Compilation?} = $null -ne ${VM SCSI Controller}
        #endregion
        if (
          #${VM SCSI Controller} -eq $null
          -not ${Is the Virtual SCSI Controller attached at Time of MOF Compilation?}
        ) {
          <#
            start msedge.exe 'https://github.com/dsccommunity/HyperVDsc/wiki/VMScsiController'
            Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMScsiController' | Set-Clipboard

            Name                 IsKey Mandatory TypeConstraint  Values
            ----                 ----- --------- --------------  ------
            ControllerNumber      True      True UInt32          {0 | 1 | 2 | 3}
            VMName                True      True String          {}
            RestartIfNeeded      False     False Boolean         {}
            Ensure               False     False String          {Present | Absent}
            PsDscRunAsCredentia1 False     False MSFT_Credential {}
            DependsOn            False     False StringArray     {}
          #>

          VMScsiController "VMScsiController $(${VM SCSI Controller Index}) ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
            ControllerNumber            =       [System.UInt32]${VM SCSI Controller Index}
            VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
            RestartIfNeeded             =       [System.Boolean]$true
            Ensure                      =       [System.String]'Present'
            #PsDscRunAsCredential       =       [PSCredential]${Hyper-V Virtual Machine}.PsDscRunAsCredential
            DependsOn                   =       ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory} # <--- Defined at 'Non-System .vhdx File-System Objects.ps1'
          }
        }
      }
      #endregion
      #region | Non-System Disks | Connect Virtual Hard Disk (VHD) files of filetype .vhdx to virtual machine as VM Hard Disk Drives |
      ${Non-System Virtual Disks} =  ${Virtual Hardware}.'Non-System Virtual Disks'
      if ($null -ne ${Non-System Virtual Disks}) {
        ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers} = [System.Collections.ArrayList]::New()
        foreach (${Non-System Virtual Disk} in ${Non-System Virtual Disks}) {
          #region | SIGNAL | Variable 'VM SCSI Controller' referencing a NON-NULL value is a signal that the virtual iSCSI controller is PRESENT and therefore VMHardDiskDrive objects are ready for attachment |
          $_Var_Name = 'VM SCSI Controller'
          try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
          Set-Variable -Name $_Var_Name -Value $(
            Get-VMScsiController -VMName (${Hyper-V Virtual Machine}.Name) -ControllerNumber (${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber) -ErrorAction 'SilentlyContinue'
          )
          ${Is the Virtual SCSI Controller attached at Time of MOF Compilation?} = $null -ne ${VM SCSI Controller}
          #endregion

          if (
            #$null -ne ${VM SCSI Controller}
            ${Is the Virtual SCSI Controller attached at Time of MOF Compilation?}
          ) {
            if (
              $null -ne ${Non-System Virtual Disk}['VMHardDiskDrive'].Path   -and `
              $null -ne ${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
            ) {
              <#
                Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMHardDiskDrive' | clip.exe

                Name                 IsKey Mandatory TypeConstraint  Values
                ----                 ----- --------- --------------  ------
                Path                  True      True String          {}
                VMName                True      True String          {}

                ControllerLocation   False     False UInt32          {}
                ControllerNumber     False     False UInt32          {0 | 1 | 2 | 3}     
                ControllerType       False     False String          {IDE | SCSI}      

                Ensure               False     False String          {Present | Absent}
                PsDscRunAsCredentia1 False     False MSFT_Credential {}
                DependsOn            False     False StringArray     {}
              #>

              <# I might have to add another layer of conditional logic. |
                This resource doesn't seem to entirely function as expected. 
              #>


              <#
                ${Most VM-related Environment Data for All VMs} = $ConfigurationData.'Most VM-related Environment Data for All VMs'
                #${All Environment Data for VM} = ${Most VM-related Environment Data for All VMs}[0]
                ${All Environment Data for VM} = ${Most VM-related Environment Data for All VMs} | Where-Object -FilterScript {
                  $_.'Cname of Mgmt Net IP Int on CfgTgt' -eq ${AD Forest Creator Mgmt Cname}
                }

                ${All Environment Data for VM}

                ${Non-System Virtual Disks} = ${All Environment Data for VM}.'Non-System Virtual Disks'
                ${Non-System Virtual Disks}[0]
                ${Non-System Virtual Disks}[0].VMHardDiskDrive
                ${Non-System Virtual Disks}[0]['VMHardDiskDrive']
                ${Non-System Virtual Disks}[4]['VMHardDiskDrive']

                ${All Environment Data for VM}.'Hyper-V Virtual Network Adapter Definitions'
                ${All Environment Data for VM}.'Hyper-V Virtual Network Adapter Definitions'.cVMNetworkAdapterSettings

                ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target} = ${DHCP Server 00 Mgmt Cname}
                ${Virtual Hardware} = $ConfigurationData.'Most VM-related Environment Data for All VMs' | Where-Object -FilterScript {
                  $_.'Cname of Mgmt Net IP Int on CfgTgt' -eq ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}
                }
                ${Virtual Hardware}


              #>



              #try {
              #  $getVMHardDiskDriveHT = @{
              #    VMName             = ${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
              #    ControllerNumber   = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
              #    ControllerLocation = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
              #    ControllerType     = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
              #    ErrorAction        = 'Stop'
              #  }
              #  Get-VMHardDiskDrive @getVMHardDiskDriveHT | Out-Null
              #} 
              #catch {
                ${Title of Resource} = ${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title
                VMHardDiskDrive ${Title of Resource} {
                  Path                      =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Path
                  VMName                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
                  ControllerNumber          =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
                  ControllerLocation        =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
                  ControllerType            =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
                  Ensure                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Ensure
                  #PsDscRunAsCredential     =      [PSCredential]${Non-System Virtual Disk}['VMHardDiskDrive'].PsDscRunAsCredential
                  #~#DependsOn                 =      ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory} # <--- Defined at 'Non-System .vhdx File-System Objects.ps1'
                  # This DependsOn is commented-out becauesCommente
                }
                ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}.Add([System.String]"[VMHardDiskDrive]${Title of Resource}") | Out-Null
                <#
                  ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}.Add(
                    [System.String]"[VMHardDiskDrive]$(${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title)"
                  ) | Out-Null
                #>
              #}
            }
          }
        }
      }
      #endregion
      #region | VMProcessor | How to enable vTPM? |
      ${vCPU in Virtual Machine} = ${Virtual Hardware}.'vCPU in Virtual Machine'
      if ($null -ne ${vCPU in Virtual Machine}) {
        if (
          $null -ne ${vCPU in Virtual Machine}.VMName
        ) {
          <#
            Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMProcessor' | clip.exe

            Name                                         IsKey Mandatory TypeConstraint  Values
            ----                                         ----- --------- --------------  ------
            VMName                                        True      True String          {}

            CompatibilityForMigrationEnabled             False     False Boolean         {}
            CompatibilityForOlderOperatingSystemsEnabled False     False Boolean         {}
            EnableHostResourceProtection                 False     False Boolean         {}
            ExposeVirtualizationExtensions               False     False Boolean         {}
            HwThreadCountPerCore                         False     False UInt64          {}
            Maximum                                      False     False UInt64          {}
            MaximumCountPerNumaNode                      False     False UInt32          {}
            MaximumCountPerNumaSocket                    False     False UInt32          {}
            RelativeWeight                               False     False UInt32          {}
            Reserve                                      False     False UInt64          {}
            ResourcePoolName                             False     False String          {}
            RestartIfNeeded                              False     False Boolean         {}

            PsDscRunAsCredential                         False     False MSFT_Credential {}
            DependsOn                                    False     False StringArray     {}
          #>

          VMProcessor ${vCPU in Virtual Machine}.Resource_Title {
            VMName                                          = [System.String]${vCPU in Virtual Machine}.VMName
            # Limits virtual processor features to enhance compatibility when migrating the VM to another host.
            CompatibilityForMigrationEnabled                = [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForMigrationEnabled
            # Limits virtual processor features to enhance compatibility with older OS.
            CompatibilityForOlderOperatingSystemsEnabled    = [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForOlderOperatingSystemsEnabled
            # Host Resource Protection (HRP) prevents VMs from using too many system resources by tracking excessive levels of activity. When monitoring detects an unusually high activity level in a VM, HRP throttles the amount of resources the VM consumes. 
            EnableHostResourceProtection                    = [System.Boolean]${vCPU in Virtual Machine}.EnableHostResourceProtection
            # Enables nested virtualization that a virtualized Hyper-V host requires. 
            ExposeVirtualizationExtensions                  = [System.Boolean]${vCPU in Virtual Machine}.ExposeVirtualizationExtensions 
            # Thread count per processor core.
            HwThreadCountPerCore                            = [System.UInt64]${vCPU in Virtual Machine}.HwThreadCountPerCore
            # Max percentage of resources available to the VM processor. 
            Maximum                                         = [System.UInt64]${vCPU in Virtual Machine}.Maximum
            # Max number of processors per NUMA node for the VM.
            MaximumCountPerNumaNode                         = [System.UInt32]${vCPU in Virtual Machine}.MaximumCountPerNumaNode
            # Max number of sockets per NUMA node to be configured for the VM
            MaximumCountPerNumaSocket                       = [System.UInt32]${vCPU in Virtual Machine}.MaximumCountPerNumaSocket
            # Priority of physical computer's processing power allocated to this VM relative to other VMs. Range = 1-10000.
            RelativeWeight                                  = [System.UInt32]${vCPU in Virtual Machine}.RelativeWeight
            # Percentage of processor resources reserved for this VM. Range = 1-100.
            Reserve                                         = [System.UInt64]${vCPU in Virtual Machine}.Reserve
            # Name of the processor resource pool to be used.
            ResourcePoolName                                = [System.String]${vCPU in Virtual Machine}.ResourcePoolName
            # $True means shutdowns and restarts are allowed for the VM when needed for property changes.    
            RestartIfNeeded                                 = [System.Boolean]${vCPU in Virtual Machine}.RestartIfNeeded
            #PsDscRunAsCredential                           = [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
            #DependsOn                                      = ${Dependency Delete Default NIC}
            #DependsOn                                      = ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
            DependsOn                                       = ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}
          }
          ${Dependency VMProcessor} = [System.String[]]@("[VMProcessor]$(${vCPU in Virtual Machine}.Resource_Title)")
        }
      }
      #endregion
      #region | Networking |
      ${Hyper-V Virtual Network Adapter Definitions} = ${Virtual Hardware}.'Hyper-V Virtual Network Adapter Definitions'
      foreach (${Virtual Network Adapter Definition} in ${Hyper-V Virtual Network Adapter Definitions}) {
        ${State of DHCP Client on IPv4 Interface-VM ON} = [System.String]${Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
        #region | VMNetworkAdapter |
        $VMNetworkAdapter = ${Virtual Network Adapter Definition}.VMNetworkAdapter
        if ($null -ne $VMNetworkAdapter) {
          if (
            $null -ne $VMNetworkAdapter.Id         -and `
            $null -ne $VMNetworkAdapter.Name       -and `
            $null -ne $VMNetworkAdapter.SwitchName -and `
            $null -ne $VMNetworkAdapter.VMName
          ) {
            <#
              Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMNetworkAdapter' | clip.exe

              Name                 IsKey Mandatory TypeConstraint                  Values
              ----                 ----- --------- --------------                  ------
              Id                    True      True String                          {}
              Name                 False      True String                          {}
              SwitchName           False      True String                          {}
              VMName               False      True String                          {}

              MacAddress           False     False String                          {}
              NetworkSetting       False     False VMNetworkAdapterNetworkSettings {}
              VlanId               False     False String                          {}

              Ensure               False     False String                          {Present | Absent}
              PsDscRunAsCredentia1 False     False MSFT_Credential                 {}
              #DependsOn            False     False StringArray                     {}
            #>

            switch (${State of DHCP Client on IPv4 Interface-VM ON}) {
              'Enabled' {
                VMNetworkAdapter $VMNetworkAdapter.Resource_Title {
                  Id                       =    [System.String]$VMNetworkAdapter.Id
                  Name                     =    [System.String]$VMNetworkAdapter.Name
                  SwitchName               =    [System.String]$VMNetworkAdapter.SwitchName
                  VMName                   =    [System.String]$VMNetworkAdapter.VMName
                  MacAddress               =    [System.String]$VMNetworkAdapter.MacAddress
                  VlanId                   =    [System.String]$VMNetworkAdapter.VlanId
                  Ensure                   =    [System.String]$VMNetworkAdapter.Ensure
                  #PsDscRunAsCredential    =    [PSCredential]$VMNetworkAdapter.PsDscRunAsCredential
                  #DependsOn                =    ${Dependency VMProcessor}
                }
                ${Dependency VMNetworkAdapter} = [System.String[]]@(
                  "[VMNetworkAdapter]$($VMNetworkAdapter.Resource_Title)"
                )
              }
              'Disabled' {
                VMNetworkAdapter $VMNetworkAdapter.Resource_Title {
                  Id                       =    [System.String]$VMNetworkAdapter.Id
                  Name                     =    [System.String]$VMNetworkAdapter.Name
                  SwitchName               =    [System.String]$VMNetworkAdapter.SwitchName
                  VMName                   =    [System.String]$VMNetworkAdapter.VMName
                  MacAddress               =    [System.String]$VMNetworkAdapter.MacAddress
                  NetworkSetting           =    VMNetworkAdapterNetworkSettings {
                    Subnet         = [System.String]$VMNetworkAdapter.NetworkSetting.Subnet
                    DefaultGateway = [System.String]$VMNetworkAdapter.NetworkSetting.DefaultGateway
                    DnsServer      = [System.String]$VMNetworkAdapter.NetworkSetting.DnsServer
                    IpAddress      = [System.String]$VMNetworkAdapter.NetworkSetting.IpAddress
                  }
                  VlanId                   =    [System.String]$VMNetworkAdapter.VlanId
                  Ensure                   =    [System.String]$VMNetworkAdapter.Ensure
                  #PsDscRunAsCredential    =    [PSCredential]$VMNetworkAdapter.PsDscRunAsCredential
                  #DependsOn                =    ${Dependency VMProcessor}
                }
                ${Dependency VMNetworkAdapter} = [System.String[]]@(
                  "[VMNetworkAdapter]$($VMNetworkAdapter.Resource_Title)"
                )
              }
            }
          }
        }
        #endregion
        #region | cVMNetworkAdapterSettings |
        $cVMNetworkAdapterSettings = ${Virtual Network Adapter Definition}.cVMNetworkAdapterSettings
        if ($null -ne $cVMNetworkAdapterSettings) {
          if (
            $null -ne $cVMNetworkAdapterSettings.Id         -and `
            $null -ne $cVMNetworkAdapterSettings.Name       -and `
            $null -ne $cVMNetworkAdapterSettings.SwitchName -and `
            $null -ne $cVMNetworkAdapterSettings.VMName
          ) {
            <#
              start msedge.exe 'https://github.com/rchaganti/DSCResources/tree/master/cHyper-V'
              Get-DscResourceProperty.ps1 -ModuleName 'cHyper-V' -ResourceName 'cVMNetworkAdapterSettings' | clip.exe

              Name                     IsKey Mandatory TypeConstraint  Values
              ----                     ----- --------- --------------  ------
              Id                        True      True String          {}
              Name                     False      True String          {}
              SwitchName               False      True String          {}
              VMName                   False      True String          {}

              AllowTeaming             False     False String          {On | Off}
              DeviceNaming             False     False String          {On | Off}
              DhcpGuard                False     False String          {On | Off}
              IeeePriorityTag          False     False String          {On | Off}
              MacAddressSpoofing       False     False String          {On | Off}
              MaximumBandwidth         False     False UInt64          {}
              MinimumBandwidthAbsolute False     False UInt32          {}
              MinimumBandwidthWeight   False     False UInt32          {}
              PortMirroring            False     False String          {None | Source | Destination}
              RouterGuard              False     False String          {On | Off}
              VmqWeight                False     False UInt32          {}

              PsDscRunAsCredentia1     False     False MSFT_Credential {}
              #DependsOn                False     False StringArray     {}
            #>

            cVMNetworkAdapterSettings $cVMNetworkAdapterSettings.Resource_Title {
              Id                           =    [System.String]$cVMNetworkAdapterSettings.Id
              Name                         =    [System.String]$cVMNetworkAdapterSettings.Name
              SwitchName                   =    [System.String]$cVMNetworkAdapterSettings.SwitchName
              VMName                       =    [System.String]$cVMNetworkAdapterSettings.VMName
              AllowTeaming                 =    [System.String]$cVMNetworkAdapterSettings.AllowTeaming
              DeviceNaming                 =    [System.String]$cVMNetworkAdapterSettings.DeviceNaming
              DhcpGuard                    =    [System.String]$cVMNetworkAdapterSettings.DhcpGuard
              IeeePriorityTag              =    [System.String]$cVMNetworkAdapterSettings.IeeePriorityTag
              MacAddressSpoofing           =    [System.String]$cVMNetworkAdapterSettings.MacAddressSpoofing
              #MaximumBandwidth            =    [System.UInt64]$cVMNetworkAdapterSettings.#MaximumBandwidth
              #MinimumBandwidthAbsolute    =    [System.UInt32]$cVMNetworkAdapterSettings.#MinimumBandwidthAbsolute
              #MinimumBandwidthWeight      =    [System.UInt32]$cVMNetworkAdapterSettings.#MinimumBandwidthWeight
              RouterGuard                  =    [System.String]$cVMNetworkAdapterSettings.RouterGuard
              PortMirroring                =    [System.String]$cVMNetworkAdapterSettings.PortMirroring
              #VmqWeight                   =    [System.UInt32]$cVMNetworkAdapterSettings.VmqWeight
              #PsDscRunAsCredential        =    [PSCredential]$cVMNetworkAdapterSettings.PsDscRunAsCredential
              DependsOn                    =    [System.String[]]@("[VMNetworkAdapter]$($VMNetworkAdapter.Resource_Title)")
            }
          }
        }
        #endregion
        #region | cVMNetworkAdapterVlan |
        $cVMNetworkAdapterVlan = ${Virtual Network Adapter Definition}.cVMNetworkAdapterVlan
        if ($null -ne $cVMNetworkAdapterVlan) {
          if (
            $null -ne $cVMNetworkAdapterVlan.Id     -and `
            $null -ne $cVMNetworkAdapterVlan.Name   -and `
            $null -ne $cVMNetworkAdapterVlan.VMName
          ) {
            <#
              start msedge.exe 'https://github.com/rchaganti/DSCResources/tree/master/cHyper-V'
              Get-DscResourceProperty.ps1 -ModuleName 'cHyper-V' -ResourceName 'cVMNetworkAdapterVlan' | clip.exe

              Name                 IsKey Mandatory TypeConstraint  Values
              ----                 ----- --------- --------------  ------
              Id                    True      True String          {}
              Name                 False      True String          {}
              VMName               False      True String          {}

              AdapterMode          False     False String          {Access | Communnity | Isolated | Promiscuous | Trunk | Untagged}
              AllowedVlanIdList    False     False String          {}
              NativeVlanId         False     False UInt32          {}
              PrimaryVlanId        False     False UInt32          {}
              SecondaryVlanId      False     False UInt32          {}
              SecondaryVlanIdList  False     False String          {}
              VlanId               False     False UInt32          {}

              PsDscRunAsCredentia1 False     False MSFT_Credential {}
              DependsOn            False     False StringArray     {}
            #>

            <#
              cVMNetworkAdapterVlan $cVMNetworkAdapterVlan.Resource_Title {
                Id                         =      [System.String]$cVMNetworkAdapterVlan.Id
                Name                       =      [System.String]$cVMNetworkAdapterVlan.Name
                VMName                     =      [System.String]$cVMNetworkAdapterVlan.VMName
                AdapterMode                =      [System.String]$cVMNetworkAdapterVlan.AdapterMode
                #AllowedVlanIdList         =      [System.String]$cVMNetworkAdapterVlan.AllowedVlanIdList
                #NativeVlanId              =      [System.UInt32]$cVMNetworkAdapterVlan.NativeVlanId
                #PrimaryVlanId             =      [System.UInt32]$cVMNetworkAdapterVlan.PrimaryVlanId
                #SecondaryVlanId           =      [System.UInt32]$cVMNetworkAdapterVlan.SecondaryVlanId
                #SecondaryVlanIdList       =      [System.String]$cVMNetworkAdapterVlan.SecondaryVlanIdList
                VlanId                     =      [System.UInt32]$cVMNetworkAdapterVlan.VlanId
                #PsDscRunAsCredential      =      [PSCredential]$cVMNetworkAdapterVlan.PsDscRunAsCredential
                DependsOn                  =      [System.String[]]@("[cVMNetworkAdapterSettings]$($cVMNetworkAdapterSettings.Resource_Title)")
              }
            #>
          }
        }
        #endregion
      }
      #endregion
      #region | Ensure the default NIC that the VMHyperV DSC Resource provides is DELETED |
      if ($null -ne ${Hyper-V Virtual Machine}) {
        $Resource_Title = "Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}"
        VMNetworkAdapter $Resource_Title {
          Id         = "Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}"
          Name       = 'Network Adapter'
          SwitchName = ${Hyper-V Virtual Machine}.SwitchName
          VMName     = ${Hyper-V Virtual Machine}.Name
          Ensure     = 'Absent'
          DependsOn  = ${Dependency VMProcessor}
        }
        ${Dependency Delete Default NIC} = [System.String[]]@("[VMNetworkAdapter]Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}")
      }
      #endregion
      #region | The Hyper-V VM |
      if ($null -ne ${Hyper-V Virtual Machine}) {
        if (
          $null -ne ${Hyper-V Virtual Machine}.Name    -and `
          $null -ne ${Hyper-V Virtual Machine}.VhdPath
        ) {
          <#
            Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMHyperV' | clip.exe

            Name                        IsKey Mandatory TypeConstraint  Values
            ----                        ----- --------- --------------  ------
            Name                         True      True String          {}
            VhdPath                     False      True String          {}

            AutomaticCheckpointsEnabled False     False Boolean         {}
            EnableGuestService          False     False Boolean         {}
            Generation                  False     False UInt32          {}
            MACAddress                  False     False StringArray     {}
            MaximumMemory               False     False UInt64          {}
            MinimumMemory               False     False UInt64          {}
            Notes                       False     False String          {}
            Path                        False     False String          {}
            ProcessorCount              False     False UInt32          {}
            RestartIfNeeded             False     False Boolean         {}
            SecureBoot                  False     False Boolean         {}
            StartupMemory               False     False UInt64          {}
            State                       False     False String          {Running | Paused | Off}
            SwitchName                  False     False StringArray     {}
            WaitForIP                   False     False Boolean         {}

            Ensure                      False     False String          {Present | Absent}

            PsDscRunAsCredentia1        False     False MSFT_Credential {}
            DependsOn                   False     False StringArray     {}
          #>

          VMHyperV ${Hyper-V Virtual Machine}.Resource_Title {
            Name                                =         [System.String]${Hyper-V Virtual Machine}.Name
            VhdPath                             =         [System.String]${Hyper-V Virtual Machine}.VhdPath
            State                               =         [System.String]${Hyper-V Virtual Machine}.State
            AutomaticCheckpointsEnabled         =         [System.Boolean]${Hyper-V Virtual Machine}.AutomaticCheckpointsEnabled
            EnableGuestService                  =         [System.Boolean]${Hyper-V Virtual Machine}.EnableGuestService
            Generation                          =         [System.UInt32]${Hyper-V Virtual Machine}.Generation
            MaximumMemory                       =         [System.UInt64]${Hyper-V Virtual Machine}.MaximumMemory
            MinimumMemory                       =         [System.UInt64]${Hyper-V Virtual Machine}.MinimumMemory
            StartupMemory                       =         [System.UInt64]${Hyper-V Virtual Machine}.StartupMemory
            Notes                               =         [System.String]${Hyper-V Virtual Machine}.Notes
            Path                                =         [System.String]${Hyper-V Virtual Machine}.Path
            ProcessorCount                      =         [System.UInt32]${Hyper-V Virtual Machine}.ProcessorCount
            RestartIfNeeded                     =         [System.Boolean]${Hyper-V Virtual Machine}.RestartIfNeeded
            WaitForIP                           =         [System.Boolean]${Hyper-V Virtual Machine}.WaitForIP
            SecureBoot                          =         [System.Boolean]${Hyper-V Virtual Machine}.SecureBoot
            SwitchName                          =         [System.String[]]${Hyper-V Virtual Machine}.SwitchName
            Ensure                              =         [System.String]${Hyper-V Virtual Machine}.Ensure
            #PsDscRunAsCredential               =         [PSCredential]${Hyper-V Virtual Machine}.PsDscRunAsCredential
            #DependsOn                          =         ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}
            #DependsOn                          =         ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
            #DependsOn                           =         ${Dependency Delete Default NIC}
          }
          #${Dependency Hyper-V Virtual Machine-State is ON} = [System.String[]]@("[VMHyperV]$(${Hyper-V Virtual Machine}.Resource_Title)")
        }
      }
      #endregion
    } else { # |${Hyper-V VM Signal} -eq $null|         # Otherwise, if VM has *NOT* been spun up (at time of MOF compilation), then create the VM with State = OFF |
      #region | The Hyper-V VM |
      ${Hyper-V Virtual Machine} = ${Virtual Hardware}.'Hyper-V Virtual Machine'
      if ($null -ne ${Hyper-V Virtual Machine}) {
        VMHyperV ${Hyper-V Virtual Machine}.Resource_Title {
          # Name of the virtual machine does NOT need to match the name of the guest OS! 
          Name                        =    [System.String]${Hyper-V Virtual Machine}.Name
          VhdPath                     =    [System.String]${Hyper-V Virtual Machine}.VhdPath

          #State                      =    [System.String]${Hyper-V Virtual Machine}.State
          State                       =    [System.String]'Off'

          # Checkpoints and domain controllers DO NOT MIX!  
          AutomaticCheckpointsEnabled =    [System.Boolean]${Hyper-V Virtual Machine}.AutomaticCheckpointsEnabled

          # Figure out how to disable time synchronization with the Hyper-V Host. 
          EnableGuestService          =    [System.Boolean]${Hyper-V Virtual Machine}.EnableGuestService

          MaximumMemory               =    [System.UInt64]${Hyper-V Virtual Machine}.MaximumMemory
          MinimumMemory               =    [System.UInt64]${Hyper-V Virtual Machine}.MinimumMemory
          StartupMemory               =    [System.UInt64]${Hyper-V Virtual Machine}.StartupMemory

          # For more information on the Notes attribute of Hyper-V VMs, visit  start msedge.exe 'https://virtualizationdojo.com/hyper-v/vm-notes-powershell/'
          Notes                       =    [System.String]${Hyper-V Virtual Machine}.Notes

          # Experience has shown that there's no real benefit to changing the value of (Get-VMHost).VirtualMachinePath
          Path                        =    [System.String]${Hyper-V Virtual Machine}.Path
          
          # Two virtual CPUs should be enough for the vast majority of workloads
          ProcessorCount              =    [System.UInt32]${Hyper-V Virtual Machine}.ProcessorCount
          SecureBoot                  =    [System.Boolean]${Hyper-V Virtual Machine}.SecureBoot
          Generation                  =    [System.UInt32]${Hyper-V Virtual Machine}.Generation
          RestartIfNeeded             =    [System.Boolean]${Hyper-V Virtual Machine}.RestartIfNeeded
          
          # Our environment relies heavily on automatic IP config via DHCP. Only DNS servers and DHCP servers will receive a static IP. # NOTE: a DC that doesn't respond to queries from DNS clients is NOT a DNS server, and will therefore NOT have any static IP cfg on its NIC! 
          WaitForIP                   =    [System.Boolean]${Hyper-V Virtual Machine}.WaitForIP
          SwitchName                  =    [System.String[]]${Hyper-V Virtual Machine}.SwitchName

          Ensure                      =    [System.String]${Hyper-V Virtual Machine}.Ensure
          #PsDscRunAsCredential       =    [PSCredential]${Hyper-V Virtual Machine}.PsDscRunAsCredential
          DependsOn                   =    ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory} # <--- Defined at 'Non-System .vhdx File-System Objects.ps1'
        }
        ${Dependency Hyper-V Virtual Machine-State is OFF} = [System.String[]]@("[VMHyperV]$(${Hyper-V Virtual Machine}.Resource_Title)")
      }
      #endregion
      #region | Ensure the default NIC that the VMHyperV DSC Resource provides is DELETED |
      if ($null -ne ${Hyper-V Virtual Machine}) {
        VMNetworkAdapter "Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
          Id         = "Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}"
          Name       = 'Network Adapter'
          SwitchName = ${Hyper-V Virtual Machine}.SwitchName
          VMName     = ${Hyper-V Virtual Machine}.Name
          Ensure     = 'Absent'
          DependsOn  = ${Dependency Hyper-V Virtual Machine-State is OFF}
        }
        ${Dependency Delete Default NIC} = [System.String[]]@("[VMNetworkAdapter]Delete Default NIC ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}")
      }
      #endregion
      #region | VMProcessor | How to enable vTPM? |
      ${vCPU in Virtual Machine} = ${Virtual Hardware}.'vCPU in Virtual Machine'
      if ($null -ne ${vCPU in Virtual Machine}) {
        VMProcessor ${vCPU in Virtual Machine}.Resource_Title {
          VMName                                            =        [System.String]${vCPU in Virtual Machine}.VMName # Specifies the name of the virtual machine on which the processor is to be configured. 
          CompatibilityForMigrationEnabled                  =        [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForMigrationEnabled # Specifies whether the virtual processors features are to be limited for compatibility when migrating the virtual machine to another host.
          CompatibilityForOlderOperatingSystemsEnabled      =        [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForOlderOperatingSystemsEnabled # Specifies whether the virtual processorÃƒÆ’Ã†â€™Ãƒâ€šÃ‚Â¢ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¡Ãƒâ€šÃ‚Â¬ÃƒÆ’Ã‚Â¢ÃƒÂ¢Ã¢â€šÂ¬Ã…Â¾Ãƒâ€šÃ‚Â¢s features are to be limited for compatibility with older operating systems.
          EnableHostResourceProtection                      =        [System.Boolean]${vCPU in Virtual Machine}.EnableHostResourceProtection # Host Resource Protection (HRP) prevents VMs from using too many system resources by tracking excessive levels of activity. When monitoring detects an unusually high activity level in a VM, HRP throttles the amount of resources the VM consumes. 
          ExposeVirtualizationExtensions                    =        [System.Boolean]${vCPU in Virtual Machine}.ExposeVirtualizationExtensions # Specifies whether nested virtualization is enabled. Enable if the Hyper-V VM is to be a virtualized Hyper-V host. 
          HwThreadCountPerCore                              =        [System.UInt64]${vCPU in Virtual Machine}.HwThreadCountPerCore # Thread count per processor core.
          Maximum                                           =        [System.UInt64]${vCPU in Virtual Machine}.Maximum # Max percentage of resources available to the virtual machine processor. 
          MaximumCountPerNumaNode                           =        [System.UInt32]${vCPU in Virtual Machine}.MaximumCountPerNumaNode # Max number of processors per NUMA node for the virtual machine.
          MaximumCountPerNumaSocket                         =        [System.UInt32]${vCPU in Virtual Machine}.MaximumCountPerNumaSocket # Max number of sockets per NUMA node to be configured for the VM
          RelativeWeight                                    =        [System.UInt32]${vCPU in Virtual Machine}.RelativeWeight # Priority of physical computer's processing power allocated to this VM relative to other VMs. Range = 1-10000.
          Reserve                                           =        [System.UInt64]${vCPU in Virtual Machine}.Reserve # Percentage of processor resources reserved for this VM. Range = 1-100.
          ResourcePoolName                                  =        [System.String]${vCPU in Virtual Machine}.ResourcePoolName # Name of the processor resource pool to be used.
          RestartIfNeeded                                   =        [System.Boolean]${vCPU in Virtual Machine}.RestartIfNeeded # $True means shutdowns and restarts are allowed for the VM when needed for property changes.    
          #PsDscRunAsCredential                             =        [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
          DependsOn                                         =        ${Dependency Delete Default NIC}
        }
        ${Dependency VMProcessor} = [System.String[]]@("[VMProcessor]$(${vCPU in Virtual Machine}.Resource_Title)")
      }
      #endregion
      #region | VM SCSI Controllers | The VMScsiController resource has been a problem for a long time (https://github.com/dsccommunity/HyperVDsc/issues/186) |
      <#
        ${VM SCSI Controller Index Set} = ${Virtual Hardware}.'Non-System Virtual Disks'.VMHardDiskDrive.ControllerNumber | Sort-Object | Get-Unique

        foreach (${VM SCSI Controller Index} in ${VM SCSI Controller Index Set}) {
          #region | SIGNAL | Variable 'VM SCSI Controller' referencing $null means the virtual iSCSI controller with that ControllerNumber is ABSENT |
          $_Var_Name = 'VM SCSI Controller'
          try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
          Set-Variable -Name $_Var_Name -Value $(
            Get-VMScsiController -VMName (${Hyper-V Virtual Machine}.Name) -ControllerNumber (${VM SCSI Controller Index}) -ErrorAction 'SilentlyContinue'
          )
          #endregion
          if (${VM SCSI Controller} -eq $null) {
            VMScsiController "VMScsiController $(${VM SCSI Controller Index}) ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
              ControllerNumber            =       [System.UInt32]${VM SCSI Controller Index}
              VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
              RestartIfNeeded             =       [System.Boolean]$true
              Ensure                      =       [System.String]'Present'
              #PsDscRunAsCredential       =       [PSCredential]${Hyper-V Virtual Machine}.PsDscRunAsCredential
              #DependsOn                   =       ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory} # <--- Defined at 'Non-System .vhdx File-System Objects.ps1'
            }
          }
        }
      #>
      ${Dependencys Attach 3 vSCSI Controllers} = [System.Collections.ArrayList]::New()
      (1..3) | ForEach-Object -Process {
        ${Resource-Title} = "VMScsiController $($_) ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}"
        VMScsiController ${Resource-Title} {
          ControllerNumber            =       [System.UInt32]$($_)
          VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
          RestartIfNeeded             =       $true
          Ensure                      =       [System.String]'Present'
          #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
          DependsOn                   =       ${Dependency VMProcessor}
        }
        ${Dependencys Attach 3 vSCSI Controllers}.Add(
          [System.String]"[VMScsiController]${Resource-Title}"
        ) | Out-Null
      }
      <#
        VMScsiController "VMScsiController 1 ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
          ControllerNumber            =       [System.UInt32]1
          VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
          RestartIfNeeded             =       $true
          Ensure                      =       [System.String]'Present'
          #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
          DependsOn                   =       ${Dependency VMProcessor}
        }
        VMScsiController "VMScsiController 2 ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
          ControllerNumber            =       [System.UInt32]2
          VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
          RestartIfNeeded             =       $true
          Ensure                      =       [System.String]'Present'
          #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
          DependsOn                   =       ${Dependency VMProcessor}
        }
        VMScsiController "VMScsiController 3 ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target}" {
          ControllerNumber            =       [System.UInt32]3
          VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
          RestartIfNeeded             =       $true
          Ensure                      =       [System.String]'Present'
          #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
          DependsOn                   =       ${Dependency VMProcessor}
        }
      #>
      #endregion
      #region | Non-System Disks | Virtual Hard Disk (VHD) files of filetype .vhdx |
      ${Non-System Virtual Disks} =  ${Virtual Hardware}.'Non-System Virtual Disks'
      if ($null -ne ${Non-System Virtual Disks}) {
        ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers} = [System.Collections.ArrayList]::New()
        foreach (${Non-System Virtual Disk} in ${Non-System Virtual Disks}) {
          #region | SIGNAL | Variable 'VM SCSI Controller' referencing a NON-NULL value is a signal that the virtual iSCSI controller is PRESENT and therefore VMHardDiskDrive objects are ready for attachment |
          $_Var_Name = 'VM SCSI Controller'
          try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
          Set-Variable -Name $_Var_Name -Value $(
            Get-VMScsiController -VMName (${Hyper-V Virtual Machine}.Name) -ControllerNumber (${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber) -ErrorAction 'SilentlyContinue'
          )
          #endregion

          if ($null -ne ${VM SCSI Controller}) {
            if (
              $null -ne ${Non-System Virtual Disk}['VMHardDiskDrive'].Path   -and `
              $null -ne ${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
            ) {
              <#
                Get-DscResourceProperty.ps1 -ModuleName 'HyperVDsc' -ResourceName 'VMHardDiskDrive' | clip.exe

                Name                 IsKey Mandatory TypeConstraint  Values
                ----                 ----- --------- --------------  ------
                Path                  True      True String          {}
                VMName                True      True String          {}

                ControllerLocation   False     False UInt32          {}
                ControllerNumber     False     False UInt32          {0 | 1 | 2 | 3}     
                ControllerType       False     False String          {IDE | SCSI}      

                Ensure               False     False String          {Present | Absent}
                PsDscRunAsCredentia1 False     False MSFT_Credential {}
                #DependsOn            False     False StringArray     {}
              #>

              <# I might have to add another layer of conditional logic. |
                This resource doesn't seem to entirely function as expected. 
              #>

              #try {
              #  $getVMHardDiskDriveHT = @{
              #    VMName             = ${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
              #    ControllerNumber   = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
              #    ControllerLocation = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
              #    ControllerType     = ${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
              #    ErrorAction        = 'Stop'
              #  }
              #  Get-VMHardDiskDrive @getVMHardDiskDriveHT | Out-Null
              #} 
              #catch {
                ${Resource Title} = ${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title
                VMHardDiskDrive ${Resource Title} {
                  Path                      =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Path
                  VMName                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
                  ControllerNumber          =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
                  ControllerLocation        =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
                  ControllerType            =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
                  Ensure                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Ensure
                  #PsDscRunAsCredential     =      [PSCredential]${Non-System Virtual Disk}['VMHardDiskDrive'].PsDscRunAsCredential
                  DependsOn                 =      ${Dependencys Attach 3 vSCSI Controllers} # ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
                }
                ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}.Add(
                  [System.String]"[VMHardDiskDrive]${Resource Title}"
                ) | Out-Null
              #}
            }
          }
        }
      }

      <#
        ${Non-System Virtual Disks} =  ${Virtual Hardware}.'Non-System Virtual Disks'
        if ($null -ne ${Non-System Virtual Disks}) {
          ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers} = [System.Collections.ArrayList]::New()
          foreach (${Non-System Virtual Disk} in ${Non-System Virtual Disks}) {
            VMHardDiskDrive ${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title {
              Path                        =        [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Path
              VMName                      =        [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
              ControllerNumber            =        [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
              ControllerLocation          =        [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
              ControllerType              =        [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
              Ensure                      =        [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Ensure
              #PsDscRunAsCredential       =        [PSCredential]${Non-System Virtual Disk}['VMHardDiskDrive'].PsDscRunAsCredential
              #DependsOn                  =        [System.String[]]@("[VMProcessor]$(${vCPU in Virtual Machine}.Resource_Title)")
              #DependsOn                  =        ${Dependencys Virtual SCSI Controllers}
              #DependsOn                   =        ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
            }

            ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}.Add(
              [System.String]"[VMHardDiskDrive]$(${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title)"
            ) | Out-Null
          }
        }
      #>


      #endregion








      #region | Networking (the hard part) |
      <#
        ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM} = ${DSC WebServer Mgmt Cname};
      #>

      $ConfigurationData.AllNodes `
      | Select-Object -PipelineVariable 'OS Instance HT' `
      | Where-Object -FilterScript {${OS Instance HT}.NodeMgmtCname -eq ${Value of DNS CNAME Resource Record associated with Management Net IP Interface on Configuration Target VM}} `
      | ForEach-Object -Process {
        ${OS Instance HT}.'Network Refined v2'.'Adapters Config' | Select-Object -PipelineVariable 'Adapter Config' | ForEach-Object -Process {
          ${Synthetic Network Hardware Hashtable} = ${Adapter Config}.'Synthetic Network Hardware Hashtable'

          ${State of DHCP Client on IPv4 Interface} = ${Synthetic Network Hardware Hashtable}['State of DHCP Client on IPv4 Interface']
          ${Virtual Machine Network Adapter}        = ${Synthetic Network Hardware Hashtable}['Virtual Machine Network Adapter']
          ${Settings on VM Network Adapter}         = ${Synthetic Network Hardware Hashtable}['Settings on VM Network Adapter']
          ${VLAN Connections for VMNetworkAdapter}  = ${Synthetic Network Hardware Hashtable}['VLAN Connections for VMNetworkAdapter']
        }
      }




      ${Hyper-V Virtual Network Adapter Definitions} = ${Virtual Hardware}.'Hyper-V Virtual Network Adapter Definitions'
      foreach (${Virtual Network Adapter Definition} in ${Hyper-V Virtual Network Adapter Definitions}) {
        ${State of DHCP Client on IPv4 Interface-VM OFF} = [System.String]${Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
        #region | VMNetworkAdapter |
        $VMNetworkAdapter = ${Virtual Network Adapter Definition}.VMNetworkAdapter
        if ($null -ne $VMNetworkAdapter) {
          if (
            $null -ne $VMNetworkAdapter.Id         -and `
            $null -ne $VMNetworkAdapter.Name       -and `
            $null -ne $VMNetworkAdapter.SwitchName -and `
            $null -ne $VMNetworkAdapter.VMName
          ) {
            #$Resource__Title = $VMNetworkAdapter.Resource_Title
            $Resource__Title = ${Hyper-V Virtual Machine}.Resource_Title + ' ' + $VMNetworkAdapter.Resource_Title
            switch (${State of DHCP Client on IPv4 Interface-VM OFF}) {
              'Enabled' {
                VMNetworkAdapter $Resource__Title {
                  Id                       =    [System.String]$VMNetworkAdapter.Id
                  Name                     =    [System.String]$VMNetworkAdapter.Name
                  SwitchName               =    [System.String]$VMNetworkAdapter.SwitchName
                  VMName                   =    [System.String]$VMNetworkAdapter.VMName
                  MacAddress               =    [System.String]$VMNetworkAdapter.MacAddress
                  VlanId                   =    [System.String]$VMNetworkAdapter.VlanId
                  Ensure                   =    [System.String]$VMNetworkAdapter.Ensure
                  #PsDscRunAsCredential    =    [PSCredential]$VMNetworkAdapter.PsDscRunAsCredential
                  #~#DependsOn                =    ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}
                  #DependsOn                =    ${Dependency Hyper-V Virtual Machine-State is OFF}
                }

                ${Dependency VMNetworkAdapter} = [System.String[]]@("[VMNetworkAdapter]$($Resource__Title)")
              }
              'Disabled' {
                VMNetworkAdapter $Resource__Title {
                  Id                       =    [System.String]$VMNetworkAdapter.Id
                  Name                     =    [System.String]$VMNetworkAdapter.Name
                  SwitchName               =    [System.String]$VMNetworkAdapter.SwitchName
                  VMName                   =    [System.String]$VMNetworkAdapter.VMName
                  MacAddress               =    [System.String]$VMNetworkAdapter.MacAddress
                  NetworkSetting           =    VMNetworkAdapterNetworkSettings {
                    Subnet            =    [System.String]$VMNetworkAdapter.NetworkSetting.Subnet
                    DefaultGateway    =    [System.String]$VMNetworkAdapter.NetworkSetting.DefaultGateway
                    DnsServer         =    [System.String]$VMNetworkAdapter.NetworkSetting.DnsServer
                    IpAddress         =    [System.String]$VMNetworkAdapter.NetworkSetting.IpAddress
                  }
                  VlanId                   =    [System.String]$VMNetworkAdapter.VlanId
                  Ensure                   =    [System.String]$VMNetworkAdapter.Ensure
                  #PsDscRunAsCredential    =    [PSCredential]$VMNetworkAdapter.PsDscRunAsCredential
                  #~#DependsOn                =    ${Dependencys Attach Non-System VM Hard Disk Drives to vSCSI Controllers}
                  #DependsOn                =    ${Dependency Hyper-V Virtual Machine-State is OFF}
                }

                ${Dependency VMNetworkAdapter} = [System.String[]]@(
                  "[VMNetworkAdapter]$($Resource__Title)"
                )
              }
            }
          }
        }
        #endregion
        #region | cVMNetworkAdapterSettings |
        $cVMNetworkAdapterSettings = ${Virtual Network Adapter Definition}.cVMNetworkAdapterSettings
        if ($null -ne $cVMNetworkAdapterSettings) {
          if (
            $null -ne $cVMNetworkAdapterSettings.Id         -and `
            $null -ne $cVMNetworkAdapterSettings.Name       -and `
            $null -ne $cVMNetworkAdapterSettings.SwitchName -and `
            $null -ne $cVMNetworkAdapterSettings.VMName
          ) {
            cVMNetworkAdapterSettings $cVMNetworkAdapterSettings.Resource_Title {
              Id                           =    [System.String]$cVMNetworkAdapterSettings.Id
              Name                         =    [System.String]$cVMNetworkAdapterSettings.Name
              SwitchName                   =    [System.String]$cVMNetworkAdapterSettings.SwitchName
              VMName                       =    [System.String]$cVMNetworkAdapterSettings.VMName
              AllowTeaming                 =    [System.String]$cVMNetworkAdapterSettings.AllowTeaming
              DeviceNaming                 =    [System.String]$cVMNetworkAdapterSettings.DeviceNaming
              DhcpGuard                    =    [System.String]$cVMNetworkAdapterSettings.DhcpGuard
              IeeePriorityTag              =    [System.String]$cVMNetworkAdapterSettings.IeeePriorityTag
              MacAddressSpoofing           =    [System.String]$cVMNetworkAdapterSettings.MacAddressSpoofing
              #MaximumBandwidth            =    [System.UInt64]$cVMNetworkAdapterSettings.#MaximumBandwidth
              #MinimumBandwidthAbsolute    =    [System.UInt32]$cVMNetworkAdapterSettings.#MinimumBandwidthAbsolute
              #MinimumBandwidthWeight      =    [System.UInt32]$cVMNetworkAdapterSettings.#MinimumBandwidthWeight
              RouterGuard                  =    [System.String]$cVMNetworkAdapterSettings.RouterGuard
              PortMirroring                =    [System.String]$cVMNetworkAdapterSettings.PortMirroring
              #VmqWeight                   =    [System.UInt32]$cVMNetworkAdapterSettings.VmqWeight
              #PsDscRunAsCredential        =    [PSCredential]$cVMNetworkAdapterSettings.PsDscRunAsCredential
              #DependsOn                   =    [System.String[]]@("[VMNetworkAdapter]$($VMNetworkAdapter.Resource_Title)")
              DependsOn                    =    ${Dependency VMNetworkAdapter}
            }

            ${Dependency cVMNetworkAdapterSettings} = [System.String[]]@(
              "[cVMNetworkAdapterSettings]$($cVMNetworkAdapterSettings.Resource_Title)"
            )
          }
        }
        #endregion
        #region | cVMNetworkAdapterVlan |
        <#
          $cVMNetworkAdapterVlan = ${Virtual Network Adapter Definition}.cVMNetworkAdapterVlan
          if ($null -ne $cVMNetworkAdapterVlan) {
            if (
              $null -ne $cVMNetworkAdapterVlan.Id     -and `
              $null -ne $cVMNetworkAdapterVlan.Name   -and `
              $null -ne $cVMNetworkAdapterVlan.VMName
            ) {
              cVMNetworkAdapterVlan $cVMNetworkAdapterVlan.Resource_Title {
                Id                         =      [System.String]$cVMNetworkAdapterVlan.Id
                Name                       =      [System.String]$cVMNetworkAdapterVlan.Name
                VMName                     =      [System.String]$cVMNetworkAdapterVlan.VMName
                AdapterMode                =      [System.String]$cVMNetworkAdapterVlan.AdapterMode
                #AllowedVlanIdList         =      [System.String]$cVMNetworkAdapterVlan.AllowedVlanIdList
                #NativeVlanId              =      [System.UInt32]$cVMNetworkAdapterVlan.NativeVlanId
                #PrimaryVlanId             =      [System.UInt32]$cVMNetworkAdapterVlan.PrimaryVlanId
                #SecondaryVlanId           =      [System.UInt32]$cVMNetworkAdapterVlan.SecondaryVlanId
                #SecondaryVlanIdList       =      [System.String]$cVMNetworkAdapterVlan.SecondaryVlanIdList
                VlanId                     =      [System.UInt32]$cVMNetworkAdapterVlan.VlanId
                #PsDscRunAsCredential      =      [PSCredential]$cVMNetworkAdapterVlan.PsDscRunAsCredential
                #DependsOn                 =      [System.String[]]@("[cVMNetworkAdapterSettings]$($cVMNetworkAdapterSettings.Resource_Title)")
                DependsOn                  =      ${Dependency cVMNetworkAdapterSettings}
              }

              ${Dependency cVMNetworkAdapterVlan} = [System.String[]]@(
                "[cVMNetworkAdapterVlan]$($cVMNetworkAdapterVlan.Resource_Title)"
              )
            }
          }
        #>
        #endregion
      }
      #endregion
    }
  }
}