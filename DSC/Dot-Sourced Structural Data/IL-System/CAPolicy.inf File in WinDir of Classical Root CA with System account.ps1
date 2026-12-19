${CAPolicy Non-ANSI.inf File for Classical Root CA} = $Node.'CAPolicy Non-ANSI.inf File for Classical Root CA'
if ($null -ne ${CAPolicy Non-ANSI.inf File for Classical Root CA}) {
  # CAPolicy.inf file for the quantum-unsafe Root Certification Authority
  # Must establish before installing Windows Features for ADCS

  File ${CAPolicy Non-ANSI.inf File for Classical Root CA}.Resource_Title {
    DestinationPath          =    [System.String]${CAPolicy Non-ANSI.inf File for Classical Root CA}.DestinationPath
    Contents                 =    [System.String]${CAPolicy Non-ANSI.inf File for Classical Root CA}.Contents
    Type                     =    [System.String]${CAPolicy Non-ANSI.inf File for Classical Root CA}.Type
    Force                    =    [System.Boolean]${CAPolicy Non-ANSI.inf File for Classical Root CA}.Force
    #Credential              =    [PSCredential]${CAPolicy Non-ANSI.inf File for Classical Root CA}.Credential
    Ensure                   =    [System.String]${CAPolicy Non-ANSI.inf File for Classical Root CA}.Ensure
    #PsDscRunAsCredential    =    [PSCredential]${CAPolicy Non-ANSI.inf File for Classical Root CA}.PsDscRunAsCredential
    DependsOn                =    ${Dependencys Event Log Channel Status}
  }

  ${Dependency CAPolicy Non-ANSI.inf File for Classical Root CA} = [System.String[]]@(
    "[File]$(${CAPolicy Non-ANSI.inf File for Classical Root CA}.Resource_Title)"
  )
}

# The CAPolicy.inf file must be ANSI-encoded.
${ANSI-Encoded Inf File} = $Node.'ANSI-Encoded Inf File'
if ($null -ne ${ANSI-Encoded Inf File}) {
  AnsiEncodedTextFile ${ANSI-Encoded Inf File}.Resource_Title {
    PathOfAnsiEncodedTextFile           =      [System.String]${ANSI-Encoded Inf File}.PathOfAnsiEncodedTextFile
    PathOfNonAnsiEncodedTextFile        =      [System.String]${ANSI-Encoded Inf File}.PathOfNonAnsiEncodedTextFile
    Ensure                    =      [System.String]${ANSI-Encoded Inf File}.Ensure
    #PsDscRunAsCredential     =      [PSCredential]${ANSI-Encoded Inf File}.PsDscRunAsCredential
    DependsOn                 =      ${Dependency CAPolicy Non-ANSI.inf File for Classical Root CA}
  }

  ${Dependency CAPolicy.inf for Root CA} = [System.String[]]@(
    "[AnsiEncodedTextFile]$(${ANSI-Encoded Inf File}.Resource_Title)"
  )
}

<# Notes |
  $path = "$env:WinDir\CAPolicy.inf"
  $encoding = [System.Text.Encoding]::Default
  $bytes = $encoding.GetPreamble() + $encoding.GetBytes(${CAPolicy.inf for Root CA Here-String})
  [System.IO.File]::WriteAllBytes($path,$bytes)
#>