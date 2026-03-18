Refer: 
https://learn.microsoft.com/en-us/powershell/module/microsoft.entra.directorymanagement/remove-entradevice?view=entra-powershell
https://learn.microsoft.com/en-us/powershell/entra-powershell/troubleshooting?view=entra-powershell&tabs=v1

#Install Entra Module:
Install-Module -Name Microsoft.Entra -Repository PSGallery -Force

#Connect using Entra Module:
Connect-Entra -Scopes 'Directory.AccessAsUser.All', 'Device.ReadWrite.All'

For Single device using Deisplay Name:
$device = Get-EntraDevice -Filter "DisplayName eq 'Woodgrove Desktop'"
Remove-EntraDevice -DeviceId $device.Id

For Single device using Device ID:
$device = Get-EntraDevice -Filter "DeviceId eq '705b0554-c53b-4b5f-bb74-e09bb9ba1740'
Remove-EntraDevice -DeviceId $device.Id



# Import CSV
$devices = Import-Csv "C:\Users\ksingh1\Downloads\Devices.csv"

# Array to store results
$results = @()

foreach ($d in $devices) {

    $deviceId = $d.DeviceId
    $status = ""
    $errorMessage = ""

    try {
        # Try to find the device in Entra
        $device = Get-EntraDevice -Filter "DeviceId eq '$deviceId'" -ErrorAction Stop

        if ($device) {
            # Remove the device
            Remove-EntraDevice -DeviceId $device.Id -ErrorAction Stop
            $status = "Removed from Entra"
        }
        else {
            $status = "Device not found"
        }
    }
    catch {
        $status = "Device not found"
        $errorMessage = $_.Exception.Message
    }

    # Add result to report
    $results += [PSCustomObject]@{
        DeviceId     = $deviceId
        Status       = $status
        ErrorMessage = $errorMessage
    }
}

# Export final report
$results | Export-Csv "C:\Users\ksingh1\Downloads\EntraRemovalReport.csv" -NoTypeInformation
