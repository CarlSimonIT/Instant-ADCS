[DscResource()]
class AnsiEncodedTextFile {
  [DscProperty(Key)]
  [System.String]
  $PathOfAnsiEncodedTextFile

  [DscProperty(Mandatory)]
  [System.String]
  $PathOfNonAnsiEncodedTextFile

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
    ${OBSERVED real-world state of the object which corresponds to this exact specific DSC Resource instance} = Get-Item -Path ($this.PathOfAnsiEncodedTextFile) -ErrorAction 'SilentlyContinue'
    if ($null -ne ${OBSERVED real-world state of the object which corresponds to this exact specific DSC Resource instance}) {
      ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} = 'Yup'
    } else {
      ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} = 'Nope'
    }
    #endregion

    #region | Test() Subphase B | Consider whether this reality is desired |
    Write-Verbose -Message "Test() Subphase B"
    if (
      'Yup' -eq ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Present
    ) {
      $this.Assessment = $true
    }

    if (
      'Nope' -eq ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Present
    ) {
      $this.Assessment = $false
    }

    if (
      'Yup' -eq ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} `
      -and `
      $this.Ensure -eq [Ensure]::Absent
    ) {
      $this.Assessment = $false
    }

    if (
      'Nope' -eq ${Does there exist on this computer a real-world object whose properties perfectly match the exact specific DSC Resource instance?} `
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
      Write-Verbose -Message "Test () returned `$false and Ensure = 'Present'"
      $Content = Get-Content -Path $this.PathOfNonAnsiEncodedTextFile -Raw
      $encoding = [System.Text.Encoding]::Default
      $bytes = $encoding.GetPreamble() + $encoding.GetBytes($Content)
      [System.IO.File]::WriteAllBytes($this.PathOfAnsiEncodedTextFile,$bytes)
    } 
    elseif ($this.Ensure -eq [Ensure]::Absent) 
    {
      Write-Verbose -Message "Test () returned `$false and Ensure = 'Absent'"
      Remove-Item -Path $this.PathOfAnsiEncodedTextFile
    }
  }
  
  #%_Get Explained Here-String_%
  [AnsiEncodedTextFile] Get () {
    Write-Verbose -Message "Get () real-world state of AnsiEncodedTextFile resource instance"

    $CurrentState = [System.Collections.Hashtable]::New()    

    ${OBSERVED real-world state of the object which corresponds to this exact specific DSC Resource instance} = Get-Item -Path ($this.PathOfAnsiEncodedTextFile) -ErrorAction 'SilentlyContinue'

    if ($null -ne ${OBSERVED real-world state of the object which corresponds to this exact specific DSC Resource instance}) 
    {
      $CurrentState.Add('PathOfAnsiEncodedTextFile',${OBSERVED real-world state of the object which corresponds to this exact specific DSC Resource instance}.FullName)
      $CurrentState.Add('Ensure',[Ensure]::Present)
    } 
    else 
    {
      $CurrentState.Add('Ensure',[Ensure]::Absent)
    }

    return $CurrentState
  }
}