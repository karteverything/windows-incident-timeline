[CmdletBinding()]
param([string]$OutputPath = ".\event-log-export.csv", [int]$MaxEventsPerId = 200)
$ErrorActionPreference = "Stop"
$ids = @{ Security = @(4624,4625,4634,4648,4672,1102); System = @(6005,6006,6008,1074) }
$rows = foreach ($log in $ids.Keys) {
  foreach ($id in $ids[$log]) {
    try {
      Get-WinEvent -FilterHashtable @{LogName=$log; Id=$id} -MaxEvents $MaxEventsPerId |
        Select-Object @{n="LogName";e={$log}},TimeCreated,Id,ProviderName,LevelDisplayName,MachineName,Message
    } catch { Write-Warning "Could not read $log event ID $id : $($_.Exception.Message)" }
  }
}
$rows | Sort-Object TimeCreated | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Exported to $OutputPath. Sanitise usernames, hostnames, addresses and messages before sharing."
