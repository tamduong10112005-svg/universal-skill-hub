[CmdletBinding()]
param()
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
$root=Get-HubRoot
try {
    $r=python (Join-Path $root 'tests/validate_hub.py') 2>&1
    $r | ForEach-Object { Write-Output $_ }
    if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
    $r=python (Join-Path $root 'tests/context_loading.py') 2>&1
    $r | ForEach-Object { Write-Output $_ }
    if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
    $r=python (Join-Path $root 'tests/security_scan.py') 2>&1
    $r | ForEach-Object { Write-Output $_ }
    if($LASTEXITCODE -ne 0){exit $LASTEXITCODE}
    Write-HubLog 'Hub structural validation passed.'
    exit 0
} catch { Write-HubLog $_.Exception.Message 'ERROR'; exit 1 }
