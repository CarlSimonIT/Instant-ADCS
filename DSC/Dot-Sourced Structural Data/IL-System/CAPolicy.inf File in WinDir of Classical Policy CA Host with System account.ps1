# 2026-07-03 

# IMPORTANT NOTE: On instances of Windows Server that host a Subordinate CA...
## FIRST install the CA certificate & CRL of the Parent CA.
## THEN install the roles & features for ADCS. 
# Performing these tasks in a different order leads to an error: 
## 0x80092013 "The revocation function was unable to check revocation because the revocation server was offline" CRYPT_E_REVOCATION_OFFLINE

# IMPORTANT NOTE: On instances of Windows Server that host a Subordinate CA...
# -----> FIRST install the CA certificate & CRL of the Parent CA.
# -----> THEN install the roles & features for ADCS. 
# Performing these tasks in a different order leads to an error: 
###   0x80092013 "The revocation function was unable to check revocation because the revocation server was offline" CRYPT_E_REVOCATION_OFFLINE


$file = $Node.'CAPolicy Non-ANSI.inf for Subordinate Policy CA'
if ($null -ne $file) {
  File $file.Resource_Title {
    DestinationPath           =      $file.DestinationPath
    Contents                  =      $file.Contents
    Type                      =      $file.Type
    Force                     =      $file.Force
    #Credential               =      $file.Credential
    Ensure                    =      $file.Ensure
    #PsDscRunAsCredential     =      $file.PsDscRunAsCredential
    #DependsOn                =      ${Dependency Root CA CRL Import}  # No DependsOn required! 
  }
  ${Dependency CAPolicy Non-ANSI.inf for Subordinate Policy CA} = [System.String[]]@(
    "[File]$($file.Resource_Title)"
  )
}

$AnsiEncodedInfFile = $Node.AnsiEncodedInfFile
if ($null -ne $AnsiEncodedInfFile) {
  AnsiEncodedTextFile $AnsiEncodedInfFile.Resource_Title {
    PathOfAnsiEncodedTextFile         =   $AnsiEncodedInfFile.PathOfAnsiEncodedTextFile
    PathOfNonAnsiEncodedTextFile      =   $AnsiEncodedInfFile.PathOfNonAnsiEncodedTextFile
    Ensure                  =   $AnsiEncodedInfFile.Ensure
    #PsDscRunAsCredential   =   $AnsiEncodedInfFile.PsDscRunAsCredential
    DependsOn               =   ${Dependency CAPolicy Non-ANSI.inf for Subordinate Policy CA}
  }
  ${Dependency CAPolicy.inf for Policy CA1} = [System.String[]]@(
    "[AnsiEncodedTextFile]$($AnsiEncodedInfFile.Resource_Title)"
  )
}



<#
  $path = "$env:WinDir\CAPolicy.inf"
  $encoding = [System.Text.Encoding]::Default
  $bytes = $encoding.GetPreamble() + $encoding.GetBytes(${CAPolicy.inf for Policy CA1 Here-String})
  [System.IO.File]::WriteAllBytes($path,$bytes)
#>
