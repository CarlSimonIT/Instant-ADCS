[DscResource()]
class DHCPv4ExclusionInclusion {
  
  [DscProperty(Key)]
  [ValidatePattern('\DHCPv4 Exclusion-Inclusion HT.clixml$')]
  [System.String]
  $FilePath
  
  [DscProperty(Mandatory)]
  [System.String]
  $VLAN_ID_Binary
  
  [DscProperty()]
  [System.UInt32]
  $CIDR = 22
  
  [DscProperty()]
  [ValidateRange(2,4)]
  [System.UInt32]
  $ExclusionRangeSizeMinimumValue = 2
  
  [DscProperty()]
  [ValidateRange(5,7)]
  [System.UInt32]
  $ExclusionRangeSizeMaximumValue = 6
  
  [DscProperty()]
  [ValidateRange(2,128)]
  [System.UInt32]
  $InclusionRangeSizeMinimumValue = 4
  
  [DscProperty()]
  [ValidateRange(129,256)]
  [System.UInt32]
  $InclusionRangeSizeMaximumValue = 141
  
  [DscProperty(NotConfigurable)]
  [System.Boolean]
  $Assessment
  
  [DscProperty(Mandatory)]
  [Ensure]
  $Ensure

  #%_Test Explained Here-String_%
  [System.Boolean] Test () {
    #region | Test() Subphase A | Uncover the reality |
    Write-Verbose -Message "Test() Subphase A"    
    ${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance} = Get-Item -Path ($this.FilePath) -ErrorAction 'SilentlyContinue'
    if ($null -ne ${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance}) {
      ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} = 'Yup'
    } else {
      ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} = 'Nope'
    }
    #endregion

    #region | Test() Subphase B | Consider whether this reality is desired |
    Write-Verbose -Message "Test() Subphase B"
    if (
      'Yup' -eq ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Present
    ) {
      ${DHCPv4 Exclusion-Inclusion HT} = Import-CliXml -Path ${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance}.FullName
      ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Exclusion-Inclusion Outline ArrayList']
      ${DHCPv4 Exclusion Space from CliXml Import} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Exclusion Space']
      ${DHCPv4 Inclusion Space from CliXml Import} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Inclusion Space']
      ${DHCPv4 Exclusion Ranges in DDN from CliXml Import} = ${DHCPv4 Exclusion-Inclusion HT}['DHCPv4 Exclusion Ranges in DDN']

      #region | Validate that contents of the 'DHCPv4 Exclusion-Inclusion HT' variable do not escape the parameter-defined boundaries |
      if ( #   Set $this.Assessment to $false if one of the key titles in 'DHCPv4 Exclusion-Inclusion HT' is missing |
        -not (
          $null -ne ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} -and `
          $null -ne ${DHCPv4 Exclusion Space from CliXml Import}                       -and `
          $null -ne ${DHCPv4 Inclusion Space from CliXml Import}                       -and `
          $null -ne ${DHCPv4 Exclusion Ranges in DDN from CliXml Import}
        )
      ) {
        $this.Assessment = $false
      } else { # All 4 correct key titles are confirmed to be present. Next, test whether any key-value pair in 'DHCPv4 Exclusion-Inclusion HT' are malformed.
        # $this.Assessment = $false if 1 or more are malformed. 
        # $this.Assessment = $true if none are malformed.
        
        $Octet1Binary = '0000' + [System.Convert]::ToString(10,2)
        $NetworkNumberBinary = $Octet1Binary + '00' + $this.VLAN_ID_Binary + '0000000000'
        Import-Module -Name 'Indented.Net.IP' -Cmdlet 'ConvertTo-DottedDecimalIP' -RequiredVersion '6.3.2'

        #region | Is the 'DHCPv4 Exclusion-Inclusion Outline ArrayList' key properly defined? |
        #region | Is AddressQuantity Correct? |
        $Exponent = 32 - $this.CIDR
        $AddressQuantity = ([System.Math]::Pow(2,$Exponent) - 2)
        ${Is AddressQuantity Correct?} = (${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} | Measure-Object -Sum | Select-Object -ExpandProperty 'Sum') -eq $AddressQuantity
        #endregion
        #region | Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds? |
        ${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} = $true
        for (
          $ArrayPosition = 0; 
          $ArrayPosition -lt ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}.Count; 
          $ArrayPosition++
        ) {
          if (-not ($ArrayPosition % 2)) 
          { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} ArrayList is Even, meaning an exclusion subspace is being defined |
            # If value of element in array list is NOT inside the parameter bounds, then ${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} = $FALSE
            if (
              -not (
                ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition] -ge $this.ExclusionRangeSizeMinimumValue -and `
                ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition] -le $this.ExclusionRangeSizeMaximumValue
              )
            ) {
              ${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} = $false
            }
          } 
          else 
          { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} ArrayList is Odd, meaning an inclusion subspace is being defined |
            # If value of element in array list is NOT inside the parameter bounds, then ${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} = $FALSE
            if (
              -not (
                ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition] -ge $this.InclusionRangeSizeMinimumValue -and `
                ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition] -le $this.InclusionRangeSizeMaximumValue
              )
            ) {
              ${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} = $false
            }
          }
        }
        #endregion
        #endregion

        #region | Is the 'DHCPv4 Exclusion Space' key properly defined? | Is the 'DHCPv4 Inclusion Space' key properly defined? | Is the 'DHCPv4 Exclusion Ranges in DDN' key properly defined? |
        ${Cumulative Sum of ArrayList Elements} = 0
        $TargetSubSpaceBinaryStringLength = 32 - $this.CIDR

        ${DHCPv4 Exclusion SubSpace from Calculation} = [System.Collections.ArrayList]::New()
        ${DHCPv4 Exclusion Space from Calculation} = [System.Collections.ArrayList]::New()
        ${DHCPv4 Inclusion SubSpace from Calculation} = [System.Collections.ArrayList]::New()
        ${DHCPv4 Inclusion Space from Calculation} = [System.Collections.ArrayList]::New()
        ${DHCPv4 Exclusion Ranges in DDN from Calculation} = [System.Collections.ArrayList]::New()
        for (
          $ArrayPosition = 0; 
          $ArrayPosition -lt ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}.Count; 
          $ArrayPosition++
        ) {
          if (-not ($ArrayPosition % 2)) { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} array is Even, meaning an exclusion subspace is being defined |
            #region | Generate Exclusion Subspace |
            ${Local IP Address Set in Decimal Non-Cumulative} = 1..${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition]

            ${Local IP Address Set in Decimal Cumulative} = foreach (${Local IP Address in Decimal Non-Cumulative} in ${Local IP Address Set in Decimal Non-Cumulative}) {
              ${Local IP Address in Decimal Non-Cumulative} + ${Cumulative Sum of ArrayList Elements}
            }

            ${Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Decimal Cumulative}.ForEach({
              [System.Convert]::ToString($_,2)
            })

            ${Padded Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Binary Cumulative}.PadLeft($TargetSubSpaceBinaryStringLength,'0')

            foreach (${Padded Local IP Address in Binary Cumulative} in ${Padded Local IP Address Set in Binary Cumulative}) {
              [System.Void]${DHCPv4 Exclusion SubSpace from Calculation}.Add(${Padded Local IP Address in Binary Cumulative})
              [System.Void]${DHCPv4 Exclusion Space from Calculation}.Add($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address in Binary Cumulative})
            }
            #endregion
            #region | Exclusion Ranges as DDN in ArrayList |
            [System.Void]${DHCPv4 Exclusion Ranges in DDN from Calculation}.Add(
              @{
                IPStartRange = $(
                  ConvertTo-DottedDecimalIP -IPAddress ($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address Set in Binary Cumulative}[0]) | Select-Object -ExpandProperty 'IPAddressToString'
                )
                IPEndRange   = $(
                  ConvertTo-DottedDecimalIP -IPAddress ($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address Set in Binary Cumulative}[-1]) | Select-Object -ExpandProperty 'IPAddressToString'
                )
              }
            )
            #endregion
            ${Cumulative Sum of ArrayList Elements} += ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition]
          } 
          elseif (! (-not ($ArrayPosition % 2))) { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import} array is Odd, meaning an inclusion subspace is being defined |
            #region | Generate Inclusion Subspace |
            ${Local IP Address Set in Decimal Non-Cumulative} = 1..${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition]

            ${Local IP Address Set in Decimal Cumulative} = foreach (${Local IP Address in Decimal Non-Cumulative} in ${Local IP Address Set in Decimal Non-Cumulative}) {
              ${Local IP Address in Decimal Non-Cumulative} + ${Cumulative Sum of ArrayList Elements}
            }

            ${Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Decimal Cumulative}.ForEach({
              [System.Convert]::ToString($_,2)
            })

            ${Padded Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Binary Cumulative}.PadLeft($TargetSubSpaceBinaryStringLength,'0')

            foreach (${Padded Local IP Address in Binary Cumulative} in ${Padded Local IP Address Set in Binary Cumulative}) {
              [System.Void]${DHCPv4 Inclusion SubSpace from Calculation}.Add(${Padded Local IP Address in Binary Cumulative})
              [System.Void]${DHCPv4 Inclusion Space from Calculation}.Add($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address in Binary Cumulative})
            }
            #endregion
            ${Cumulative Sum of ArrayList Elements} += ${DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import}[$ArrayPosition]
          }
        }

        ${Do all elements of DHCPv4 Exclusion Space from CliXml Import perfectly match with Calculation?} = $true
        ${Results of DHCPv4 Exclusion Space Comparison} = Compare-Object -ReferenceObject ${DHCPv4 Exclusion Space from Calculation} -DifferenceObject ${DHCPv4 Exclusion Space from CliXml Import}
        if ($null -ne ${Results of DHCPv4 Exclusion Space Comparison}) {
          ${Do all elements of DHCPv4 Exclusion Space from CliXml Import perfectly match with Calculation?} = $false
        }

        ${Do all elements of DHCPv4 Inclusion Space from CliXml Import perfectly match with Calculation?} = $true
        ${Results of DHCPv4 Inclusion Space Comparison} = Compare-Object -ReferenceObject ${DHCPv4 Inclusion Space from Calculation} -DifferenceObject ${DHCPv4 Inclusion Space from CliXml Import}
        if ($null -ne ${Results of DHCPv4 Inclusion Space Comparison}) {
          ${Do all elements of DHCPv4 Inclusion Space from CliXml Import perfectly match with Calculation?} = $false
        }

        ${Do all elements of DHCPv4 Exclusion Ranges in DDN from CliXml Import perfectly match with Calculation?} = $true
        if (${DHCPv4 Exclusion Ranges in DDN from Calculation}.Count -ne ${DHCPv4 Exclusion Ranges in DDN from CliXml Import}.Count) {
          ${Do all elements of DHCPv4 Exclusion Ranges in DDN from CliXml Import perfectly match with Calculation?} = $false
        } else {
          for (
            $ArrayPosition = 0; 
            $ArrayPosition -lt ${DHCPv4 Exclusion Ranges in DDN from Calculation}.Count; 
            $ArrayPosition++
          ) {
            if (
              ${DHCPv4 Exclusion Ranges in DDN from Calculation}[$ArrayPosition].IPStartRange -ne ${DHCPv4 Exclusion Ranges in DDN from CliXml Import}[$ArrayPosition].IPStartRange
            ) {
              ${Do all elements of DHCPv4 Exclusion Ranges in DDN from CliXml Import perfectly match with Calculation?} = $false
            }

            if (
              ${DHCPv4 Exclusion Ranges in DDN from Calculation}[$ArrayPosition].IPEndRange -ne ${DHCPv4 Exclusion Ranges in DDN from CliXml Import}[$ArrayPosition].IPEndRange
            ) {
              ${Do all elements of DHCPv4 Exclusion Ranges in DDN from CliXml Import perfectly match with Calculation?} = $false
            }
          }
        }
        #endregion
        if (
          (${Is AddressQuantity Correct?}                                                                               -eq $true) -and `
          (${Do all Elements in DHCPv4 Exclusion-Inclusion Outline ArrayList from CliXml Import obey parameter bounds?} -eq $true) -and `
          (${Do all elements of DHCPv4 Exclusion Space from CliXml Import perfectly match with Calculation?}            -eq $true) -and `
          (${Do all elements of DHCPv4 Inclusion Space from CliXml Import perfectly match with Calculation?}            -eq $true) -and `
          (${Do all elements of DHCPv4 Exclusion Ranges in DDN from CliXml Import perfectly match with Calculation?}    -eq $true)
        ) {
          ${Are the CONTENTS of the imported CliXml file acceptable?} = 'Yes'
        } else {
          ${Are the CONTENTS of the imported CliXml file acceptable?} = 'No'
        }

        if (
          ${Are the CONTENTS of the imported CliXml file acceptable?} -eq 'Yes'
        ) {
          $this.Assessment = $true
        } elseif (
          ${Are the CONTENTS of the imported CliXml file acceptable?} -eq 'No'
        ) {
          $this.Assessment = $false
        }
      }
      #endregion
    }

    if (
      'Nope' -eq ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Present
    ) {
      $this.Assessment = $false
    }

    if (
      'Yup' -eq ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Absent
    ) {
      $this.Assessment = $false
    }

    if (
      'Nope' -eq ${Does there exist on this computer a real-world file-system object whose properties match the DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Absent
    ) {
      $this.Assessment = $true
    }
    #endregion

    #region | Test() Subphase C | Return to Set() the $Assessment. If this reality is NOT desired, Set() will handle the details |
    Write-Verbose -Message "Test() Subphase C: `$Assessment = $($this.Assessment)"
    return $this.Assessment
    #endregion
  }

  #%_Set Explained Here-String_%
  [System.Void] Set () {
    Write-Verbose -Message "Call to Set()"
    if ($this.Ensure -eq [Ensure]::Present) 
    {
      # If $this.Ensure is '[Ensure]::Present' but $this.Assessment is FALSE, that means the .clixml file has been detected but is MALFORMED. 
      # Delete and proceed with a re-creation: 
      if (Test-Path -Path $this.FilePath) {
        Write-Verbose -Message "Delete malformed .clixml file"
        Set-ItemProperty -Path $this.FilePath -Name 'IsReadOnly' -Value $false
        Remove-Item -Path ($this.FilePath) -Force
      }
      
      #region | DHCPv4 Exclusion-Inclusion Outline ArrayList |
      $Exponent = 32 - $this.CIDR
      $AddressQuantity = ([System.Math]::Pow(2,$Exponent) - 2) # Minus 2 because Subnetwork number and Broadcast address are reserved. 

      :DHCPv4ExclusionInclusionOutlineArrayList while ($true) {
        ${DHCPv4 Exclusion-Inclusion Outline ArrayList} = [System.Collections.ArrayList]::New()
        $loopIndex = 0

        while (
          (${DHCPv4 Exclusion-Inclusion Outline ArrayList} | Measure-Object -Sum | Select-Object -ExpandProperty 'Sum') -lt $AddressQuantity
        ) {
          if (-not ($loopIndex % 2)) {
            $InputHT = @{
              Maximum = $this.ExclusionRangeSizeMaximumValue
              Minimum = $this.ExclusionRangeSizeMinimumValue
            }
            $ExclusionRangeSize = Get-Random @InputHT
            ${DHCPv4 Exclusion-Inclusion Outline ArrayList}.Add([System.UInt32]$ExclusionRangeSize) | Out-Null
          } 
          else {
            $InputHT = @{
              Maximum = $this.InclusionRangeSizeMaximumValue
              Minimum = $this.InclusionRangeSizeMinimumValue
            }
            $InclusionRangeSize = Get-Random @InputHT
            ${DHCPv4 Exclusion-Inclusion Outline ArrayList}.Add([System.UInt32]$InclusionRangeSize) | Out-Null
          }
          $loopIndex++
        }

        ${Exactly AddressQuantity of addrs defined?} = (${DHCPv4 Exclusion-Inclusion Outline ArrayList} | Measure-Object -Sum | Select-Object -ExpandProperty 'Sum') -eq $AddressQuantity

        if (${Exactly AddressQuantity of addrs defined?}) {
          break
        } 
        else {
          Remove-Variable -Name 'DHCPv4 Exclusion-Inclusion Outline ArrayList'
          continue DHCPv4ExclusionInclusionOutlineArrayList
        }
      }
      #endregion
      #region | DHCPv4 Exclusion Space | DHCPv4 Inclusion Space | DHCPv4 Exclusion Ranges in DDN |
      $Octet1Binary = '0000' + [System.Convert]::ToString(10,2)
      $NetworkNumberBinary = $Octet1Binary + '00' + $this.VLAN_ID_Binary + '0000000000'
      Import-Module -Name 'Indented.Net.IP' -Cmdlet 'ConvertTo-DottedDecimalIP' -RequiredVersion '6.3.2'

      ${DHCPv4 Exclusion SubSpace} = [System.Collections.ArrayList]::New()
      ${DHCPv4 Exclusion Space} = [System.Collections.ArrayList]::New()
      ${DHCPv4 Inclusion SubSpace} = [System.Collections.ArrayList]::New()
      ${DHCPv4 Inclusion Space} = [System.Collections.ArrayList]::New()
      ${DHCPv4 Exclusion Ranges in DDN} = [System.Collections.ArrayList]::New()
      ${Cumulative Sum of ArrayList Elements} = 0
      $TargetSubSpaceBinaryStringLength = 32 - $this.CIDR

      for ($ArrayPosition = 0; $ArrayPosition -lt ${DHCPv4 Exclusion-Inclusion Outline ArrayList}.Count; $ArrayPosition++) {
        if (-not ($ArrayPosition % 2)) 
        { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList} array is Even, meaning an exclusion subspace is being defined |
          #region | Generate Exclusion Subspace |
          ${Local IP Address Set in Decimal Non-Cumulative} = 1..${DHCPv4 Exclusion-Inclusion Outline ArrayList}[$ArrayPosition]

          ${Local IP Address Set in Decimal Cumulative} = foreach (${Local IP Address in Decimal Non-Cumulative} in ${Local IP Address Set in Decimal Non-Cumulative}) {
            ${Local IP Address in Decimal Non-Cumulative} + ${Cumulative Sum of ArrayList Elements}
          }

          ${Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Decimal Cumulative}.ForEach({
            [System.Convert]::ToString($_,2)
          })

          ${Padded Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Binary Cumulative}.PadLeft($TargetSubSpaceBinaryStringLength,'0')

          foreach (${Padded Local IP Address in Binary Cumulative} in ${Padded Local IP Address Set in Binary Cumulative}) {
            [System.Void]${DHCPv4 Exclusion SubSpace}.Add(${Padded Local IP Address in Binary Cumulative})
            [System.Void]${DHCPv4 Exclusion Space}.Add($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address in Binary Cumulative})
          }
          #endregion
          #region | Exclusion Ranges as DDN in ArrayList |
          [System.Void]${DHCPv4 Exclusion Ranges in DDN}.Add(
            @{
              IPStartRange = $(
                ConvertTo-DottedDecimalIP -IPAddress ($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address Set in Binary Cumulative}[0]) | Select-Object -ExpandProperty 'IPAddressToString'
              )
              IPEndRange   = $(
                ConvertTo-DottedDecimalIP -IPAddress ($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address Set in Binary Cumulative}[-1]) | Select-Object -ExpandProperty 'IPAddressToString'
              )
            }
          )
          #endregion
          ${Cumulative Sum of ArrayList Elements} += ${DHCPv4 Exclusion-Inclusion Outline ArrayList}[$ArrayPosition]
        } 
        else 
        { # Position index in ${DHCPv4 Exclusion-Inclusion Outline ArrayList} array is Odd, meaning an inclusion subspace is being defined |
          #region | Generate Inclusion Subspace |
          ${Local IP Address Set in Decimal Non-Cumulative} = 1..${DHCPv4 Exclusion-Inclusion Outline ArrayList}[$ArrayPosition]

          ${Local IP Address Set in Decimal Cumulative} = foreach (${Local IP Address in Decimal Non-Cumulative} in ${Local IP Address Set in Decimal Non-Cumulative}) {
            ${Local IP Address in Decimal Non-Cumulative} + ${Cumulative Sum of ArrayList Elements}
          }

          ${Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Decimal Cumulative}.ForEach({
            [System.Convert]::ToString($_,2)
          })

          ${Padded Local IP Address Set in Binary Cumulative} = ${Local IP Address Set in Binary Cumulative}.PadLeft($TargetSubSpaceBinaryStringLength,'0')

          foreach (${Padded Local IP Address in Binary Cumulative} in ${Padded Local IP Address Set in Binary Cumulative}) {
            [System.Void]${DHCPv4 Inclusion SubSpace}.Add(${Padded Local IP Address in Binary Cumulative})
            [System.Void]${DHCPv4 Inclusion Space}.Add($NetworkNumberBinary.Substring(0,$this.CIDR) + ${Padded Local IP Address in Binary Cumulative})
          }
          #endregion
          ${Cumulative Sum of ArrayList Elements} += ${DHCPv4 Exclusion-Inclusion Outline ArrayList}[$ArrayPosition]
        }
      }
      #endregion
      #region | DHCPv4 Exclusion-Inclusion HT |
      ${DHCPv4 Exclusion-Inclusion HT} = @{
        'DHCPv4 Exclusion-Inclusion Outline ArrayList' = ${DHCPv4 Exclusion-Inclusion Outline ArrayList}
        'DHCPv4 Exclusion Space'                       = ${DHCPv4 Exclusion Space}
        'DHCPv4 Inclusion Space'                       = ${DHCPv4 Inclusion Space}
        'DHCPv4 Exclusion Ranges in DDN'               = ${DHCPv4 Exclusion Ranges in DDN}
      }
      $path = ([System.IO.FileInfo]$this.FilePath).DirectoryName
      $folder = try {Get-Item -Path $path -ErrorAction 'Stop'} catch {New-Item -Path $path -ItemType 'Directory' -Force}
      Export-CliXml -Path $this.FilePath -InputObject (${DHCPv4 Exclusion-Inclusion HT}) # -Force
      Set-ItemProperty -Path $this.FilePath -Name 'IsReadOnly' -Value $true
      #endregion
    } 
    elseif ($this.Ensure -eq [Ensure]::Absent) 
    {
      Write-Verbose -Message "Delete .clixml file"
      Set-ItemProperty -Path $this.FilePath -Name 'IsReadOnly' -Value $false
      Remove-Item -Path ($this.FilePath) -Force
    }
  }

  #%_Get Explained Here-String_%
  [DHCPv4ExclusionInclusion] Get () {
    Write-Verbose -Message "Get () real-world state of DHCPv4ExclusionInclusion resource instance"

    $CurrentState = [System.Collections.Hashtable]::New()    

    ${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance} = Get-Item -Path ($this.FilePath) -ErrorAction 'SilentlyContinue'

    if ($null -ne ${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance}) 
    {
      $CurrentState.Add('FilePath',${OBSERVED real-world state of the file-system object which corresponds to this DSC Resource instance}.FullName)
      $CurrentState.Add('Ensure',[Ensure]::Present)
    } 
    else 
    {
      $CurrentState.Add('Ensure',[Ensure]::Absent)
    }

    return $CurrentState
  }
}