$Directory = $Node.'Directory Holding .log File for DNS Diagnostics'
File $Directory.Resource_Title {
  DestinationPath          =     [System.String]$Directory.DestinationPath
  Type                     =     [System.String]$Directory.Type
  Force                    =     [System.Boolean]$Directory.Force
  #Credential              =     [PSCredential]$Directory.Credential
  Ensure                   =     [System.String]$Directory.Ensure
  #PsDscRunAsCredential    =     [PSCredential]$Directory.PsDscRunAsCredential
}

<#
  ${DNS Build} = $ConfigurationData.AllNodes.Where({
    $_.NodeCname -eq $DomainCtrl00Cname
  }).'DNS Build'

  ${General DNS Server Settings} = ${DNS Build}.'Server Settings'
  ${General DNS Server Settings}.Resource_Title
#>

${DNS Build} = $Node.'DNS Build'
if ($null -ne ${DNS Build}) {
  ${Server Settings} = ${DNS Build}.'Server Settings'
  #region | DNS Server Settings |
  if ($null -ne ${Server Settings}) {
    #region | DNS Server Scavenging |
    ${Scavenging of DNS Records} = ${Server Settings}.Scavenging
    if ($null -ne ${Scavenging of DNS Records}) {
      if ($null -ne ${Scavenging of DNS Records}.DnsServer) {
        <# 
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerScavenging' |
          Get-DnsServerScavenging
          code "$env:PMs\DnsServerDsc\3.0.3\DnsServerDsc.psm1"


          The DnsServerScavenging DSC Resource enables the _ABILITY_ for the DNS server (localhost in this case) to scavenge DNS resource records
          Get-DscResourceProperty -ModuleName 'DnsServerDsc' -ResourceName 'DnsServerScavenging' | clip.exe
          Nothing! 

          DnsServerScavenging "[System.String] #ResourceName" {
            # The host name of the Domain Name System (DNS) server, or use 'localhost' for the current node.	
            DnsServer = [System.String]

            # The 'ScavengingState' property Specifies whether to Enable automatic scavenging of stale records. 
            # Configures the DNS scavenging feature to be automaticaly ENABLED on newly created zones.
            [ScavengingState = [System.Boolean]] # ScavengingState = $true

            # NoRefreshInterval sets a period of time in which no refreshes are accepted for dynamically updated records. 
            # Zones on the server inherit this value automatically. 
            # This value is the interval between the last update of a timestamp for a record and the earliest time when the timestamp can be refreshed.
            # The minimum value is 0. The maximum value is 365.00:00:00 (1 year).
            # PowerShell can convert strings formatted as dd.hh:mm:ss to objects of type TimeSpan. 
            [NoRefreshInterval = [System.String]]

            # During this interval, a DNS server can refresh a resource record that has a non-zero time stamp. 
            # Zones on the server inherit this value automatically. 
            # If a DNS server does not refresh a resource record that has a non-zero time stamp, the DNS server can remove that record during the next scavenging.
            # Do not select a value smaller than the longest refresh period of a resource record registered in the zone. 
            # The minimum value is 0. The maximum value is 365.00:00:00 (1 year).
            [RefreshInterval = [System.String]] # is this 7 days be default?

            # The 'ScavengingInterval' property determines whether the scavenging feature for the DNS server is enabled and sets the number of hours between scavenging cycles.
            # The value 0 disables scavenging for the DNS server. 
            # A setting greater than 0 enables scavenging for the server and sets the number of days, hours, minutes, and seconds (formatted as dd.hh:mm:ss) between scavenging cycles.
            # The minimum value is 0. The maximum value is 365.00:00:00 (1 year).
            ScavengingInterval   = [System.String] # Should we set to 15 minutes? 

            PsDscRunAsCredentia1 = [PSCredential]
            DependsOn            = [System.String[]]
          }

          NOTMATCH: Type mismatch for property 'RefreshInterval' Current state type is 'System.TimeSpan' and desired type is 'System.String'. 
          NOTMATCH: Type mismatch for property 'RefreshInterval' Current state type is 'System.TimeSpan' and desired type is 'System.String'. (DRC0019)                                                                                                                                                                
          NOTMATCH: Type mismatch for property 'NoRefreshInterval' Current state type is 'System.TimeSpan' and desired type is 'System.String'. 
          NOTMATCH: Type mismatch for property 'NoRefreshInterval' Current state type is 'System.TimeSpan' and desired type is 'System.String'. (DRC0019)
          
          NOTMATCH: Type mismatch for property 'ScavengingInterval' Current state type is 'System.TimeSpan' and desired type is 'System.String'. (DRC0019)
          NOTMATCH: Value (type 'System.String') for property 'ScavengingInterval' does not match. Current state is '01:00:00' and desired state is '00.01:00:00'. (DRC0021)
        #>
        ${Dependency Scavenging of DNS Records} = [System.Collections.ArrayList]::New()
        DnsServerScavenging ${Scavenging of DNS Records}.Resource_Title {
          DnsServer               =   [System.String]${Scavenging of DNS Records}.DnsServer
          ScavengingState         =   [System.Boolean]${Scavenging of DNS Records}.ScavengingState
          NoRefreshInterval       =   [System.String]${Scavenging of DNS Records}.NoRefreshInterval    # For some reason this value is being interpreted as type [TimeSpan] even though the cast is [System.String]
          RefreshInterval         =   [System.String]${Scavenging of DNS Records}.RefreshInterval      # For some reason this value is being interpreted as type [TimeSpan] even though the cast is [System.String]
          ScavengingInterval      =   [System.String]${Scavenging of DNS Records}.ScavengingInterval
          #PsDscRunAsCredential   =   [PSCredential]${Scavenging of DNS Records}.PsDscRunAsCredential
        }
        ${Dependency Scavenging of DNS Records}.Add(
          [System.String]"[DnsServerScavenging]$(${Scavenging of DNS Records}.Resource_Title)"
        ) | Out-Null
      }
    }
    #endregion

    #region | DnsForwarder | IP Address of another computer (usually a DNS server) that this DNS server contacts when a query can't be resolved |
    ${Forward Unresolvable Recursive DNS Queries to this IP Address} = ${Server Settings}.DnsForwarder
    if ($null -ne ${Forward Unresolvable Recursive DNS Queries to this IP Address}) {
      if (
        $null -ne ${Forward Unresolvable Recursive DNS Queries to this IP Address}.IsSingleInstance
      ) {
        <# See admd.md for an explanation on DNS server Forwarders |
          A DNS server Forwarder (aka a DNS Forwarder) is the IP address of _another_ DNS Server that will 
          attempt to resolve recursive DNS queries when the local DNS server doesn't host an authoritative DNS Zone (for that query) or 
          when the local DNS Server Cache also does not contain a matching entry. 

          The default gateway on your ISP-provided router is a good candidate for a DNS server Forwarder? 
          CloudFlare's public DNS (1.1.1.1) and Quad9 (Resolve-DnsName -Name '1.1.1.1.in-addr.arpa' -Type PTR) are other options...? 
        #>
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerForwarder'
          Get-DscResourceProperty 'DnsServerDsc' 'DnsServerForwarder' | clip.exe

          Name                 Mandatory IsKey TypeConstraint  Values
          ----                 --------- ----- --------------  ------
          IsSingleInstance          True  True String          {Yes}
          EnableReordering         False False Boolean         {}
          IPAddresses              False False StringArray     {}
          Timeout                  False False UInt32          {}
          UseRootHint              False False Boolean         {}
          PsDscRunAsCredentia1     False False MSFT_Credential {}
          DependsOn                False False StringArray     {}

          DnsServerForwarder "[System.String] #ResourceName" {
            IsSingleInstance = [System.String]{ Yes }
            
            # If the parameter EnableReordering is set to $false then the preferred forwarder can be put in the series of forwarder IP addresses
            # Specifies whether to enable the DNS server to reorder forwarders dynamically.
            # No point if only 1 DNS server Forwarder occupies your environment
            [EnableReordering = [System.Boolean]] 
            
            # IP addresses of the DNS server Forwarders
            [IPAddresses = [System.String[]]]  

            # Seconds the DNS server waits for a response from the DNS server Forwarder. Min 0 sec. max 15 sec. 
            [Timeout = [System.UInt32]] 
            # Specifies if you want to use root hint or not
            [UseRootHint = [System.Boolean]] 

            [PsDscRunAsCredentia1 = [PSCredential]]
            [DependsOn = [System.String[]]]
          }
        #>
        ${Dependency Forward Unresolvable Recursive DNS Queries to this IP Address} = [System.Collections.ArrayList]::New()
        DnsServerForwarder ${Forward Unresolvable Recursive DNS Queries to this IP Address}.Resource_Title {
          IsSingleInstance         =    [System.String]${Forward Unresolvable Recursive DNS Queries to this IP Address}.IsSingleInstance
          EnableReordering         =    [System.Boolean]${Forward Unresolvable Recursive DNS Queries to this IP Address}.EnableReordering
          IPAddresses              =    [System.String[]]${Forward Unresolvable Recursive DNS Queries to this IP Address}.IPAddresses
          Timeout                  =    [System.UInt32]${Forward Unresolvable Recursive DNS Queries to this IP Address}.Timeout
          UseRootHint              =    [System.Boolean]${Forward Unresolvable Recursive DNS Queries to this IP Address}.UseRootHint
          #PsDscRunAsCredential    =    [PSCredential]${Forward Unresolvable Recursive DNS Queries to this IP Address}.PsDscRunAsCredential
          DependsOn                =    ${Dependency Scavenging of DNS Records}
        }
        ${Dependency Forward Unresolvable Recursive DNS Queries to this IP Address}.Add(
          [System.String]"[DnsServerForwarder]$(${Forward Unresolvable Recursive DNS Queries to this IP Address}.Resource_Title)"
        ) | Out-Null
      }
    }
    #endregion

    #region | Settings for how the DNS server recursively resolves an inbound DNS query |
    ${Recursive Lookups for Inbound DNS Queries} = ${Server Settings}.'Recursive Lookups for Inbound DNS Queries'
    if ($null -ne ${Recursive Lookups for Inbound DNS Queries}) {
      if (
        $null -ne ${Recursive Lookups for Inbound DNS Queries}.DnsServer
      ) {
        <# Explanation |
          The DnsServerRecursion DSC Resource manages recursion settings on a Microsoft Domain Name System (DNS) server. 
          Recursion occurs when a DNS server queries _other_ DNS servers on behalf of a requesting DNS client, and then sends the answer back to the client.

          So think 
          'How should this DNS server treat inbound DNS queries for resource records that belong to a DNS Zone for which that DNS server is not an authoritative source of information?' 
          when working with the 'DnsServerRecursion' DSC Resource. 

          The property `SecureResponse` that can be set by the cmdlet Set-DnsServerRecursion changes the same value as `EnablePollutionProtection` 
          in the DSC Resource "DnsServerCache" does. 

          Use the property `EnablePollutionProtection` in the DSC Resource DnsServerCache to enforce pollution protection.
        #>
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerRecursion'
          Get-DscResourceProperty.ps1 -ModuleName 'DnsServerDsc' -ResourceName 'DnsServerRecursion' | clip.exe
          Nothing!
          Get-DscResource -Name 'DnsServerRecursion' -Module 'DnsServerDsc' -Syntax | clip.exe

          DnsServerRecursion "[System.String] #ResourceName" {
            DnsServer = [System.String]
            
            # Specifies the number of seconds that a DNS server waits before it stops trying to CONTACT a remote server.
            # The valid value is in the range of 1 second to 15 seconds. 
            # Recommendation is to increase this value when recursion occurs over a slow link. 
            # See recommendation in the documentation of Set-DnsServerRecursion.	
            # Why set the timeout on attempting to contact an upstream DNS forwarder (that's 1 hop away) to anything other than 1 second? 
            Timeout              = [System.UInt32]

            # Seconds a DNS server WAITS as it uses recursion to get resource records from a remote DNS server. 
            # Valid values are in the range of 1 second to 15 seconds. See recommendation in the documentation of Set-DnsServerRecursion.	
            AdditionalTimeout    = [System.UInt32]

            # Specifies elapsed seconds (1 to 15) before a DNS server RETRIES a recursive lookup. 
            ## The recommendation is that in general this value should not be change. 
            ## However, under a few circumstances it can be considered changing the value. 
            ## For example, if a DNS server contacts a remote DNS server over a slow link and retries the lookup before 
            ## it gets a response, it could help to raise the retry interval to be slightly longer than the observed response time. 
            ## See recommendation in the documentation of Set-DnsServerRecursion.	
            RetryInterval        = [System.UInt32]

            Enable               = [System.Boolean]
            PsDscRunAsCredentia1 = [PSCredential]
            DependsOn            = [System.String[]]
          }
        #>
        ${Dependency Recursive Lookups for Inbound DNS Queries} = [System.Collections.ArrayList]::New()
        DnsServerRecursion ${Recursive Lookups for Inbound DNS Queries}.Resource_Title {
          DnsServer                =    [System.String]${Recursive Lookups for Inbound DNS Queries}.DnsServer
          Enable                   =    [System.Boolean]${Recursive Lookups for Inbound DNS Queries}.Enable
          Timeout                  =    [System.UInt32]${Recursive Lookups for Inbound DNS Queries}.Timeout
          AdditionalTimeout        =    [System.UInt32]${Recursive Lookups for Inbound DNS Queries}.AdditionalTimeout
          #RetryInterval           =    [System.UInt32]${Recursive Lookups for Inbound DNS Queries}.RetryInterval
          #PsDscRunAsCredential    =    [PSCredential]${Recursive Lookups for Inbound DNS Queries}.PsDscRunAsCredential
          DependsOn                =    ${Dependency Forward Unresolvable Recursive DNS Queries to this IP Address}
        }

        ${Dependency Recursive Lookups for Inbound DNS Queries}.Add(
          [System.String]"[DnsServerRecursion]$(${Recursive Lookups for Inbound DNS Queries}.Resource_Title)"
        ) | Out-Null
      }
    }
    #endregion

    #region | Cache of Information from Successfully Resolved DNS Queries |
    ${DNS Server Cache in DNS Server} = ${Server Settings}.'Cache of Information from Successfully Resolved DNS Queries'
    if ($null -ne ${DNS Server Cache in DNS Server}) {
      if (
        $null -ne ${DNS Server Cache in DNS Server}.DnsServer
      ) {
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerCache'
          Get-DscResourceProperty 'DnsServerDsc' 'DnsServerCache' | clip.exe
          Nothing! 

          DnsServerCache "[System.String] #ResourceName" {
            DnsServer = [System.String]

            # Specifiy whether DNS filters NS resource records that are cached with `EnablePollutionProtection` 
            # $false caches all responses to name queries. $true caches only the records that belong to the same DNS subtree.
            # When you set this parameter value to False ($false), cache pollution protection is disabled.
            # A DNS server caches the Host (A) record and all queried NS resources that are in the DNS server zone.
            # In this case, DNS can also cache the NS record of an unauthorized DNS server.
            # This event causes name resolution to fail or to be appropriated for subsequent queries in the specified domain.
            # When you set the value for this parameter to True ($true), the DNS server enables cache pollution protection and ignores the Host (A) record. The DNS server performs a cache update query to resolve the address of the NS if the NS is outside the zone of the DNS server.
            # The additional query minimally affects DNS server performance.	
            [EnablePollutionProtection = [System.Boolean]] # Default = $true

            # Specifies whether to ignore policies for this cache.	
            [IgnorePolicies = [System.Boolean]] # Default = $false

            # Specifies a percentage of the original Time to Live (TTL) value that caching can consume.
            # Cache locking is configured as a percent value. 
            # For example, if the cache locking value is set to 50, the DNS server does not overwrite a
            # cached entry for HALF THE DURATION of the TTL.
            # If the cache locking percent is set to 100 that means the DNS server will not overwrite
            # cached entries for THE ENTIRE DURATION of the TTL.	
            [LockingPercent = [System.UInt32]] # Default = 100

            # Specifies the maximum size, in kilobytes, of the memory cache of a DNS server.
            # 0 means no limit to the size of the DNS Server Cache on the DNS server. 
            [MaxKBSize = [System.UInt32]] # Default = 0, so infinite

            # Specifies how long a record is saved in cache. 
            # Minimum value is '00:00:00' and maximum value is '30.00:00:00'.
            # If the TimeSpan is set to '00:00:00' (0 seconds), the DNS server does not cache records.	
            [MaxTtl = [System.String]]

            # Specifies how long an entry that records a negative answer to a query remains stored in the DNS cache. 
            # Minimum value is '00:00:01' and maximum value is '30.00:00:00'
            [MaxNegativeTtl = [System.String]] # Default = '0.00:15:00'

            # Specifies whether a DNS server stores empty authoritative responses in the cache (RFC-2308).	
            [StoreEmptyAuthenticationResponse = [System.Boolean]] # Default = $true

            [PsDscRunAsCredentia1 = [PSCredential]]
            [DependsOn = [System.String[]]]
          }
        #>
        ${Dependency DNS Server Cache in DNS Server} = [System.Collections.ArrayList]::New()
        DnsServerCache ${DNS Server Cache in DNS Server}.Resource_Title {
          DnsServer                           =    [System.String]${DNS Server Cache in DNS Server}.DnsServer
          EnablePollutionProtection           =    [System.Boolean]${DNS Server Cache in DNS Server}.EnablePollutionProtection
          IgnorePolicies                      =    [System.Boolean]${DNS Server Cache in DNS Server}.IgnorePolicies
          LockingPercent                      =    [System.UInt32]${DNS Server Cache in DNS Server}.LockingPercent
          MaxKBSize                           =    [System.UInt32]${DNS Server Cache in DNS Server}.MaxKBSize
          MaxTtl                              =    [System.String]${DNS Server Cache in DNS Server}.MaxTtl
          MaxNegativeTtl                      =    [System.String]${DNS Server Cache in DNS Server}.MaxNegativeTtl
          StoreEmptyAuthenticationResponse    =    [System.Boolean]${DNS Server Cache in DNS Server}.StoreEmptyAuthenticationResponse
          #PsDscRunAsCredential               =    [PSCredential]${DNS Server Cache in DNS Server}.PsDscRunAsCredential
          DependsOn                           =    ${Dependency Recursive Lookups for Inbound DNS Queries}
        }
        ${Dependency DNS Server Cache in DNS Server}.Add(
          [System.String]"[DnsServerCache]$(${DNS Server Cache in DNS Server}.Resource_Title)"
        ) | Out-Null
      }
    }
    #endregion

    #region | General Settings |
    ${General DNS Server Settings} = ${Server Settings}.General
    if ($null -ne ${General DNS Server Settings}) {
      if ($null -ne ${General DNS Server Settings}.DnsServer) {
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerSetting'
          Get-DscResourceProperty -ModuleName 'DnsServerDsc' -ResourceName 'DnsServerSetting' | clip.exe
          start msedge.exe 'https://learn.microsoft.com/en-us/previous-versions/windows/desktop/dnsserverpsprov/dnsserversetting'
        #>
        <# ${DNS Server Settings} = Get-DnsServerSetting -All |
          ComputerName                            : WIN-RPLWW2MRDJK
          MajorVersion                            : 10
          MinorVersion                            : 0
          BuildNumber                             : 26100
          IsReadOnlyDC                            : False
          EnableDnsSec                            : True
          EnableIPv6                              : True
          EnableOnlineSigning                     : True
          NameCheckFlag                           : 2
          AddressAnswerLimit                      : 0
          XfrConnectTimeout(s)                    : 30
          BootMethod                              : 0
          AllowUpdate                             : True
          UpdateOptions                           : 783
          DsAvailable                             : False
          DisableAutoReverseZone                  : False
          AutoCacheUpdate                         : False
          RoundRobin                              : True
          LocalNetPriority                        : True
          StrictFileParsing                       : False
          LooseWildcarding                        : False
          BindSecondaries                         : False
          WriteAuthorityNS                        : False
          ForwardDelegations                      : False
          AutoConfigFileZones                     : 1
          EnableDirectoryPartitions               : False
          RpcProtocol                             : 5
          EnableVersionQuery                      : 0
          EnableDuplicateQuerySuppression         : True
          LameDelegationTTL                       : 00:00:00
          AutoCreateDelegation                    : 2
          AllowCnameAtNs                          : True
          RemoteIPv4RankBoost                     : 5
          RemoteIPv6RankBoost                     : 0
          EnableRsoForRodc                        : True
          MaximumRodcRsoQueueLength               : 300
          MaximumRodcRsoAttemptsPerCycle          : 100
          OpenAclOnProxyUpdates                   : True
          NoUpdateDelegations                     : False
          EnableUpdateForwarding                  : False
          MaxResourceRecordsInNonSecureUpdate     : 30
          EnableWinsR                             : True
          LocalNetPriorityMask                    : 255
          DeleteOutsideGlue                       : False
          AppendMsZoneTransferTag                 : False
          AllowReadOnlyZoneTransfer               : False
          MaximumUdpPacketSize                    : 4000
          TcpReceivePacketSize                    : 65536
          EnableSendErrorSuppression              : True
          SelfTest                                : 4294967295
          XfrThrottleMultiplier                   : 10
          SilentlyIgnoreCnameUpdateConflicts      : False
          EnableIQueryResponseGeneration          : False
          SocketPoolSize                          : 2500
          AdminConfigured                         : False
          SocketPoolExcludedPortRanges            : {}
          ForestDirectoryPartitionBaseName        : ForestDnsZones
          DomainDirectoryPartitionBaseName        : DomainDnsZones
          ServerLevelPluginDll                    :
          EnableRegistryBoot                      :
          PublishAutoNet                          : False
          QuietRecvFaultInterval(s)               : 0
          QuietRecvLogInterval(s)                 : 0
          ReloadException                         : False
          SyncDsZoneSerial                        : 2
          EnableDuplicateQuerySuppression         : True
          SendPort                                : Random
          MaximumSignatureScanPeriod              : 2.00:00:00
          MaximumTrustAnchorActiveRefreshInterval : 15.00:00:00
          ListeningIPAddress                      : {fe80::9982:cf77:8474:39a5, 10.44.10.2}
          AllIPAddress                            : {fe80::9982:cf77:8474:39a5, 10.44.10.2}
          ZoneWritebackInterval                   : 00:01:00
          RootTrustAnchorsURL                     : https://data.iana.org/root-anchors/root-anchors.xml
          ScopeOptionValue                        : 0
          IgnoreServerLevelPolicies               : False
          IgnoreAllPolicies                       : False
          VirtualizationInstanceOptionValue       : 0
        #>
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerSetting'
          Get-DscResourceProperty -ModuleName 'DnsServerDsc' -ResourceName 'DnsServerSetting' | clip.exe
          DnsServerSetting "[System.String] #ResourceName" {
            DnsServer = [System.String]
            
            # 
            [AddressAnswerLimit = [System.UInt32]]
            
            # 
            [AdminConfigured = [System.Boolean]]
            
            # 
            [AllowCnameAtNs = [System.Boolean]]
            
            # 
            [AllowReadOnlyZoneTransfer = [System.Boolean]]
            
            # 
            [AllowUpdate = [System.Boolean]]
            
            # 
            [AppendMsZoneTransferTag = [System.Boolean]]
            
            # 
            [AutoCacheUpdate = [System.Boolean]]
            
            # 
            [AutoConfigFileZones = [System.UInt32]]
            
            # 
            [AutoCreateDelegation = [System.UInt32]]
            
            # 
            [BindSecondaries = [System.Boolean]]
            
            # 
            [BootMethod = [System.UInt32]]
            
            # 
            [DeleteOutsideGlue = [System.Boolean]]
            
            # 
            [DependsOn = [System.String[]]]
            
            # 
            [DisableAutoReverseZone = [System.Boolean]]
            
            # 
            [EnableDirectoryPartitions = [System.Boolean]]
            
            # 
            [EnableDnsSec = [System.Boolean]]
            
            # 
            [EnableDuplicateQuerySuppression = [System.Boolean]]
            
            # 
            [EnableIPv6 = [System.Boolean]]
            
            # 
            [EnableIQueryResponseGeneration = [System.Boolean]]
            
            # 
            [EnableOnlineSigning = [System.Boolean]]
            
            # 
            [EnableRsoForRodc = [System.Boolean]]
            
            # 
            [EnableSendErrorSuppression = [System.Boolean]]
            
            # 
            [EnableUpdateForwarding = [System.Boolean]]
            
            # 
            [EnableVersionQuery = [System.UInt32]]
            
            # 
            [EnableWinsR = [System.Boolean]]
            
            # 
            [ForwardDelegations = [System.Boolean]]
            
            # 
            [IgnoreAllPolicies = [System.Boolean]]
            
            # 
            [IgnoreServerLevelPolicies = [System.Boolean]]
            
            # 
            [LameDelegationTTL = [System.String]]
            
            # 
            [ListeningIPAddress = [System.String[]]]
            
            # 
            [LocalNetPriority = [System.Boolean]]
            
            # 
            [LocalNetPriorityMask = [System.UInt32]]
            
            # 
            [LooseWildcarding = [System.Boolean]]
            
            # 
            [MaximumRodcRsoAttemptsPerCycle = [System.UInt32]]
            
            # 
            [MaximumRodcRsoQueueLength = [System.UInt32]]
            
            # 
            [MaximumSignatureScanPeriod = [System.String]]
            
            # 
            [MaximumTrustAnchorActiveRefreshInterval = [System.String]]
            
            # 
            [MaxResourceRecordsInNonSecureUpdate = [System.UInt32]]
            
            # 
            [NameCheckFlag = [System.UInt32]]
            
            # 
            [NoUpdateDelegations = [System.Boolean]]
            
            # 
            [OpenAclOnProxyUpdates = [System.Boolean]]
            
            # 
            [PsDscRunAsCredentia1 = [PSCredential]]
            
            # 
            [PublishAutoNet = [System.Boolean]]
            
            # 
            [QuietRecvFaultInterval = [System.UInt32]]
            
            # 
            [QuietRecvLogInterval = [System.UInt32]]
            
            # 
            [ReloadException = [System.Boolean]]
            
            # 
            [RemoteIPv4RankBoost = [System.UInt32]]
            
            # 
            [RemoteIPv6RankBoost = [System.UInt32]]
            
            # 
            [RootTrustAnchorsURL = [System.String]]
            
            # 
            [RoundRobin = [System.Boolean]]
            
            # 
            [RpcProtocol = [System.UInt32]]
            
            # 
            [ScopeOptionValue = [System.UInt32]]
            
            # 
            [SelfTest = [System.UInt32]]
            
            # 
            [SendPort = [System.UInt32]]
            
            # 
            [ServerLevelPluginDll = [System.String]]
            
            # 
            [SilentlyIgnoreCnameUpdateConflicts = [System.Boolean]]
            
            # 
            [SocketPoolExcludedPortRanges = [System.String[]]]
            
            # 
            [SocketPoolSize = [System.UInt32]]
            
            # 
            [StrictFileParsing = [System.Boolean]]
            
            # 
            [SyncDsZoneSerial = [System.UInt32]]
            
            # 
            [TcpReceivePacketSize = [System.UInt32]]
            
            # 
            [UpdateOptions = [System.UInt32]]
            
            # 
            [VirtualizationInstanceOptionValue = [System.UInt32]]
            
            # 
            [WriteAuthorityNS = [System.Boolean]]
            
            # 
            [XfrConnectTimeout = [System.UInt32]]
            
            # 
            [XfrThrottleMultiplier = [System.UInt32]]
            
            # 
            [ZoneWritebackInterval = [System.String]]
          }
        #>
        <#
          Name                                    IsKey Mandatory TypeConstraint  Values
          ----                                    ----- --------- --------------  ------
          DnsServer                                True      True String          {}
          
          AddressAnswerLimit                      False     False UInt32          {}
          AdminConfigured                         False     False Boolean         {}
          AllowCnameAtNs                          False     False Boolean         {}
          AllowReadOnlyZoneTransfer               False     False Boolean         {}
          AllowUpdate                             False     False Boolean         {}
          AppendMsZoneTransferTag                 False     False Boolean         {}
          AutoCacheUpdate                         False     False Boolean         {}
          AutoConfigFileZones                     False     False UInt32          {}
          AutoCreateDelegation                    False     False UInt32          {}
          BindSecondaries                         False     False Boolean         {}
          BootMethod                              False     False UInt32          {}
          DeleteOutsideGlue                       False     False Boolean         {}
          DisableAutoReverseZone                  False     False Boolean         {}
          EnableDirectoryPartitions               False     False Boolean         {}
          EnableDnsSec                            False     False Boolean         {}
          EnableDuplicateQuerySuppression         False     False Boolean         {}
          EnableIPv6                              False     False Boolean         {}
          EnableIQueryResponseGeneration          False     False Boolean         {}
          EnableOnlineSigning                     False     False Boolean         {}
          EnableRsoForRodc                        False     False Boolean         {}
          EnableSendErrorSuppression              False     False Boolean         {}
          EnableUpdateForwarding                  False     False Boolean         {}
          EnableVersionQuery                      False     False UInt32          {}
          EnableWinsR                             False     False Boolean         {}
          ForwardDelegations                      False     False Boolean         {}
          IgnoreAllPolicies                       False     False Boolean         {}
          IgnoreServerLevelPolicies               False     False Boolean         {}
          LameDelegationTTL                       False     False String          {}
          ListeningIPAddress                      False     False StringArray     {}
          LocalNetPriority                        False     False Boolean         {}
          LocalNetPriorityMask                    False     False UInt32          {}
          LooseWildcarding                        False     False Boolean         {}
          MaximumRodcRsoAttemptsPerCycle          False     False UInt32          {}
          MaximumRodcRsoQueueLength               False     False UInt32          {}
          MaximumSignatureScanPeriod              False     False String          {}
          MaximumTrustAnchorActiveRefreshInterval False     False String          {}
          MaximumUdpPacketSize                    False     False UInt32          {}
          MaxResourceRecordsInNonSecureUpdate     False     False UInt32          {}
          NameCheckFlag                           False     False UInt32          {}
          NoUpdateDelegations                     False     False Boolean         {}
          OpenAclOnProxyUpdates                   False     False Boolean         {}
          PublishAutoNet                          False     False Boolean         {}
          QuietRecvFaultInterval                  False     False UInt32          {}
          QuietRecvLogInterval                    False     False UInt32          {}
          ReloadException                         False     False Boolean         {}
          RemoteIPv4RankBoost                     False     False UInt32          {}
          RemoteIPv6RankBoost                     False     False UInt32          {}
          RootTrustAnchorsURL                     False     False String          {}
          RoundRobin                              False     False Boolean         {}
          RpcProtocol                             False     False UInt32          {}
          ScopeOptionValue                        False     False UInt32          {}
          SelfTest                                False     False UInt32          {}
          SendPort                                False     False UInt32          {}
          ServerLevelPluginDll                    False     False String          {}
          SilentlyIgnoreCnameUpdateConflicts      False     False Boolean         {}
          SocketPoolExcludedPortRanges            False     False StringArray     {}
          SocketPoolSize                          False     False UInt32          {}
          StrictFileParsing                       False     False Boolean         {}
          SyncDsZoneSerial                        False     False UInt32          {}
          TcpReceivePacketSize                    False     False UInt32          {}
          UpdateOptions                           False     False UInt32          {}
          VirtualizationInstanceOptionValue       False     False UInt32          {}
          WriteAuthorityNS                        False     False Boolean         {}
          XfrConnectTimeout                       False     False UInt32          {}
          XfrThrottleMultiplier                   False     False UInt32          {}
          ZoneWritebackInterval                   False     False String          {}

          PsDscRunAsCredentia1                    False     False MSFT_Credential {}
          DependsOn                               False     False StringArray     {}
        #>

        ${Dependency General DNS Server Settings} = [System.Collections.ArrayList]::New()
        DnsServerSetting ${General DNS Server Settings}.Resource_Title {
          DnsServer              =  [System.String]${General DNS Server Settings}.DnsServer
          EnableDnsSec           =  [System.Boolean]${General DNS Server Settings}.EnableDnsSec
          EnableIPv6             =  [System.Boolean]${General DNS Server Settings}.EnableIPv6
          #PsDscRunAsCredential  =  [PSCredential]${General DNS Server Settings}.PsDscRunAsCredential
          #DependsOn             =  ${Dependencys TBD}
          #region | Other Available Settings | see start msedge.exe 'https://learn.microsoft.com/en-us/previous-versions/windows/desktop/dnsserverpsprov/dnsserversetting' |
          #AddressAnswerLimit                      = [System.UInt32]${General DNS Server Settings}.AddressAnswerLimit
          #AdminConfigured                         = [System.Boolean]${General DNS Server Settings}.AdminConfigured
          #AllowCnameAtNs                          = [System.Boolean]${General DNS Server Settings}.AllowCnameAtNs
          #AllowReadOnlyZoneTransfer               = [System.Boolean]${General DNS Server Settings}.AllowReadOnlyZoneTransfer
          #AllowUpdate                             = [System.Boolean]${General DNS Server Settings}.AllowUpdate
          #AppendMsZoneTransferTag                 = [System.Boolean]${General DNS Server Settings}.AppendMsZoneTransferTag
          #AutoCacheUpdate                         = [System.Boolean]${General DNS Server Settings}.AutoCacheUpdate
          #AutoConfigFileZones                     = [System.UInt32]${General DNS Server Settings}.AutoConfigFileZones
          #AutoCreateDelegation                    = [System.UInt32]${General DNS Server Settings}.AutoCreateDelegation
          #BindSecondaries                         = [System.Boolean]${General DNS Server Settings}.BindSecondaries
          #BootMethod                              = [System.UInt32]${General DNS Server Settings}.BootMethod
          #DeleteOutsideGlue                       = [System.Boolean]${General DNS Server Settings}.DeleteOutsideGlue
          #DisableAutoReverseZone                  = [System.Boolean]${General DNS Server Settings}.DisableAutoReverseZone
          #EnableDirectoryPartitions               = [System.Boolean]${General DNS Server Settings}.EnableDirectoryPartitions
          #EnableDuplicateQuerySuppression         = [System.Boolean]${General DNS Server Settings}.EnableDuplicateQuerySuppression
          #EnableIQueryResponseGeneration          = [System.Boolean]${General DNS Server Settings}.EnableIQueryResponseGeneration
          #EnableOnlineSigning                     = [System.Boolean]${General DNS Server Settings}.EnableOnlineSigning
          #EnableRsoForRodc                        = [System.Boolean]${General DNS Server Settings}.EnableRsoForRodc
          #EnableSendErrorSuppression              = [System.Boolean]${General DNS Server Settings}.EnableSendErrorSuppression
          #EnableUpdateForwarding                  = [System.Boolean]${General DNS Server Settings}.EnableUpdateForwarding
          #EnableVersionQuery                      = [System.UInt32]${General DNS Server Settings}.EnableVersionQuery
          #EnableWinsR                             = [System.Boolean]${General DNS Server Settings}.EnableWinsR
          #ForwardDelegations                      = [System.Boolean]${General DNS Server Settings}.ForwardDelegations
          #IgnoreAllPolicies                       = [System.Boolean]${General DNS Server Settings}.IgnoreAllPolicies
          #IgnoreServerLevelPolicies               = [System.Boolean]${General DNS Server Settings}.IgnoreServerLevelPolicies
          #LameDelegationTTL                       = [System.String]${General DNS Server Settings}.LameDelegationTTL
          #ListeningIPAddress                      = [System.String[]]${General DNS Server Settings}.ListeningIPAddress
          #LocalNetPriority                        = [System.Boolean]${General DNS Server Settings}.LocalNetPriority
          #LocalNetPriorityMask                    = [System.UInt32]${General DNS Server Settings}.LocalNetPriorityMask
          #LooseWildcarding                        = [System.Boolean]${General DNS Server Settings}.LooseWildcarding
          #MaximumRodcRsoAttemptsPerCycle          = [System.UInt32]${General DNS Server Settings}.MaximumRodcRsoAttemptsPerCycle
          #MaximumRodcRsoQueueLength               = [System.UInt32]${General DNS Server Settings}.MaximumRodcRsoQueueLength
          #MaximumSignatureScanPeriod              = [System.String]${General DNS Server Settings}.MaximumSignatureScanPeriod
          #MaximumTrustAnchorActiveRefreshInterval = [System.String]${General DNS Server Settings}.MaximumTrustAnchorActiveRefreshInterval
          #MaximumUdpPacketSize                    = [System.UInt32]${General DNS Server Settings}.MaximumUdpPacketSize
          #MaxResourceRecordsInNonSecureUpdate     = [System.UInt32]${General DNS Server Settings}.MaxResourceRecordsInNonSecureUpdate
          #NameCheckFlag                           = [System.UInt32]${General DNS Server Settings}.NameCheckFlag
          #NoUpdateDelegations                     = [System.Boolean]${General DNS Server Settings}.NoUpdateDelegations
          #OpenAclOnProxyUpdates                   = [System.Boolean]${General DNS Server Settings}.OpenAclOnProxyUpdates
          #PublishAutoNet                          = [System.Boolean]${General DNS Server Settings}.PublishAutoNet
          #QuietRecvFaultInterval                  = [System.UInt32]${General DNS Server Settings}.QuietRecvFaultInterval
          #QuietRecvLogInterval                    = [System.UInt32]${General DNS Server Settings}.QuietRecvLogInterval
          #ReloadException                         = [System.Boolean]${General DNS Server Settings}.ReloadException
          #RemoteIPv4RankBoost                     = [System.UInt32]${General DNS Server Settings}.RemoteIPv4RankBoost
          #RemoteIPv6RankBoost                     = [System.UInt32]${General DNS Server Settings}.RemoteIPv6RankBoost
          #RootTrustAnchorsURL                     = [System.String]${General DNS Server Settings}.RootTrustAnchorsURL
          #RoundRobin                              = [System.Boolean]${General DNS Server Settings}.RoundRobin
          #RpcProtocol                             = [System.UInt32]${General DNS Server Settings}.RpcProtocol
          #ScopeOptionValue                        = [System.UInt32]${General DNS Server Settings}.ScopeOptionValue
          #SelfTest                                = [System.UInt32]${General DNS Server Settings}.SelfTest
          #SendPort                                = [System.UInt32]${General DNS Server Settings}.SendPort
          #ServerLevelPluginDll                    = [System.String]${General DNS Server Settings}.ServerLevelPluginDll
          #SilentlyIgnoreCnameUpdateConflicts      = [System.Boolean]${General DNS Server Settings}.SilentlyIgnoreCnameUpdateConflicts
          #SocketPoolExcludedPortRanges            = [System.String[]]${General DNS Server Settings}.SocketPoolExcludedPortRanges
          #SocketPoolSize                          = [System.UInt32]${General DNS Server Settings}.SocketPoolSize
          #StrictFileParsing                       = [System.Boolean]${General DNS Server Settings}.StrictFileParsing
          #SyncDsZoneSerial                        = [System.UInt32]${General DNS Server Settings}.SyncDsZoneSerial
          #TcpReceivePacketSize                    = [System.UInt32]${General DNS Server Settings}.TcpReceivePacketSize
          #UpdateOptions                           = [System.UInt32]${General DNS Server Settings}.UpdateOptions
          #VirtualizationInstanceOptionValue       = [System.UInt32]${General DNS Server Settings}.VirtualizationInstanceOptionValue
          #WriteAuthorityNS                        = [System.Boolean]${General DNS Server Settings}.WriteAuthorityNS
          #XfrConnectTimeout                       = [System.UInt32]${General DNS Server Settings}.XfrConnectTimeout
          #XfrThrottleMultiplier                   = [System.UInt32]${General DNS Server Settings}.XfrThrottleMultiplier
          #ZoneWritebackInterval                   = [System.String]${General DNS Server Settings}.ZoneWritebackInterval
          #endregion
        }
        ${Dependency General DNS Server Settings}.Add(
          [System.String]"[DnsServerSetting]$(${General DNS Server Settings}.Resource_Title)"
        ) | Out-Null
      }
    }
    #endregion
  }
  #endregion
  
  $Zones = ${DNS Build}.Zones
  #region | Zones |
  if ($null -ne $Zones) {
    foreach ($Zone in $Zones) {
      ${Zone Config} = $Zone.Config
      if ($null -ne ${Zone Config}) {
        #region | DnsServerPrimaryZone |
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerPrimaryZone'
          Get-DscResourceProperty -ModuleName 'DnsServerDsc' -ResourceName 'DnsServerPrimaryZone' | clip.exe
          code "$env:PMs\DnsServerDsc\3.0.3\DSCResources\DSC_DnsServerPrimaryZone\DSC_DnsServerPrimaryZone.psm1"
          Get-DnsServerZone -Name $Name
          Set-DnsServerPrimaryZone -DynamicUpdate $DynamicUpdate -ZoneFile $ZoneFile

          Name                 IsKey Mandatory TypeConstraint  Values
          ----                 ----- --------- --------------  ------
          Name                  True      True String          {}

          DynamicUpdate        False     False String          {None | NonSecureAndSecure}
          ZoneFile             False     False String          {}

          Ensure               False     False String          {Present, Absent}
          PsDscRunAsCredentia1 False     False MSFT_Credential {}
          DependsOn            False     False StringArray     {}

          DnsServerPrimaryZone configures a text file-based (i.e., not AD-integrated) primary DNS Zone 
          on a given DNS server. 
        #>
        ${File-based Primary DNS Zone} = ${Zone Config}.PrimaryZone
        if ($null -ne ${File-based Primary DNS Zone}) {
          if ($null -ne ${File-based Primary DNS Zone}.Name) {
            ${Dependency File-based Primary DNS Zone} = [System.Collections.ArrayList]::New()
            DnsServerPrimaryZone ${File-based Primary DNS Zone}.Resource_Title {
              Name                      =      [System.String]${File-based Primary DNS Zone}.Name
              DynamicUpdate             =      [System.String]${File-based Primary DNS Zone}.DynamicUpdate
              ZoneFile                  =      [System.String]${File-based Primary DNS Zone}.ZoneFile
              Ensure                    =      [System.String]${File-based Primary DNS Zone}.Ensure
              #PsDscRunAsCredential     =      [PSCredential]${File-based Primary DNS Zone}.PsDscRunAsCredential
              DependsOn                 =      ${Dependency DnsServerSetting}
            }
            ${Dependency File-based Primary DNS Zone}.Add(
              [System.String]"[DnsServerPrimaryZone]$(${File-based Primary DNS Zone}.Resource_Title)"
            ) | Out-Null
          }
        }
        #endregion

        #region | DNS Server Zone Aging |
        <#
          start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerZoneAging'
          Get-DscResourceProperty 'DnsServerDsc' 'DnsServerZoneAging' | clip.exe

          Name                 IsKey Mandatory TypeConstraint  Values
          ----                 ----- --------- --------------  ------
          Name                  True      True String          {}
          Enabled              False      True Boolean         {}

          NoRefreshInterval    False     False UInt32          {}
          RefreshInterval      False     False UInt32          {}

          PsDscRunAsCredentia1 False     False MSFT_Credential {}
          DependsOn            False     False StringArray     {}

          DnsServerZoneAging "[System.String] #ResourceName" {
            Enabled              = [System.Boolean]
            Name                 = [System.String]
            DependsOn            = [System.String[]]
            NoRefreshInterval    = [System.UInt32] # Hours
            PsDscRunAsCredentia1 = [PSCredential]
            RefreshInterval      = [System.UInt32] # Hours
          }
        #>
        ${RR Aging for this DNS Zone} = ${Zone Config}.'RR Aging for this DNS Zone'
        if ($null -ne ${RR Aging for this DNS Zone}) {
          if (
            $null -ne ${RR Aging for this DNS Zone}.Name    -and `
            $null -ne ${RR Aging for this DNS Zone}.Enabled
          ) {
            ${Dependency RR Aging for this DNS Zone} = [System.Collections.ArrayList]::New()
            DnsServerZoneAging ${RR Aging for this DNS Zone}.Resource_Title {
              Name                    =   [System.String]${RR Aging for this DNS Zone}.Name
              Enabled                 =   [System.Boolean]${RR Aging for this DNS Zone}.Enabled
              NoRefreshInterval       =   [System.UInt32]${RR Aging for this DNS Zone}.NoRefreshInterval
              RefreshInterval         =   [System.UInt32]${RR Aging for this DNS Zone}.RefreshInterval
              #PsDscRunAsCredential   =   [PSCredential]${RR Aging for this DNS Zone}.PsDscRunAsCredential
              DependsOn               =   ${Dependency File-based Primary DNS Zone}
            }
            ${Dependency RR Aging for this DNS Zone}.Add(
              [System.String]"[DnsServerZoneAging]$(${RR Aging for this DNS Zone}.Resource_Title)"
            ) | Out-Null
          }
        }
        #endregion

        ${Zone Data} = ${Zone Config}.Data
        if ($null -ne ${Zone Data}) {
          foreach ($Datum in ${Zone Data}) {
            <#
              ${Zone Data} = $ConfigurationData.AllNodes.Where({
                $_.NodeCname -eq $DomainCtrl00Cname
              }).'DNS Build'.Zones.Config.Data


            #>
            switch ($Datum.RRType) {
              'A'     {
                <#
                  start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsRecordA'
                  Get-DscResourceProperty.ps1 -ModuleName 'DnsServerDsc' -ResourceName 'DnsRecordA' | clip.exe
                  Get-DscResource -Module 'DnsServerDsc' -Name 'DnsRecordA' | % 'Properties' | Select-Object -Property 'Name','IsMandatory','PropertyType','Values'  | clip.exe

                  Name                 IsMandatory PropertyType   Values
                  ----                 ----------- ------------   ------
                  IPv4Address                 True [string]       {}
                  Name                        True [string]       {}
                  ZoneName                    True [string]       {}
                  # The host name of the Domain Name System (DNS) server, or use 'localhost' for the current node. Defaults to 'localhost'.	
                  DnsServer                  False [string]       {}
                  # Specifies the TimeToLive value of the SRV record. Value must be in valid TimeSpan string format (i.e.: Days.Hours:Minutes:Seconds.Miliseconds or 30.23:59:59.999).	
                  TimeToLive                 False [string]       {}
                  Ensure                     False [string]       {Absent | Present}
                  PsDscRunAsCredentia1       False [PSCredential] {}
                  DependsOn                  False [string[]]     {}
                #>

                DnsRecordA $Datum.Resource_Title {
                  IPv4Address             =    [System.String]$Datum.IPv4Address
                  Name                    =    [System.String]$Datum.Name
                  ZoneName                =    [System.String]$Datum.ZoneName
                  DnsServer               =    [System.String]$Datum.DnsServer
                  TimeToLive              =    [System.String]$Datum.TimeToLive
                  Ensure                  =    [System.String]$Datum.Ensure
                  #PsDscRunAsCredential   =    [PSCredential]$Datum.PsDscRunAsCredential
                }
              }
              'CNAME' {
                <#
                  start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsRecordCname'
                  Get-DscResourceProperty -ModuleName 'DnsServerDsc' -ResourceName 'DnsRecordCname' | clip.exe
                  Get-DscResource -Name 'DnsRecordCname' -Module 'DnsServerDsc' -Syntax

                  DnsRecordCname "asdf asdf" {
                    HostNameAlias        = [System.String]
                    Name                 = [System.String]
                    ZoneName             = [System.String]
                    DnsServer            = [System.String]
                    TimeToLive           = [System.String]
                    Ensure               = [System.String]{ Absent | Present }
                    PsDscRunAsCredentia1 = [PSCredential]
                    DependsOn            = [System.String[]]
                  }
                #>

                DnsRecordCname $Datum.Resource_Title {
                  HostNameAlias           =    [System.String]$Datum.HostNameAlias
                  Name                    =    [System.String]$Datum.Name
                  ZoneName                =    [System.String]$Datum.ZoneName
                  DnsServer               =    [System.String]$Datum.DnsServer
                  TimeToLive              =    [System.String]$Datum.TimeToLive
                  Ensure                  =    [System.String]$Datum.Ensure
                  #PsDscRunAsCredential   =    [PSCredential]$Datum.PsDscRunAsCredential              
                }
              }
            }
          }
        }
      }
    }
  }
  #endregion
}












<#
  ${All Resource Records in AD Zone_v1} = $Node.New_AD_Forest.'All Resource Records in AD Zone_v1'
  if ($null -ne ${All Resource Records in AD Zone_v1}) {}
  for ($i = 0; $i -lt $Node.New_AD_Forest.All_RRs_All_Zones.Count; $i++) {
    if ($Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A.Count) { # Execute if the DNS Zone contains 1 or more statically set A Resource Records |
      for ($j = 0; $j -lt $Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A.Count; $j++) {
        DnsRecordA $Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].Resource_Title {
          IPv4Address           = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].Rdata
          Name                  = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].Name        
          ZoneName              = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].ZoneName
          DnsServer             = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].DnsServer
          #TimeToLive           = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].TimeToLive
          Ensure                = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].Ensure
          #PsDscRunAsCredential = [PSCredential]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.A[$j].PsDscRunAsCredential
        }
      }
    }
    if ($Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME.Count) { # Execute if the DNS Zone contains 1 or more statically set CNAME Resource Records |
      for ($k = 0; $k -lt $Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME.Count; $k++) {
        DnsRecordCname $Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].Resource_Title {
          HostNameAlias         = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].HostNameAlias
          Name                  = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].Name
          ZoneName              = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].ZoneName
          DnsServer             = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].DnsServer
          #TimeToLive           = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].TimeToLive
          Ensure                = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].Ensure
          #PsDscRunAsCredential = [PSCredential]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.CNAME[$k].PsDscRunAsCredential
        }
      }
    }
  }
#>


<#
  if ($Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS.Count) { # Execute if the DNS Zone contains 1 or more statically set NS Resource Records |
    for ($l = 0; $l -lt $Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS.Count; $l++) {
      DnsRecordNs "DNS RR NS_$($Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].NameServerHostName)_$($i)_$($l)" {
        DomainName = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].DomainName
        NameServer = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].NameServer
        ZoneName   = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].ZoneName
        DnsServer  = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].DnsServer
        Ensure     = [System.String]$Node.New_AD_Forest.All_RRs_All_Zones[$i].RR.NS[$l].Ensure
      }
    }
  }
#>

<# start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsRecordNs' 
  DnsRecordNs "" {
    # Specifies the fully qualified DNS domain name for which the NameServer is authoritative. 
    # It must be a subdomain of the zone or the zone itself. 
    # To specify all subdomains, use the '*' character (i.e.: *.contoso.com). (Key Parameter)	
    DomainName = [System.String]

    # Specifies the name server of a domain. 
    # This should be a fully qualified domain name, not an IP address (Key Parameter)	
    NameServer = [System.String]

    # Specifies the name of a DNS zone. (Key Parameter)	
    ZoneName = [System.String]

    # The host name of the Domain Name System (DNS) server, or use 'localhost' for the current node.
    # Defaults to 'localhost'.	
    DnsServer = [System.String]

    # Specifies the TimeToLive value of the SRV record.
    # Value must be in valid TimeSpan string format (i.e.: Days.Hours:Minutes:Seconds.Miliseconds or 30.23:59:59.999).	
    TimeToLive = [System.String]

    Ensure = [System.String]{ Absent | Present }
    PsDscRunAsCredentia1 = [PSCredential]
    DependsOn = [System.String[]]
  }
#>


#region | DnsServerClientSubnet |
<#
  start msedge.exe 'https://github.com/dsccommunity/DnsServerDsc/wiki/DnsServerClientSubnet'

  #@('10','12','14','16','18','20') | % {

  (ql '10' '12' '14' '16' '18' '20') | % {
    $_Var_Name = "vlan$_"
    $Name_Of_VLAN = Get-Variable -Name $_Var_Name | % 'Value'
    $IPv4_Sn_CIDR = "10.44.$_.0/23"

    DnsServerClientSubnet "DNS Client Subnet_$Name_Of_VLAN" {
      Name                 = [System.String]$Name_Of_VLAN
      Ensure               = [System.String]"Present"
      IPv4Subnet           = [System.String[]]($IPv4_Sn_CIDR) # An array of IPv4 Subnets in CIDR notation: 10.44.10.0/23
      #IPv6Subnet          = [System.String[]] # An array of IPv6 Subnets in CIDR notation: 
      PsDscRunAsCredentia1 = $(switch (Get-CimInstance -ClassName 'Win32_ComputerSystem' | % 'PartOfDomain') {$true {[PSCredential]$Node.Domain_Credential}; $false {[PSCredential]$Node.Local_Credential}})
      #DependsOn            = $Dependencies_All_DNS_Zones_and_RRs_A_CNAME
    }
  }
#>
#endregion


<#
  $All = Get-ChildItem -Path "$env:PMs\DnsServerDsc" -Recurse -File
  $Extensions = $All | % 'extension' | sort | get-unique

  $All | ForEach-Object -Process {
    $IsPresent = (Get-Content -Path $_.FullName -raw) -match 'scaven'
    if ($IsPresent) {
      $_.FullName
    }
  }

  code "$env:PMs\DnsServerDsc\3.0.3\DnsServerDsc.psm1"
  code "$env:PMs\DnsServerDsc\3.0.3\DnsServerDsc.psd1"
  code "$env:PMs\DnsServerDsc\3.0.3\DSCResources\DSC_DnsServerZoneAging\DSC_DnsServerZoneAging.psm1"
  code "$env:PMs\DnsServerDsc\3.0.3\DSCResources\DSC_DnsServerZoneAging\DSC_DnsServerZoneAging.schema.mof"
  code "$env:PMs\DnsServerDsc\3.0.3\DSCResources\DSC_DnsServerZoneAging\README.md"
  code "$env:PMs\DnsServerDsc\3.0.3\DSCResources\DSC_DnsServerZoneAging\en-US\about_DnsServerZoneAging.help.txt"
  code "$env:PMs\DnsServerDsc\3.0.3\en-US\about_DnsServerScavenging.help.txt"
  code "$env:PMs\DnsServerDsc\3.0.3\en-US\DnsServerScavenging.strings.psd1"
#>