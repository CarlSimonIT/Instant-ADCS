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


#### Hardware-specific Drivers (Optional)
Drivers specific to your hardware is not something this project can automate. You will have to undertake this manual work yourself, if you so desire. My example will feature a Dell Precision 3460 SFF. 

<details>
  <summary>WinPE Drivers</summary>

  Dell Command | Deploy WinPE 11.0 Driver Pack
  Driver Id : KHF4P 
  Importance : Optional
  Version : 1.0, A11
  Release Date : 14 Oct 2026
  Download Type : Driver
  Category : Systems Management
  This package contains the Dell Command | Deploy WinPE Driver Pack. 
  Dell Command | Deploy WinPE Driver Pack contains the drivers in the form of .cab files for Dell systems. 
  This driver pack helps with the Windows operating system deployment process by using 
    Microsoft End Point Manager Configuration Manager (MEMCM) or 
    Microsoft System Center Configuration Manager (SCCM), and 
    Microsoft Deployment Toolkit (MDT). 
  To see the list of drivers that are updated as part of the driver pack, open Dell Command | Deploy Driver Pack and 
  click the download link for your system.



  https://dl.dell.com/FOLDER15124565M/1/WinPE11.0-Drivers-A11-KHF4P.xml
  https://dl.dell.com/FOLDER15124566M/1/WinPE11.0-Drivers-A11-KHF4P.html

  Confirm working directory is still cloning repo folder.   
  ```powershell
  ${Intermediary Partial Path} = 'InterM3d\mc3'
  $CloningRepoFolder = Get-Item -Path "$env:UserProfile\GitHub\${Intermediary Partial Path}\CarlSimonIT"
  Set-Location -Path "$CloningRepoFolder"
  $ProjectTitle = Import-CliXml -Path ".\.CommonItems\ProjectTitle.clixml"
  & ".\$ProjectTitle\Drivers.ps1"
  ```

  Dot-source the unique identifers for removable external bootable media. Mount the boot.wim inside the WinPE volume. 
  ```powershell

  ```
</details>





### (Refine)


  
<details>
<summary>THINGS YOU NEED BEFORE STARTING</summary>

Get these devices. Sign up for these accounts. 

## Hardware

<details>
<summary>Computers</summary>

1. Technician PC running a client edition of Windows 11.  
2. A desktop computer with at least 1 blank hard drive. This Hyper-V host machine will run Windows Server 2025 Datacenter. 
    * Minimum 16GB RAM
    * Virtualization-capable CPU
    * 3+ USB ports. 
    * Empty internal PCIe x1 slots (recommended)

</details>

<details>
<summary>External Computer Peripherals</summary>

1. Three (3) NTFS-formatted USB flash drives: Two for data storage and 1 for bootable media. Source USB flash drives from different manufacturers to distinguish in UEFI/BIOS boot menu. 
    * **usbImagesApps** will contain multiple .iso image files, VHDX files, and application installation files. 
    * **usbDscInstructions** delivers 2-3 MB of scripts in as part of bare-metal OS deployment.
    * Bootable media USB will deploy an instance of Windows Server 2025 to bare-metal of desktop computer.
    * Perhaps a table is better suited to communicate this and other  requirements
2. Device capable of sending keystrokes to the computer via hardware macros/built-in software. Examples include the Retikal Pro Gaming Mouse from IOGear and the Rubber Ducky from Hak5. The device must not rely on an app installed within the OS. 
</details>

<details>
<summary>Internal Computer Peripherals</summary>

PCIe add-on cards for Ethernet. 
</details>

<details>
<summary>Network Devices</summary>

* Two MikroTik hEX S RB760iGS routers
* Cisco small business switch
* 3+ unmanaged switches
</details>

<details>
<summary>Network Components</summary>

* USB-to-Ethernet dongles
* 2 SFP-to-Ethernet adapters
* Ethernet cables of varying length. Possibly those connector dealies. 
</details>

<details>
<summary>Optional</summary>

Small multi-colored lanyards for the USBs.
</details>

## Accounts
<details>
<summary>Microsoft Account</summary>

* Sign up for a free Microsoft Account and visit the [OneDrive online portal](https://onedrive.live.com) to confirm functionality.   
</details>

<details>
<summary>Bitwarden</summary>

* Sign up for a free Bitwarden account. Generate an Access Token & a Machine Token. 
</details>
  
</details>

<details>

<summary>START HERE</summary>
  Tasks below are directed towards preparing **usbImagesApps**, **usbDscInstructions**, and your bootable media. The "All Users All Hosts" Windows PowerShell profile (`%SystemRoot%\System32\WindowsPowerShell\v1.0\profile.ps1`) defines variables and functions necessary for the configuration of our external storage and the construction of our 3-tier AD-integrated PKI. 

  Rename your current profile.ps1: 
  ```powershell
  . "$env:SystemRoot\System32\WindowsPowerShell\v1.0\profile.ps1"
  Rename-Item -Path "$env:SystemRoot\System32\WindowsPowerShell\v1.0\profile.ps1" -NewName "profile Backup.ps1" -Force -PassThru
  ```

  <details>
  <summary>SLOW DOWN, I WANT TO UNDERSTAND THE DETAILS</summary>

  ## Software
  <details>
  <summary>OS Images</summary>

  * Windows Server 2025 ISO file
  * Windows 11 Enterprise ISO file
  </details>

  <details>
  <summary>Windows Updates</summary>

  Visit catalog.update.microsoft.com and download latest updates for Windows Server 2025 and Windows 11.
  </details>

  <details>
  <summary>Apps</summary>

  ### Bitwarden CLI
  Download from winget. 
  ### PowerShell 7-x64
  Download from winget. 
  ### Visual Studio Code
  Download 64-bit system installer. 
  ### OneDrive
  Download from Onedrive. 
  ### 7-Zip
  Download from internet. 
  ### MikroTik WinBox
  Download WinBox 4 from MikroTik website. 
  ### Rufus
  Download from internet. 
  </details>

  <details>
  <summary>Drivers</summary>

  * Ethernet drivers provided by the manufacturer of the USB-to-Ethernet dongles. Ethernet driver provided by Windows Server 2025 is insufficient. I learned that the hard way. 
  </details>
  
  <details>
  <summary>Modules</summary>

  Streamlined the complexity away from you. 

  <details>
  <summary>DSC Resource modules from the PowerShell Gallery/GitHub</summary>

  Download and install these DSC Resouce modules from GitHub or the PowerShell Gallery: 
  * xPSDesiredStateConfiguration
  * ComputerManagementDsc
  * WSManDsc
  * CertificateDsc
  * StorageDsc (prerelease version with that one screwball resource to create VHDX files)
  * ActiveDirectoryDsc
  * ActiveDirectoryCSDsc
  * NetworkingDsc
  * HyperVDsc
  * cHyper-V
  </details>
  
  <details>
  <summary>DSC Resource modules from this GitHub account</summary>

  Instant-ADCS requires custom authored DSC Resource modules available from this GitHub account: 
  * AdHocDsc
  * AdHocComposites? Or is that created in-code? 
  </details>
  
  <details>
  <summary>PowerShell 7 modules from this GitHub account</summary>

  Mainly for the generation & storage of extremely long passwords that persist across environment tear-downs & rebuilds. 
  * Secure-Automations-Toolset
  </details>
  

  </details>


  </details>

  <details>
  <summary>HURRY UP, I JUST WANT TO GET THROUGH THIS</summary>

  Launch Windows PowerShell as a standard user and execute this script. Note 'Execution Policy'. 

  ```powershell
  & "FileName0.ps1"
  ```
  </details>
</details>


<details>
<summary>Burn through these instructions</summary>

Blah BLah BLaH

<details>
  <summary>Do this, this, and this</summary>

  ```powershell
  ```


  ```powershell
  ```


  ```powershell
  ```


  ```powershell
  ```


  ```powershell
  ```


  ```powershell
  ```
</details>



```powershell
```

</details>

