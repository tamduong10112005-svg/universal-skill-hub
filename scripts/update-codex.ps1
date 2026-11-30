[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$CodexHome)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
try {
    $root=Get-HubRoot
    if(Test-Path (Join-Path $root '.git')){ $dirty=git -C $root status --porcelain; if($LASTEXITCODE -ne 0){throw 'Git status failed.'}; if($dirty){Write-HubLog 'Working tree has changes; update will not pull or overwrite source files.' 'WARN';$dirty} }
    $codexHomePath=if($CodexHome){[IO.Path]::GetFullPath($CodexHome)}else{Get-CodexHome};$dest=Get-CodexSkillsPath $codexHomePath
    if(-not (Test-Path $dest)){throw "Codex skills directory missing: $dest. Run install-codex.ps1 first."}
    $sources=Get-ChildItem (Join-Path $root 'skills') -Directory
    $markerPath=Join-Path $codexHomePath 'universal-skill-hub.install.json'
    if(Test-Path $markerPath){$unchanged=Test-HubMatchesMarker -SkillsPath $dest -MarkerPath $markerPath}else{$unchanged=@($sources|Where-Object{$d=Join-Path $dest $_.Name;(Test-Path $d) -and -not(Test-HubTreeEqual $_.FullName $d)}).Count -eq 0}
    if(-not $unchanged){throw "Installed Hub skills contain local edits or do not match their recorded install. No update applied; preserve changes and resolve manually: $dest"}
    $backup=New-HubBackup -CodexHome $codexHomePath; Write-HubLog "Backup: $backup"
    foreach($src in $sources){$target=Join-Path $dest $src.Name;if($PSCmdlet.ShouldProcess($target,'Update unchanged Hub skill')){if(Test-Path $target){Remove-Item $target -Recurse -Force};Copy-Item $src.FullName $target -Recurse}}
    if(-not $WhatIfPreference){$marker=Set-HubInstallMarker -CodexHome $codexHomePath -SkillsPath $dest;Write-HubLog "Updated install marker: $marker"}
    Write-HubLog "Updated Hub skills to $(Get-HubVersion). Remote sync is separate; no pull was performed."
    exit 0
} catch {Write-HubLog $_.Exception.Message 'ERROR';exit 1}
