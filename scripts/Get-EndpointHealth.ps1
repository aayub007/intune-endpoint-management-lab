# Read-only health summary for a Windows test endpoint.
# Does not collect names, IP addresses, serial numbers, recovery keys or tenant identifiers.
# Starter script: not yet executed in the lab. Review results before publishing.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
function Get-HealthValue {
    param([scriptblock]$Query)
    try { & $Query }
    catch { 'Unavailable (query failed or insufficient privilege)' }
}
$report = [ordered]@{
    CollectedUtc = (Get-Date).ToUniversalTime().ToString('o')
    Windows = Get-HealthValue {
        $os = Get-CimInstance -ClassName Win32_OperatingSystem
        [ordered]@{ Edition = $os.Caption; Version = $os.Version; Build = $os.BuildNumber }
    }
    SecureBoot = Get-HealthValue { Confirm-SecureBootUEFI }
    FirewallProfiles = Get-HealthValue {
        @(Get-NetFirewallProfile | Select-Object Name, Enabled)
    }
    Defender = Get-HealthValue {
        Get-MpComputerStatus | Select-Object AntivirusEnabled, RealTimeProtectionEnabled, AntivirusSignatureLastUpdated
    }
    SystemDrive = Get-HealthValue {
        $disk = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DeviceID='$($env:SystemDrive)'"
        [ordered]@{ FreeGB = [math]::Round($disk.FreeSpace / 1GB, 2); TotalGB = [math]::Round($disk.Size / 1GB, 2) }
    }
}
[pscustomobject]$report | ConvertTo-Json -Depth 5
