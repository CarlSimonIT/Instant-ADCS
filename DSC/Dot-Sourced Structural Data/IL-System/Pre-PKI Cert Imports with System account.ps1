${Import Pre-PKI Global Certificate Signer} = $Node.'Import Pre-PKI Global Certificate Signer'
if ($null -ne ${Import Pre-PKI Global Certificate Signer}) {
  if (
    $null -ne ${Import Pre-PKI Global Certificate Signer}.Location   -and `
    $null -ne ${Import Pre-PKI Global Certificate Signer}.Store      -and `
    $null -ne ${Import Pre-PKI Global Certificate Signer}.Thumbprint
  ) {
    CertificateImport ${Import Pre-PKI Global Certificate Signer}.Resource_Title {
      Location                   =      [System.String]${Import Pre-PKI Global Certificate Signer}.Location
      Store                      =      [System.String]${Import Pre-PKI Global Certificate Signer}.Store
      Thumbprint                 =      [System.String]${Import Pre-PKI Global Certificate Signer}.Thumbprint
      FriendlyName               =      [System.String]${Import Pre-PKI Global Certificate Signer}.FriendlyName
      Path                       =      [System.String]${Import Pre-PKI Global Certificate Signer}.Path
      Ensure                     =      [System.String]${Import Pre-PKI Global Certificate Signer}.Ensure
      #PsDscRunAsCredential      =      [PSCredential]${Import Pre-PKI Global Certificate Signer}.PsDscRunAsCredential
      DependsOn                  =      ${Dependencys Event Log Channel Status}
    }

    ${Dependency Import Pre-PKI Global Certificate Signer} = [System.String[]]@(
      "[CertificateImport]$(${Import Pre-PKI Global Certificate Signer}.Resource_Title)"
    )
  }
}

${Import Pre-PKI Global Code Signer} = $Node.'Import Pre-PKI Global Code Signer'
if ($null -ne ${Import Pre-PKI Global Code Signer}) {
  if (
    $null -ne ${Import Pre-PKI Global Code Signer}.Location   -and `
    $null -ne ${Import Pre-PKI Global Code Signer}.Store      -and `
    $null -ne ${Import Pre-PKI Global Code Signer}.Thumbprint
  ) {
    CertificateImport ${Import Pre-PKI Global Code Signer}.Resource_Title {
      Location                   =       [System.String]${Import Pre-PKI Global Code Signer}.Location
      Store                      =       [System.String]${Import Pre-PKI Global Code Signer}.Store
      Thumbprint                 =       [System.String]${Import Pre-PKI Global Code Signer}.Thumbprint
      FriendlyName               =       [System.String]${Import Pre-PKI Global Code Signer}.FriendlyName
      Path                       =       [System.String]${Import Pre-PKI Global Code Signer}.Path
      Ensure                     =       [System.String]${Import Pre-PKI Global Code Signer}.Ensure
      #PsDscRunAsCredential      =       [PSCredential]${Import Pre-PKI Global Code Signer}.PsDscRunAsCredential
      DependsOn                  =       ${Dependency Import Pre-PKI Global Certificate Signer}
    }

    ${Dependency Import Pre-PKI Global Code Signer} = [System.String[]]@(
      "[CertificateImport]$(${Import Pre-PKI Global Code Signer}.Resource_Title)"
    )
  }
}


<#
  $NodeMgmtCname = ${DHCP Server 00 Mgmt Cname}
  $N0de = $ConfigurationData.AllNodes.Where({
    $_.NodeMgmtCname -eq $NodeMgmtCname
  })
  ${Import Pre-PKI Server Authentication CER Files} = $N0de.'Import Pre-PKI Server Authentication CER Files'
#>



${Import Pre-PKI Server Authentication CER Files} = $Node.'Import Pre-PKI Server Authentication CER Files'
if ($null -ne ${Import Pre-PKI Server Authentication CER Files}) {
  ${Dependencys Import Pre-PKI Server Authentication CER Files} = [System.Collections.ArrayList]::New()

  foreach (${Import Server Authentication CER File} in ${Import Pre-PKI Server Authentication CER Files}) {
    if (
      $null -ne ${Import Server Authentication CER File}.Location   -and `
      $null -ne ${Import Server Authentication CER File}.Store      -and `
      $null -ne ${Import Server Authentication CER File}.Thumbprint
    ) {
      CertificateImport ${Import Server Authentication CER File}.Resource_Title {
        Location                   =      [System.String]${Import Server Authentication CER File}.Location
        Store                      =      [System.String]${Import Server Authentication CER File}.Store
        Path                       =      [System.String]${Import Server Authentication CER File}.Path
        FriendlyName               =      [System.String]${Import Server Authentication CER File}.FriendlyName
        Thumbprint                 =      [System.String]${Import Server Authentication CER File}.Thumbprint
        Ensure                     =      [System.String]${Import Server Authentication CER File}.Ensure
        #PsDscRunAsCredential      =      [PSCredential]${Import Server Authentication CER File}.PsDscRunAsCredential
        DependsOn                  =      ${Dependency Import Pre-PKI Global Code Signer}
      }

      ${Dependencys Import Pre-PKI Server Authentication CER Files}.Add(
        [System.String]"[CertificateImport]$(${Import Server Authentication CER File}.Resource_Title)"
      ) | Out-Null
    }
  }
}

<#

#>

${Import Pre-PKI Client Authentication CER Files} = $Node.'Import Pre-PKI Client Authentication CER Files'
if ($null -ne ${Import Pre-PKI Client Authentication CER Files}) {
  ${Dependencys Import Pre-PKI Client Authentication CER Files} = [System.Collections.ArrayList]::New()

  foreach (${Import Client Authentication CER File} in ${Import Pre-PKI Client Authentication CER Files}) {
    if (
      $null -ne ${Import Client Authentication CER File}.Location   -and `
      $null -ne ${Import Client Authentication CER File}.Store      -and `
      $null -ne ${Import Client Authentication CER File}.Thumbprint
    ) {
      CertificateImport ${Import Client Authentication CER File}.Resource_Title {
        Location                   =      [System.String]${Import Client Authentication CER File}.Location
        Store                      =      [System.String]${Import Client Authentication CER File}.Store
        Thumbprint                 =      [System.String]${Import Client Authentication CER File}.Thumbprint
        FriendlyName               =      [System.String]${Import Client Authentication CER File}.FriendlyName
        Path                       =      [System.String]${Import Client Authentication CER File}.Path
        Ensure                     =      [System.String]${Import Client Authentication CER File}.Ensure
        #PsDscRunAsCredential      =      [PSCredential]${Import Client Authentication CER File}.PsDscRunAsCredential
        DependsOn                  =      ${Dependencys Import Pre-PKI Server Authentication CER Files}
      }

      ${Dependencys Import Pre-PKI Client Authentication CER Files}.Add(
        [System.String]"[CertificateImport]$(${Import Client Authentication CER File}.Resource_Title)"
      ) | Out-Null
    }
  }
}