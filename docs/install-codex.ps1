$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$repository = 'https://github.com/tamduong10112005-svg/universal-skill-hub/archive/refs/heads/main.zip'
$work = Join-Path ([IO.Path]::GetTempPath()) ('universal-skill-hub-' + [guid]::NewGuid().ToString('N'))
$archive = Join-Path $work 'hub.zip'
New-Item -ItemType Directory -Path $work | Out-Null
try {
    Write-Host 'Downloading Universal Skill Hub from GitHub...'
    Invoke-WebRequest -Uri $repository -OutFile $archive
    Expand-Archive -LiteralPath $archive -DestinationPath $work
    $hubRoot = Get-ChildItem -LiteralPath $work -Directory | Select-Object -First 1
    if (-not $hubRoot -or -not (Test-Path (Join-Path $hubRoot.FullName 'scripts/install-codex.ps1'))) {
        throw 'The downloaded archive does not contain the Codex installer.'
    }
    $engine = (Get-Process -Id $PID).Path
    $codexHome = if ($env:CODEX_HOME) { [IO.Path]::GetFullPath($env:CODEX_HOME) } else { Join-Path $env:USERPROFILE '.codex' }
    $backupDirectory = Join-Path $codexHome 'backups'
    & $engine -NoProfile -ExecutionPolicy Bypass -File (Join-Path $hubRoot.FullName 'scripts/install-codex.ps1') -CodexHome $codexHome -BackupDirectory $backupDirectory -ReplaceConflicts 'true'
    if ($LASTEXITCODE -ne 0) { throw 'The Codex installation returned an error.' }
    Write-Host ''
    Write-Host 'Installation finished. Restart Codex to reload the skills.' -ForegroundColor Green
} finally {
    Remove-Item -LiteralPath $work -Recurse -Force -ErrorAction SilentlyContinue
}
