[CmdletBinding()]
param([Parameter(Mandatory=$true)][ValidateScript({Test-Path -LiteralPath $_ -PathType Container})][string]$TargetFolder,
      [string]$OutputPath = ".\file-metadata.csv")
$root = (Resolve-Path -LiteralPath $TargetFolder).Path
Get-ChildItem -LiteralPath $root -File -Recurse -Force -ErrorAction SilentlyContinue |
  Select-Object FullName,Length,CreationTimeUtc,LastWriteTimeUtc,LastAccessTimeUtc,Extension |
  Export-Csv -LiteralPath $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Metadata inventory written to $OutputPath. This is a live inventory, not a forensic image."
