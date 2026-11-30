[CmdletBinding()]
param([string]$CodexHome)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
$root=Get-HubRoot;$codexHomePath=if($CodexHome){[IO.Path]::GetFullPath($CodexHome)}else{Get-CodexHome};$dest=Get-CodexSkillsPath $codexHomePath
Write-Output "Hub version: $(Get-HubVersion)";Write-Output "Root: $root";Write-Output "Codex home: $codexHomePath";Write-Output "Skills path: $dest"
if(Test-Path $dest){foreach($s in Get-ChildItem (Join-Path $root 'skills') -Directory){$f=Join-Path (Join-Path $dest $s.Name) 'SKILL.md';$state=if(Test-Path $f){'installed'}else{'missing'};Write-Output "$($s.Name): $state"}}else{Write-Output 'Skills directory: missing'}
if(Test-Path (Join-Path $root '.git')){git -C $root status --short --branch;git -C $root remote -v}else{Write-Output 'Git: this folder is not initialized as a repository.'}
