Connect-MgGraph -Scopes `
"BitLockerKey.Read.All",
"DeviceManagementManagedDevices.Read.All",
"User.Read.All"

$ExportPath = "C:\Temp\BitLocker_RecoveryKeys_With_Device_Details.xlsx"

$AllRecoveryKeys = Get-MgInformationProtectionBitlockerRecoveryKey -All

$Results = foreach ($RecoveryKey in $AllRecoveryKeys) {

    $Meta = Get-MgInformationProtectionBitlockerRecoveryKey `
        -BitlockerRecoveryKeyId $RecoveryKey.Id `
        -Property id,deviceId,createdDateTime,volumeType

    $KeyOnly = Get-MgInformationProtectionBitlockerRecoveryKey `
        -BitlockerRecoveryKeyId $RecoveryKey.Id `
        -Property key

    $ManagedDevice = Get-MgDeviceManagementManagedDevice `
        -Filter "azureAdDeviceId eq '$($Meta.DeviceId)'" `
        -ErrorAction SilentlyContinue

    [PSCustomObject]@{
        RecoveryKeyId    = $Meta.Id
        RecoveryKey      = $KeyOnly.Key
        DeviceName       = $ManagedDevice.DeviceName
        PrimaryUserUPN   = $ManagedDevice.UserPrincipalName
        LastSyncDateTime = $ManagedDevice.LastSyncDateTime
        IsEncrypted      = $ManagedDevice.IsEncrypted
        OperatingSystem  = $ManagedDevice.OperatingSystem
        OSVersion        = $ManagedDevice.OSVersion
        ComplianceState  = $ManagedDevice.ComplianceState
        CreatedDateTime  = $Meta.CreatedDateTime
        VolumeType       = $Meta.VolumeType
    }
}

$Results | Export-Excel `
    -Path $ExportPath `
    -WorksheetName "BitLockerKeys" `
    -AutoSize `
    -BoldTopRow `
    -FreezeTopRow

Write-Host "Export completed successfully:" -ForegroundColor Green
Write-Host $ExportPath -ForegroundColor Cyan
