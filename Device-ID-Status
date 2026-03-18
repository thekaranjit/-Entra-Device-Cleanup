Refer: https://learn.microsoft.com/en-us/powershell/module/microsoft.entra.directorymanagement/get-entradevice?view=entra-powershell
# Import the CSV file
$devices = Import-Csv -Path "C:\Users\ksingh1\Downloads\Devices.csv"

# Create an empty array to store results
$results = @()

foreach ($item in $devices) {

    $device = Get-EntraDevice -Filter "DeviceId eq '$($item.DeviceId)'"

    if ($device) {
        $results += [PSCustomObject]@{
            DeviceId     = $item.DeviceId
            Status       = "Device is available"
            DisplayName  = $device.DisplayName
        }
    }
    else {
        $results += [PSCustomObject]@{
            DeviceId     = $item.DeviceId
            Status       = "Device not found"
            DisplayName  = ""
        }
    }
}

# Output results to screen
$results

# Export results to CSV
$results | Export-Csv -Path "C:\Users\ksingh1\Downloads\DeviceCheckReport.csv" -NoTypeInformation
