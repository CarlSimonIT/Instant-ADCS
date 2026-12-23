${Regex Pattern for IP Address File BaseName} = '^[a-z0-9-]+ [0-9a-z]$'
# IPv4 Addresses for either static IP config or written into DHCP Reservations. 
# Randomly generated and saved in a Read-Only text file. 
#region | Troubleshooting Items |
<#
  $NodeMgmtCname = ${DSC Authoring Station Mgmt Cname}
  ${Cname of Net IP Interface for Managing the VM} = ${Root CA Server Mgmt Cname};
  $N0de = $ConfigurationData.AllNodes.Where({$_.NodeMgmtCname -eq $NodeMgmtCname})
  #$N0de.'Randomly Assign Unique IPv4 Addresses to Net IP Interfaces'
  $N0de.'Randomly Assign Unique IPv4 Addresses to Net IP Interfaces' | Select-Object -PipelineVariable 'File of Random IPv4 Address in this VLAN' | ForEach-Object -Process {
    $ParentDirectory = [System.IO.FileInfo](${File of Random IPv4 Address in this VLAN}.DestinationPath) | Select-Object -ExpandProperty 'Directory'
    ${Is Exclusion-Inclusion File Defined at Time of MOF Compilation?} = Test-Path -Path "$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"
    if (${Is Exclusion-Inclusion File Defined at Time of MOF Compilation?}) {
      #Write-host -Object "`${File of Random IPv4 Address in this VLAN}.DestinationPath = $(${File of Random IPv4 Address in this VLAN}.DestinationPath)"
      $IsPresent = Test-Path -Path ${File of Random IPv4 Address in this VLAN}.DestinationPath
      if (-not $IsPresent) {
        #"$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"
        #Test-Path -Path "$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"
        ${DHCPv4 Exclusion-Inclusion HT} = Import-CliXml -Path "$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"

        $file = [System.IO.FileInfo]${File of Random IPv4 Address in this VLAN}.DestinationPath

        $file.Directory.Name -match '^(?<VLAN_Title>.+) (?<VLAN_ID_Base10_Padded>\d{4})$' | Out-Null
        $VLAN_Title = [System.String]$Matches['VLAN_Title']
        $VLAN_ID_Base10_Padded = [System.String]$Matches['VLAN_ID_Base10_Padded']

        $file.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<Network_Adapter_Index>[0-9a-z])$' | Out-Null
        $Config_Target_Mgmt_Cname = [System.String]$Matches['Config_Target_Mgmt_Cname']
        $Network_Adapter_Index = [System.String]$Matches['Network_Adapter_Index']

        $Dhcp = [System.String]${File of Random IPv4 Address in this VLAN}.Dhcp
        switch ($Dhcp) {
          'Enabled'  {
            ${IPv4 Address Sample Set} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Inclusion Space']
            $SampleSize = ${IPv4 Address Sample Set}.Count
          }
          'Disabled' {
            ${IPv4 Address Sample Set} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Exclusion Space']
            $SampleSize = ${IPv4 Address Sample Set}.Count
          }
        }


          ${All IPv4 Addresses Confirmed Unique} = $false

          $files = Get-ChildItem -Path "$env:Statics\MaxIP\IPv4\$VLAN_Title $VLAN_ID_Base10_Padded" -Recurse -File -PipelineVariable 'IPAddressFile' | Where-Object -FilterScript {
            $IPAddressFile.BaseName -match ${Regex Pattern for IP Address File BaseName}
          }


          if ($null -ne $files) {
            ${Already-Assigned IPv4 Addresses} = $files | Select-Object -PipelineVariable 'IPAddressFile' | ForEach-Object -Process {
              Get-Content -Path $IPAddressFile.FullName
            }

            do 
            {
              ${IPv4 Address Candidate} = ${IPv4 Address Sample Set}[$(Get-Random -Minimum 0 -Maximum $SampleSize)]

              if (${Already-Assigned IPv4 Addresses} -notcontains ${IPv4 Address Candidate}) {
                ${All IPv4 Addresses Confirmed Unique} = $true
              }
            } 
            until 
            (
              ${All IPv4 Addresses Confirmed Unique}
            )

            ${IPv4 Address Candidate}            
          } else {
            ${IPv4 Address Candidate} = ${IPv4 Address Sample Set}[$(Get-Random -Minimum 0 -Maximum $SampleSize)]
            ${IPv4 Address Candidate}
          }
      }      
    }
  }
#>
#endregion
$Node.'Randomly Assign Unique IPv4 Addresses to Net IP Interfaces' `
| Select-Object -PipelineVariable 'File of Random IPv4 Address in this VLAN' `
| ForEach-Object -Process {
  $ParentDirectory = [System.IO.FileInfo](${File of Random IPv4 Address in this VLAN}.DestinationPath) | Select-Object -ExpandProperty 'Directory'
  ${Is Exclusion-Inclusion File Defined at Time of MOF Compilation?} = Test-Path -Path "$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"
  if (${Is Exclusion-Inclusion File Defined at Time of MOF Compilation?}) {
    $IsPresent = Test-Path -Path ${File of Random IPv4 Address in this VLAN}.DestinationPath
    if (-not $IsPresent) {
      ${DHCPv4 Exclusion-Inclusion HT} = Import-CliXml -Path "$ParentDirectory\DHCPv4 Exclusion-Inclusion HT.clixml"
      $file = [System.IO.FileInfo]${File of Random IPv4 Address in this VLAN}.DestinationPath

      $file.Directory.Name -match '^(?<VLAN_Title>.+) (?<VLAN_ID_Base10_Padded>\d{4})$' | Out-Null
      $VLAN_Title = [System.String]$Matches['VLAN_Title']
      $VLAN_ID_Base10_Padded = [System.String]$Matches['VLAN_ID_Base10_Padded']

      $file.BaseName -match '^(?<Config_Target_Mgmt_Cname>[a-z0-9-]+) (?<Network_Adapter_Index>[0-9a-z])$' | Out-Null
      $Config_Target_Mgmt_Cname = [System.String]$Matches['Config_Target_Mgmt_Cname']
      $Network_Adapter_Index = [System.String]$Matches['Network_Adapter_Index']

      $Dhcp = [System.String]${File of Random IPv4 Address in this VLAN}.Dhcp
      switch ($Dhcp) {
        'Enabled'  {
          ${IPv4 Address Sample Set} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Inclusion Space']
          $SampleSize = ${IPv4 Address Sample Set}.Count
        }
        'Disabled' {
          ${IPv4 Address Sample Set} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Exclusion Space']
          $SampleSize = ${IPv4 Address Sample Set}.Count
        }
      }

      File ${File of Random IPv4 Address in this VLAN}.Resource_Title {
        DestinationPath           =     [System.String]${File of Random IPv4 Address in this VLAN}.DestinationPath
        Type                      =     [System.String]${File of Random IPv4 Address in this VLAN}.Type
        Attributes                =     [System.String[]]${File of Random IPv4 Address in this VLAN}.Attributes
        Contents                  =     [System.String]$(
          ${All IPv4 Addresses Confirmed Unique} = $false

          $files = Get-ChildItem -Path "$env:Statics\MaxIP\IPv4\$VLAN_Title $VLAN_ID_Base10_Padded" -Recurse -File -PipelineVariable 'IPAddressFile' | Where-Object -FilterScript {
            $IPAddressFile.BaseName -match ${Regex Pattern for IP Address File BaseName}
          }

          if ($null -ne $files) {
            ${Already-Assigned IPv4 Addresses} = $files | Select-Object -PipelineVariable 'IPAddressFile' | ForEach-Object -Process {
              Get-Content -Path $IPAddressFile.FullName
            }

            do 
            {
              ${IPv4 Address Candidate} = ${IPv4 Address Sample Set}[$(Get-Random -Minimum 0 -Maximum $SampleSize)]

              if (${Already-Assigned IPv4 Addresses} -notcontains ${IPv4 Address Candidate}) {
                ${All IPv4 Addresses Confirmed Unique} = $true
              }
            } 
            until 
            (
              ${All IPv4 Addresses Confirmed Unique}
            )

            ${IPv4 Address Candidate}            
          } else {
            ${IPv4 Address Candidate} = ${IPv4 Address Sample Set}[$(Get-Random -Minimum 0 -Maximum $SampleSize)]
            ${IPv4 Address Candidate}
          }
        )
        Force                     =     [System.Boolean]${File of Random IPv4 Address in this VLAN}.Force
        #Credential               =     [PSCredential]${File of Random IPv4 Address in this VLAN}.Credential
        Ensure                    =     [System.String]${File of Random IPv4 Address in this VLAN}.Ensure
        #PsDscRunAsCredential     =     [PSCredential]${File of Random IPv4 Address in this VLAN}.PsDscRunAsCredential
        DependsOn                 =     ${Dependencys Event Log Channel Status}
      }
    }
  }
}