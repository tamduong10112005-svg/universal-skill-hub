Set-StrictMode -Version Latest
function Get-HubRoot { (Resolve-Path (Join-Path $PSScriptRoot '..')).Path }
function Get-HubVersion { (Get-Content (Join-Path (Get-HubRoot) 'VERSION' ) -Raw).Trim() }
function Get-CodexHome {
    if ($env:CODEX_HOME) { return [IO.Path]::GetFullPath($env:CODEX_HOME) }
    if ($env:USERPROFILE) { return [IO.Path]::GetFullPath((Join-Path $env:USERPROFILE '.codex')) }
    throw 'Cannot discover CODEX_HOME or USERPROFILE.'
}
function Get-CodexSkillsPath {
    param([string]$CodexHome = (Get-CodexHome))
    $globalSkills=Join-Path (Split-Path $CodexHome -Parent) '.agents\skills'
    $legacySkills=Join-Path $CodexHome 'skills'
    # Current Codex docs use ~/.agents/skills; preserve an existing legacy CODEX_HOME/skills installation.
    if(Test-Path $globalSkills){return $globalSkills}
    if(Test-Path $legacySkills){return $legacySkills}
    return $globalSkills
}
function Write-HubLog { param([string]$Message,[string]$Level='INFO') Write-Host "[$Level] $Message" }
function Test-HubTreeEqual {
    param([string]$Left,[string]$Right)
    if(-not(Test-Path $Left) -or -not(Test-Path $Right)){return $false}
    $a=@(Get-ChildItem $Left -File -Recurse | ForEach-Object { $_.FullName.Substring($Left.TrimEnd('\').Length).TrimStart('\') })
    $b=@(Get-ChildItem $Right -File -Recurse | ForEach-Object { $_.FullName.Substring($Right.TrimEnd('\').Length).TrimStart('\') })
    if((Compare-Object ($a|Sort-Object) ($b|Sort-Object))){return $false}
    foreach($rel in $a){if((Get-FileHash (Join-Path $Left $rel)).Hash -ne (Get-FileHash (Join-Path $Right $rel)).Hash){return $false}}
    return $true
}
function Get-HubInventory {
    param([string]$SkillsPath)
    $items=@()
    $sourceRoot=Join-Path (Get-HubRoot) 'skills'
    foreach($hubFolder in Get-ChildItem $sourceRoot -Directory){
        $folder=Join-Path $SkillsPath $hubFolder.Name
        if(-not(Test-Path $folder)){continue}
        foreach($file in Get-ChildItem $folder -File -Recurse){
            $relative=$file.FullName.Substring($SkillsPath.TrimEnd('\').Length).TrimStart('\').Replace('\','/')
            $items += [pscustomobject]@{path=$relative;sha256=(Get-FileHash $file.FullName -Algorithm SHA256).Hash.ToLowerInvariant()}
        }
    }
    return ,$items
}
function Set-HubInstallMarker {
    param([string]$CodexHome,[string]$SkillsPath,[string]$Version=(Get-HubVersion))
    $marker=[ordered]@{hub_version=$Version;skills_path=$SkillsPath;files=(Get-HubInventory $SkillsPath);installed_utc=[DateTime]::UtcNow.ToString('o')}
    $markerPath=Join-Path $CodexHome 'universal-skill-hub.install.json'
    $marker | ConvertTo-Json -Depth 8 | Set-Content -LiteralPath $markerPath -Encoding utf8
    return $markerPath
}
function Test-HubMatchesMarker {
    param([string]$SkillsPath,[string]$MarkerPath)
    if(-not(Test-Path $MarkerPath)){return $false}
    $marker=Get-Content -LiteralPath $MarkerPath -Raw | ConvertFrom-Json
    if([IO.Path]::GetFullPath($marker.skills_path) -ne [IO.Path]::GetFullPath($SkillsPath)){return $false}
    $expected=@($marker.files|ForEach-Object { "$($_.path)|$($_.sha256)" }|Sort-Object)
    $actual=@((Get-HubInventory $SkillsPath)|ForEach-Object { "$($_.path)|$($_.sha256)" }|Sort-Object)
    return [bool](-not(Compare-Object $expected $actual))
}
function New-HubBackup {
    param([string]$Destination,[string]$CodexHome)
    $root=Get-HubRoot
    if (-not $Destination) { $Destination=Join-Path $root 'backups' }
    $Destination=[IO.Path]::GetFullPath($Destination)
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    $name="universal-skill-hub-$((Get-HubVersion))-$(Get-Date -Format 'yyyyMMdd-HHmmss').zip"
    $archive=Join-Path $Destination $name
    $temp=Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $temp | Out-Null
    try {
        Copy-Item (Join-Path $root 'VERSION') $temp
        Copy-Item (Join-Path $root 'manifest') (Join-Path $temp 'manifest') -Recurse
        $skills=Join-Path $temp 'skills'; New-Item -ItemType Directory -Path $skills | Out-Null
        if(-not $CodexHome){$CodexHome=Get-CodexHome}
        $installed=Get-CodexSkillsPath $CodexHome
        foreach($d in Get-ChildItem (Join-Path $root 'skills') -Directory) {
            $target=Join-Path $installed $d.Name
            if(Test-Path $target) { Copy-Item $target (Join-Path $skills $d.Name) -Recurse }
        }
        $meta=[ordered]@{hub_version=(Get-HubVersion);created_utc=[DateTime]::UtcNow.ToString('o');skills=(Get-ChildItem (Join-Path $root 'skills') -Directory | Select-Object -ExpandProperty Name);codex_skills_path=$installed}
        $meta | ConvertTo-Json -Depth 5 | Set-Content (Join-Path $temp 'backup-metadata.json') -Encoding utf8
        $installMarker=Join-Path $CodexHome 'universal-skill-hub.install.json'
        if(Test-Path $installMarker){Copy-Item $installMarker $temp}
        Compress-Archive -Path (Join-Path $temp '*') -DestinationPath $archive -CompressionLevel Optimal
        return $archive
    } finally { Remove-Item $temp -Recurse -Force -ErrorAction SilentlyContinue }
}
