[CmdletBinding()]
param([Parameter(Mandatory=$true)][ValidateScript({Test-Path -LiteralPath $_ -PathType Container})][string]$TargetFolder,
      [string]$OutputPath = ".\sha256-manifest.csv")
$root = (Resolve-Path -LiteralPath $TargetFolder).Path
$items = Get-ChildItem -LiteralPath $root -File -Recurse -Force -ErrorAction SilentlyContinue | ForEach-Object {
  try {
    $h = Get-FileHash -LiteralPath $_.FullName -Algorithm SHA256
    [PSCustomObject]@{FullName=$_.FullName;Length=$_.Length;Algorithm="SHA256";Hash=$h.Hash}
  } catch { Write-Warning "Hash failed for $($_.FullName): $($_.Exception.Message)" }
}
$items | Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "SHA-256 manifest written to $OutputPath"
