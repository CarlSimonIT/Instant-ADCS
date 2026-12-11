${Virtual Hardware} = $Node.'All VM-related Environment Data for All VMs' | Where-Object -FilterScript {
  $_.'Cname of Mgmt Net IP Int on CfgTgt' -eq ${Cname of Net IP Interface for Managing the VM}
}
<#
  $NodeMgmtCname = ${DSC Authoring Station Mgmt Cname}
  ${Cname of Net IP Interface for Managing the VM} = ${AD Forest Creator Mgmt Cname};
  $N0de = $ConfigurationData.AllNodes.Where({$_.NodeMgmtCname -eq $NodeMgmtCname})
  ${Virtual Hardware} = $N0de.'All VM-related Environment Data for All VMs' | Where-Object -FilterScript {$_.'Cname of Mgmt Net IP Int on CfgTgt' -eq ${Cname of Net IP Interface for Managing the VM}}
  ${Hyper-V Virtual Network Adapter Definitions} = ${Virtual Hardware}.'Hyper-V Virtual Network Adapter Definitions'
  ${Virtual Network Adapter Definition} = ${Hyper-V Virtual Network Adapter Definitions}

  ${State of DHCP Client on IPv4 Interface} = [System.String]${Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
  $VMNetworkAdapter = ${Virtual Network Adapter Definition}.VMNetworkAdapter
  $null -ne $VMNetworkAdapter

  ($null -ne $VMNetworkAdapter.Id) -and ($null -ne $VMNetworkAdapter.Name) -and ($null -ne $VMNetworkAdapter.SwitchName) -and ($null -ne $VMNetworkAdapter.VMName)

  $cVMNetworkAdapterSettings = ${Virtual Network Adapter Definition}.cVMNetworkAdapterSettings

  $cVMNetworkAdapterVlan = ${Virtual Network Adapter Definition}.cVMNetworkAdapterVlan

  $cVMNetworkAdapterVlan.Id
  $cVMNetworkAdapterVlan.Name
  $cVMNetworkAdapterVlan.AdapterMode
  $cVMNetworkAdapterVlan.VMName
  $cVMNetworkAdapterVlan.VlanID
  $cVMNetworkAdapterVlan.Ensure

#>
if ($null -ne ${Virtual Hardware}) {
  ${Path of VM System Disk} = ${Virtual Hardware}.'System Disk'.DestinationPath
  ${Is System Disk Present In Hyper-V VHDs Directory at Time of MOF Compilation} = Test-Path -Path ${Path of VM System Disk}
  if (${Is System Disk Present In Hyper-V VHDs Directory at Time of MOF Compilation}) {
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
        #DependsOn                   =    ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
      }

      ${Dependency Hyper-V Virtual Machine} = [System.String[]]@(
        "[VMHyperV]$(${Hyper-V Virtual Machine}.Resource_Title)"
      )
    }
    #endregion
    #region | Ensure the default NIC that the VMHyperV DSC Resource provides is DELETED |
    if ($null -ne ${Hyper-V Virtual Machine}) {
      VMNetworkAdapter "Delete Default NIC ${Cname of Net IP Interface for Managing the VM}" {
        Id         = "Delete Default NIC ${Cname of Net IP Interface for Managing the VM}"
        Name       = 'Network Adapter'
        SwitchName = ${Hyper-V Virtual Machine}.SwitchName
        VMName     = ${Hyper-V Virtual Machine}.Name
        Ensure     = 'Absent'
        #DependsOn  = ${Dependency Hyper-V Virtual Machine}
      }

      ${Dependency Delete Default NIC} = [System.String[]]@(
        "[VMNetworkAdapter]Delete Default NIC ${Cname of Net IP Interface for Managing the VM}"
      )
    }
    #endregion
    #region | VMProcessor | HOW TO ENABLE vTPM?! |
    ${vCPU in Virtual Machine} = ${Virtual Hardware}.'vCPU in Virtual Machine'
    if ($null -ne ${vCPU in Virtual Machine}) {
      VMProcessor ${vCPU in Virtual Machine}.Resource_Title {
        VMName                                            =        [System.String]${vCPU in Virtual Machine}.VMName # Specifies the name of the virtual machine on which the processor is to be configured. 
        CompatibilityForMigrationEnabled                  =        [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForMigrationEnabled # Specifies whether the virtual processors features are to be limited for compatibility when migrating the virtual machine to another host.
        CompatibilityForOlderOperatingSystemsEnabled      =        [System.Boolean]${vCPU in Virtual Machine}.CompatibilityForOlderOperatingSystemsEnabled # Specifies whether the virtual processorÃƒÂ¢Ã¢â€šÂ¬Ã¢â€žÂ¢s features are to be limited for compatibility with older operating systems.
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
        #DependsOn                                         =        ${Dependency Delete Default NIC}
      }
  
      ${Dependency VMProcessor} = [System.String[]]@(
        "[VMProcessor]$(${vCPU in Virtual Machine}.Resource_Title)"
      )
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
          VMScsiController "VMScsiController $(${VM SCSI Controller Index}) ${Cname of Net IP Interface for Managing the VM}" {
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

    VMScsiController "VMScsiController 1 ${Cname of Net IP Interface for Managing the VM}" {
      ControllerNumber            =       [System.UInt32]1
      VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
      RestartIfNeeded             =       $true
      Ensure                      =       [System.String]'Present'
      #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
      #DependsOn                   =       ${Dependency VMProcessor}
    }
    VMScsiController "VMScsiController 2 ${Cname of Net IP Interface for Managing the VM}" {
      ControllerNumber            =       [System.UInt32]2
      VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
      RestartIfNeeded             =       $true
      Ensure                      =       [System.String]'Present'
      #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
      #DependsOn                   =       ${Dependency VMProcessor}
    }
    VMScsiController "VMScsiController 3 ${Cname of Net IP Interface for Managing the VM}" {
      ControllerNumber            =       [System.UInt32]3
      VMName                      =       [System.String]${Hyper-V Virtual Machine}.Name
      RestartIfNeeded             =       $true
      Ensure                      =       [System.String]'Present'
      #PsDscRunAsCredential       =       [PSCredential]${vCPU in Virtual Machine}.PsDscRunAsCredential
      #DependsOn                   =       ${Dependency VMProcessor}
    }

    #endregion
    #region | Non-System Disks | Virtual Hard Disk (VHD) files of filetype .vhdx |
    ${Non-System Virtual Disks} =  ${Virtual Hardware}.'Non-System Virtual Disks'
    if ($null -ne ${Non-System Virtual Disks}) {
      foreach (${Non-System Virtual Disk} in ${Non-System Virtual Disks}) {
        #region | SIGNAL | Variable 'VM SCSI Controller' referencing a NON-NULL value is a signal that the virtual iSCSI controller is PRESENT and therefore VMHardDiskDrive objects are ready for attachment |
        $_Var_Name = 'VM SCSI Controller'
        try {Clear-Variable -Name $_Var_Name -ErrorAction 'Stop'} catch {New-Variable -Name $_Var_Name -Value $null}
        Set-Variable -Name $_Var_Name -Value $(
          Get-VMScsiController -VMName (${Hyper-V Virtual Machine}.Name) -ControllerNumber (${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber) -ErrorAction 'SilentlyContinue'
        )
        #endregion

        if (
          #$null -ne ${VM SCSI Controller}
          $true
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

            VMHardDiskDrive ${Non-System Virtual Disk}['VMHardDiskDrive'].Resource_Title {
              Path                      =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Path
              VMName                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].VMName
              ControllerNumber          =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerNumber
              ControllerLocation        =      [System.UInt32]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerLocation
              ControllerType            =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].ControllerType
              Ensure                    =      [System.String]${Non-System Virtual Disk}['VMHardDiskDrive'].Ensure
              #PsDscRunAsCredential     =      [PSCredential]${Non-System Virtual Disk}['VMHardDiskDrive'].PsDscRunAsCredential
              #DependsOn                 =      ${Dependencys Copy Non-System Virtual Disk Files to Virtual Hard Disk Directory}
            }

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
    #region | Networking |
    ${Hyper-V Virtual Network Adapter Definitions} = ${Virtual Hardware}.'Hyper-V Virtual Network Adapter Definitions'
    foreach (${Virtual Network Adapter Definition} in ${Hyper-V Virtual Network Adapter Definitions}) {
      ${State of DHCP Client on IPv4 Interface} = [System.String]${Virtual Network Adapter Definition}.'State of DHCPv4 Client on Net IP Interface'
      #region | VMNetworkAdapter |
      $VMNetworkAdapter = ${Virtual Network Adapter Definition}.VMNetworkAdapter
      if ($null -ne $VMNetworkAdapter) {
        if (
          $null -ne $VMNetworkAdapter.Id         -and `
          $null -ne $VMNetworkAdapter.Name       -and `
          $null -ne $VMNetworkAdapter.SwitchName -and `
          $null -ne $VMNetworkAdapter.VMName
        ) {
          switch (${State of DHCP Client on IPv4 Interface}) {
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
                  Subnet            =    [System.String]$VMNetworkAdapter.NetworkSetting.Subnet
                  DefaultGateway    =    [System.String]$VMNetworkAdapter.NetworkSetting.DefaultGateway
                  DnsServer         =    [System.String]$VMNetworkAdapter.NetworkSetting.DnsServer
                  IpAddress         =    [System.String]$VMNetworkAdapter.NetworkSetting.IpAddress
                }
                VlanId                   =    [System.String]$VMNetworkAdapter.VlanId
                Ensure                   =    [System.String]$VMNetworkAdapter.Ensure
                #PsDscRunAsCredential    =    [PSCredential]$VMNetworkAdapter.PsDscRunAsCredential
                #DependsOn                =    ${Dependency Delete Default NIC}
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
              PrimaryVlanId             =      [System.UInt32]$cVMNetworkAdapterVlan.VlanId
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