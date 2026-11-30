[CmdletBinding()]
param([string]$Destination,[string]$CodexHome)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
try{$file=New-HubBackup -Destination $Destination -CodexHome $CodexHome;Write-Output "Backup created: $file";exit 0}catch{Write-Error $_;exit 1}
