[CmdletBinding(SupportsShouldProcess=$true)]
param([Parameter(Mandatory=$true)][string]$Archive,[string]$CodexHome)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
try {
    $Archive=(Resolve-Path -LiteralPath $Archive).Path
    $zip=[IO.Compression.ZipFile]::OpenRead($Archive)
    try{$metaEntry=$zip.GetEntry('backup-metadata.json');if(-not $metaEntry){throw 'Backup metadata is missing.'};$reader=[IO.StreamReader]::new($metaEntry.Open());try{$meta=$reader.ReadToEnd()|ConvertFrom-Json}finally{$reader.Dispose()};$archiveVersion=[version]$meta.hub_version;$current=[version](Get-HubVersion);if($archiveVersion.Major -ne $current.Major){throw "Incompatible major version: backup $archiveVersion, current $current."};$skillEntries=@($zip.Entries|Where-Object FullName -Match '^skills/[^/]+/SKILL\.md$');if($skillEntries.Count -eq 0){throw 'No skill entries found.'}}finally{$zip.Dispose()}
    $codexHomePath=if($CodexHome){[IO.Path]::GetFullPath($CodexHome)}else{Get-CodexHome};$dest=Get-CodexSkillsPath $codexHomePath;if(-not(Test-Path $dest)){New-Item -ItemType Directory -Path $dest|Out-Null};$pre=New-HubBackup -CodexHome $codexHomePath
    $temp=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'));New-Item -ItemType Directory $temp|Out-Null
    try{Expand-Archive -LiteralPath $Archive -DestinationPath $temp;foreach($item in Get-ChildItem (Join-Path $temp 'skills') -Directory){$to=Join-Path $dest $item.Name;if($PSCmdlet.ShouldProcess($to,'Restore Hub skill from verified backup')){if(Test-Path $to){Remove-Item $to -Recurse -Force};Copy-Item $item.FullName $to -Recurse}};if(-not $WhatIfPreference){Set-HubInstallMarker -CodexHome $codexHomePath -SkillsPath $dest -Version $archiveVersion.ToString()|Out-Null}}finally{Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue}
    Write-Output "Restored backup version $archiveVersion; pre-restore backup: $pre";exit 0
}catch{Write-Error $_;exit 1}
