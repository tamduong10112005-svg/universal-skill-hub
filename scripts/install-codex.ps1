[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$CodexHome)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
try {
    if($PSVersionTable.PSVersion.Major -lt 5){throw 'PowerShell 5 or later is required.'}
    $git=Get-Command git -ErrorAction SilentlyContinue
    if(-not $git){Write-HubLog 'Git is not installed; local installation can continue, sync will not be available.' 'WARN'}
    $codex=Get-Command codex -ErrorAction SilentlyContinue
    if(-not $codex){Write-HubLog 'Codex command is not on PATH; skills will be copied to the discovered user folder, but host discovery cannot be verified.' 'WARN'}
    if(-not $CodexHome){$CodexHome=Get-CodexHome}else{$CodexHome=[IO.Path]::GetFullPath($CodexHome)}
    $target=Get-CodexSkillsPath $CodexHome
    if(-not (Test-Path $CodexHome)){throw "Codex home does not exist: $CodexHome"}
    if(-not (Test-Path $target)){New-Item -ItemType Directory -Path $target | Out-Null}
    $probe=Join-Path $target ".hub-write-test-$PID"; [IO.File]::WriteAllText($probe,'ok'); Remove-Item $probe
    $root=Get-HubRoot
    $backup=New-HubBackup -CodexHome $CodexHome
    Write-HubLog "Codex home: $CodexHome"
    Write-HubLog "Skills destination: $target"
    Write-HubLog "Backup: $backup"
    $sources=Get-ChildItem (Join-Path $root 'skills') -Directory
    $conflicts=@($sources|Where-Object {$d=Join-Path $target $_.Name;(Test-Path $d) -and -not(Test-HubTreeEqual $_.FullName $d)})
    if($conflicts){throw "Existing Hub-named skills differ and were preserved. Resolve or back up these conflicts before install: $($conflicts.Name -join ', ')"}
    $count=0
    foreach($source in $sources){$dest=Join-Path $target $source.Name;if(Test-Path $dest){Write-HubLog "Already installed unchanged: $($source.Name)"}elseif($PSCmdlet.ShouldProcess($dest,'Install Hub skill without touching other folders')){Copy-Item $source.FullName $dest -Recurse};$count++}
    if(-not $WhatIfPreference){$bad=Get-ChildItem (Join-Path $root 'skills') -Directory | Where-Object { -not (Test-Path (Join-Path (Join-Path $target $_.Name) 'SKILL.md')) };if($bad){throw "Installed skill verification failed: $($bad.Name -join ', ')"}}
    if(-not $WhatIfPreference){$marker=Set-HubInstallMarker -CodexHome $CodexHome -SkillsPath $target;Write-HubLog "Install marker: $marker"}
    Write-HubLog "Processed $count Hub skills. Host discovery requires reloading Codex and verifying in the UI."
    exit 0
} catch {Write-HubLog $_.Exception.Message 'ERROR';exit 1}
