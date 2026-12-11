# Instant-ADCS
Quickly and securely build an Active Directory-integrated 3-tier PKI with Desired State Configuration v1.1.

### Requirements
<details>
  <summary>Three (3) External Storage Devices</summary>

  To distinguish between the disk drives, all three external storage devices are advised to originate from different OEMs. Minimum size of `usbDscInstructions` is 1GB while `usbImagesApps` should hold at least 32GB. Neither disk will be reformatted. Disk `usbDeployOS` serves as bootable media for the bare-metal installation of Windows Server 2025, so a 16GB drive should be sufficient. 

  ![Three (3) External Storage Devices](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Three%20(3)%20External%20Storage%20Devices.png?raw=true)

</details>

> [!CAUTION]
> All data on `usbDeployOS` will be permanently deleted. Transplant any contents you do not want destroyed to another device. 

<details>
  <summary>Technician PC running Windows 11</summary>

  <h1 style="border:2px solid Tomato;">
  
  ![Technician PC running Windows 11 Obverse](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Technician%20PC%20running%20Windows%2011%20Obverse.png?raw=true)

  ![Technician PC running Windows 11 Reverse](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Technician%20PC%20running%20Windows%2011%20Reverse.png?raw=true)
  
  </h1>
</details>

<details>
  <summary>Hyper-V Host Computer</summary>

  DSC configurations in this project detect total physical memory, fixed SATA/NVMe devices, and total storage. RAM is allocated to virtual machines in proportion to in-code weights. Storage Spaces Virtual Disks are implemented if 4 or more fixed disks are detected. 

  <h1 style="border:2px solid DodgerBlue;">

  ![Hyper-V Host Front](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Hyper-V%20Host%20Obverse.png?raw=true)

  ![Hyper-V Host Side](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Hyper-V%20Host%20Side.png?raw=true)

  </h1>

  Multiple network adapters are optional. DSC configurations dedicate interfaces to a single purpose (e.g., OS instance management or services) if corresponding hardware is detected. 

  <h1 style="border:2px solid Violet;">
  
  ![Hyper-V Host Back](https://github.com/CarlSimonIT/Instant-ADCS/blob/main/Start/Visuals/Hyper-V%20Host%20Reverse.png?raw=true)

  </h1>
</details>

<details>
  <summary>Bitwarden Account</summary>

  Create a Bitwarden account and generate a <ins>Client ID</ins> and <ins>Client Secret</ins>. 
  
  Review the README.md of [Secure-Automations-Toolset](https://github.com/CarlSimonIT/Secure-Automations-Toolset) for details. 
</details>


### New Local Standard Account
Exporting the contents of the Windows Credential Manager is the critical final step in this workflow. Using a new non-administrative local account is advised to ensure that only secure strings directly relevant to Instant-ADCS are exported. 

Launch Windows PowerShell in an elevated security context and execute the lines below:  

<details>
  <summary>New Temporary Non-Privileged Local Account</summary>

  ```powershell
  $Name = 'Delete This Account'
  $BadPassword = ConvertTo-SecureString -AsPlainText 'BadPassword!' -Force
  $HT = @{
    Name                     = $Name
    Password                 = $BadPassword
    FullName                 = $Name
    AccountExpires           = (Get-Date).AddDays(1)
    Description              = 'Temp user for new Instant-ADCS external media'
    Disabled                 = $false
    PasswordNeverExpires     = $false
    UserMayNotChangePassword = $false
  }
  New-LocalUser @HT
  Add-LocalGroupMember -Group 'Users' -Member $Name
  ```
</details>

Log off this current session, authenticate back into Windows with the newly created local account, and return to these instructions. 

### Build External Media
Launch Windows PowerShell in a non-elevated security context. 

> [!NOTE]
> Stated differently, do *NOT* right-click the Windows PowerShell icon and select Run As Administrator. 

<details>
  <summary>
  Install User-Scope Git with WinGet. 
  </summary>

  ```powershell
  ${powershell.exe owner Identity} = [Security.Principal.WindowsIdentity]::GetCurrent()
  ${powershell.exe owner Access} = [Security.Principal.WindowsPrincipal]${powershell.exe owner Identity}
  ${Current powershell.exe process is running at Integrity Level-High} = (${powershell.exe owner Access}).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
  
  if (${Current powershell.exe process is running at Integrity Level-High}) {
    throw "Re-launch Windows PowerShell WITHOUT selecting Run As Administrator!"
    exit
  } else {winget.exe install --id 'Git.Git' --scope 'user' --source 'winget'}
  ```
</details>

<details>
  <summary>
  Create and Relocate to New Directory for Cloning Multiple GitHub Repositories. 
  </summary>

  Configure a new directory for cloning multiple GitHub repositories. <span style="font-family:Consolas;font-size:1.05em;">Instant-ADCS</span> requires `CarlSimonIT` as the BaseName of this directory. Ensure the folder exists and then set as current working directory: 

  ```powershell
  ${Intermediary Partial Path} = 'GitHub'
  $CloningRepoPath = "$env:UserProfile\${Intermediary Partial Path}\CarlSimonIT"
  $CloningRepoFolder = try {
    Get-Item -Path $CloningRepoPath -ErrorAction 'Stop'
  } catch {
    New-Item -Path $CloningRepoPath -ItemType 'Directory' -Force
  }
  Set-Location -Path "$CloningRepoFolder"
  ```
</details>

<details>
  <summary>
  Clone Instant-ADCS and Secure-Automations-Toolset.
  </summary>

  Clone the <span style="font-family:Consolas;font-size:1.05em;">Instant-ADCS</span> and [Secure-Automations-Toolset](https://github.com/CarlSimonIT/Secure-Automations-Toolset) repositories into their own dedicated directories:  

  ```powershell
  $GitHubRepositoryName = 'Secure-Automations-Toolset'
  $GitHubRepositoryURL = "https://github.com/CarlSimonIT/$GitHubRepositoryName.git"
  . "$env:LocalAppData\Programs\Git\bin\git.exe" clone $GitHubRepositoryURL $GitHubRepositoryName

  $GitHubRepositoryName = 'Instant-ADCS'
  $GitHubRepositoryURL = "https://github.com/CarlSimonIT/$GitHubRepositoryName.git"
  . "$env:LocalAppData\Programs\Git\bin\git.exe" clone $GitHubRepositoryURL $GitHubRepositoryName
  ```
</details>

<details>
  <summary>
  Define New Hidden Directory for Temporary Objects.
  </summary>

  Deploy a new hidden folder for downloads, information exchange between PowerShell process instances/versions, image creation, etc.: 

  ```powershell
  $path = ".\.CommonItems"
  $folder = try {
    Get-Item -Path $path -ErrorAction 'Stop'
  } catch {
    New-Item -Path $path -ItemType 'Directory' -Force
  }
  attrib.exe +h "$folder"
  ```
</details>

<details>
  <summary>
  Set Execution Policy for this PowerShell 5.1 Process to <span style="font-family:Consolas;font-size:1.05em;">RemoteSigned</span>. 
  </summary>

  Update process-scope Execution Policy:  

  ```powershell
  Set-ExecutionPolicy -ExecutionPolicy 'RemoteSigned' -Scope 'Process'
  ```

  No need to update the user or machine-scope PowerShell Execution Policy. 
</details>

<details>
  <summary>
  Establish the Five Mandatory Variables.
  </summary>

  Most variable values are pre-selected but all variables are still user-configurable. The five (and counting) variables requiring specification are:  

  > 1. Email address of the online Bitwarden Account.  
  > 
  > 2. Pre-Windows 2000 NetBIOS name of your Active Directory domain. See [naming constraints](https://learn.microsoft.com/en-us/troubleshoot/windows-server/active-directory/naming-conventions-for-computer-domain-site-ou#netbios-domain-names) for allowed values.   
  > 
  > 3. Character sequence representing a DNS namespace. This project wraps the user-supplied DNS namespace between `ad.` and `.INTERNAL` to produce the DNS domain name of the root domain in the AD forest.  
  > 
  > 4. The BIOS serial number of Hyper-V Host, and _not_ the Technician PC. Uncover the value by executing the line below on the Hyper-V Host: 
  > 
  > ```powershell
  > Get-CimInstance -ClassName 'Win32_BIOS' | Select-Object -ExpandProperty 'SerialNumber'
  > ```
  > 
  > 5. The `InterfaceDescription` of the network adapter integrated into the motherboard of the Hyper-V Host, and _not_ the Technician PC. 

  To demonstrate: 
  
  ```powershell
  ${Bitwarden Account Email Address} = 'pwdsec3@gmail.com'
  ${NetBIOS Name of Root Domain in AD Forest} = 'NET-W0RK'
  ${Substring from DNS Namespace of Root Domain in AD Forest} = -join((0..24)|%{'-.'})+'-'
  ${IfDesc of Mobo-Integrated NIC} = 'Intel(R) Ethernet Connection (17) I219-LM'
  ${BIOS SerialNo. of HvH} = '7F91704'
  ```
</details>

<details>
  <summary>
  Launch the Start.ps1 Script and Follow the Instructions Presented.
  </summary>

  ```powershell
  $InputHT = @{
    'Bitwarden Account Email Address'                          = ${Bitwarden Account Email Address}
    'NetBIOS Name of Root Domain in AD Forest'                 = ${NetBIOS Name of Root Domain in AD Forest}
    'Substring from DNS Namespace of Root Domain in AD Forest' = ${Substring from DNS Namespace of Root Domain in AD Forest}
    'IfDesc of Mobo-Integrated NIC'                            = ${IfDesc of Mobo-Integrated NIC}
    'BIOS SerialNo. of HvH'                                    = ${BIOS SerialNo. of HvH}
  }
  & '.\Instant-ADCS\Start.ps1' @InputHT
  ```

  View the PowerShell Jobs currently running:  
  ```powershell
  (Get-Job).Where({$_.State -ne 'Running'}) | Remove-Job
  Get-Job | Format-Table -AutoSize  
  ```
</details>

