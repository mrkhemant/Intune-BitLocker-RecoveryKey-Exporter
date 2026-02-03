Intune-BitLocker-RecoveryKey-Exporter

Export BitLocker recovery keys from Microsoft Intune using Microsoft Graph PowerShell, enriched with device and user details, and save the results to Excel.

This script is designed for Intune administrators, security teams, and incident response scenarios where BitLocker recovery is required.

✨ Features

Export BitLocker Recovery Keys securely

Retrieve Device Name

Retrieve Primary User (UPN)

Retrieve Last Sync Time

Retrieve Encryption Status

Export results to Excel (.xlsx)

Uses Microsoft Graph PowerShell (supported & audited)

🔐 Security Design (Important)

Microsoft Graph enforces strict security controls on BitLocker recovery keys:

Recovery keys cannot be fetched with other properties

Keys must be retrieved explicitly and individually

All access is audited in Entra ID

This script follows the official and supported two-step method:

Fetch BitLocker metadata

Fetch recovery key separately

Merge results securely

📋 Prerequisites
PowerShell Modules
Install-Module Microsoft.Graph -Scope CurrentUser
Install-Module ImportExcel -Scope CurrentUser

Required Microsoft Graph Permissions
Permission	Purpose
BitLockerKey.Read.All	Read BitLocker recovery keys
DeviceManagementManagedDevices.Read.All	Read Intune device details
User.Read.All	Resolve primary user UPN
🔑 Authentication
Connect-MgGraph -Scopes `
"BitLockerKey.Read.All",
"DeviceManagementManagedDevices.Read.All",
"User.Read.All"

▶️ Usage

Clone the repository

Open PowerShell as Administrator

Connect to Microsoft Graph

Run the script

Excel file will be generated at:

C:\Temp\BitLocker_RecoveryKeys_With_Device_Details.xlsx

📊 Output Columns
Column	Description
RecoveryKeyId	BitLocker recovery key ID
RecoveryKey	48-digit BitLocker recovery key
DeviceName	Intune device name
PrimaryUserUPN	Primary user assigned in Intune
LastSyncDateTime	Last Intune device check-in
IsEncrypted	Device encryption status
OperatingSystem	OS name
OSVersion	OS version
ComplianceState	Intune compliance state
CreatedDateTime	Recovery key creation time
VolumeType	OS/Data volume
🚨 Security Warning

⚠️ This script exports highly sensitive information

Best practices:

Use PIM-activated admin roles

Run only when required

Store the Excel file securely

Delete the file immediately after use

Rotate BitLocker keys after recovery

❌ Do NOT automate or schedule this script
❌ Do NOT email or upload the exported file

🧠 Use Cases

BitLocker recovery during device lockout

Incident response & investigations

Compliance audits

Device replacement / hardware changes

Helpdesk recovery scenarios
