sample good-enough simpler output:  Baseline System Enumeration Report
Generated on: 04/22/2026 14:57:00
------------------------------------
IP Address Information:
  fe80::4c5a:3fbf:21e2:7b21%12
  192.168.1.15
  127.0.0.1
------------------------------------
Current User:
  DOW-DOMAIN\darryl.james
------------------------------------
Host Information:
  DeviceGuardSmartStatus                : Off
  CsName                                : DOW-STATION-04
  CsCaption                             : Microsoft Windows 11 Enterprise
  CsVersion                             : 10.0.22631
  CsProcessors                          : {11th Gen Intel(R) Core(TM) i7-1185G7 @ 3.00GHz}
  OsName                                : Microsoft Windows 11 Enterprise|C:\Windows|\Device\Harddisk0\Partition3
  OsVersion                             : 10.0.22631
  [... Truncated for brevity ...]
------------------------------------
Domain Information:
  DOW-SECURE-NET: Private
------------------------------------
Network Connections and Status:
  Ethernet: Up
  Wi-Fi: Disconnected
  Bluetooth Network Connection: Disconnected
------------------------------------
Local Users:
  Administrator
  DefaultAccount
  Guest
  darryl.james
  WDAGUtilityAccount
------------------------------------
Local Groups:
  Administrators
  Backup Operators
  Cryptographic Operators
  Distributed COM Users
  Event Log Readers
  Guests
  Hyper-V Administrators
  IIS_IUSRS
  Network Configuration Operators
  Performance Log Users
  Performance Monitor Users
  Power Users
  Remote Desktop Users
  Remote Management Users
  Replicator
  System Managed Accounts Group
  Users
------------------------------------
Members of the 'Administrators' Group:
  DOW-DOMAIN\Domain Admins
  DOW-STATION-04\Administrator
  DOW-STATION-04\darryl.james
------------------------------------
Running Processes:
  lsass - 
  svchost - 
  powershell - 
  explorer - 
  MsMpEng - 
------------------------------------
System Services:
  Winmgmt - Running
  Spooler - Stopped
  AppIDSvc - Stopped
  Bits - Running
------------------------------------
Scheduled Tasks:
  AdobeGCInvoker-1.0 - Ready
  CreateExplorerShellUnelevatedTask - Ready
  MicrosoftEdgeUpdateTaskMachineCore - Ready
------------------------------------
Logging Status:
  Security Log - IsEnabled: True
------------------------------------

 

that output came from this script: This sc... by JAMES, DARRYL M Maj USAF ANG 159 FW/122 COS
Yesterday 3:00 PM
JAMES, DARRYL M Maj USAF ANG 159 FW/122 COS

 

that output came from this script: This script will gather the requested information and save it to a file named “initialbaseline.txt” on the current user's desktop. 

 

# Script to perform baseline host enumeration and save to a file 

 

# 

 

# Output file 

 

$outputFile = "$env:USERPROFILE\Desktop\initialbaseline.txt" 

 

 

 

# Clear the output file if it already exists 

 

if (Test-Path $outputFile) { 

 

    Clear-Content $outputFile 

 

} 

 

 

 

# Function to write to the output file 

 

function Write-Out { 

 

    param( 

 

        [string]$text 

 

    ) 

 

    Add-Content -Path $outputFile -Value $text 

 

} 

 

 

 

Write-Out "Baseline System Enumeration Report" 

 

Write-Out "Generated on: $(Get-Date)" 

 

Write-Out "------------------------------------" 

 

 

 

# IP Address 

 

Write-Out "IP Address Information:" 

 

Get-NetIPAddress | ForEach-Object { Write-Out "  $($_.IPAddress)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Username 

 

Write-Out "Current User:" 

 

Write-Out "  $(whoami)" 

 

Write-Out "------------------------------------" 

 

 

 

# Host Information 

 

Write-Out "Host Information:" 

 

Get-ComputerInfo | Format-List | Out-String | ForEach-Object { Write-Out "  $_" } 

 

Write-Out "------------------------------------" 

 

 

 

# Domain 

 

Write-Out "Domain Information:" 

 

Get-NetConnectionProfile | ForEach-Object { Write-Out "  $($_.Name): $($_.NetworkCategory)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Network Connections 

 

Write-Out "Network Connections and Status:" 

 

Get-NetAdapter | ForEach-Object { Write-Out "  $($_.Name): $($_.Status)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Users on the Domain (Local Users on this host) 

 

Write-Out "Local Users:" 

 

Get-LocalUser | ForEach-Object { Write-Out "  $($_.Name)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Groups 

 

Write-Out "Local Groups:" 

 

Get-LocalGroup | ForEach-Object { Write-Out "  $($_.Name)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Members of the "Administrators" group 

 

Write-Out "Members of the 'Administrators' Group:" 

 

Get-LocalGroupMember -Group "Administrators" | ForEach-Object { Write-Out "  $($_.Name)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Processes 

 

Write-Out "Running Processes:" 

 

Get-Process | ForEach-Object { Write-Out "  $($_.ProcessName) - $($_.Status)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Services 

 

Write-Out "System Services:" 

 

Get-Service | ForEach-Object { Write-Out "  $($_.Name) - $($_.Status)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Scheduled Tasks 

 

Write-Out "Scheduled Tasks:" 

 

Get-ScheduledTask | ForEach-Object { Write-Out "  $($_.TaskName) - $($_.State)" } 

 

Write-Out "------------------------------------" 

 

 

 

# Logging Status (Example: Security Log) 

 

Write-Out "Logging Status:" 

 

$log = Get-WinEvent -ListLog Security 

 

Write-Out "  Security Log - IsEnabled: $($log.IsEnabled)" 

 

Write-Out "------------------------------------" 

 

 

 

Write-Host "Baseline script finished. Output saved to $outputFile" 
