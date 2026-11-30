[CmdletBinding(SupportsShouldProcess=$true)]
param([string]$Owner,[string]$Repository='universal-skill-hub',[switch]$CreatePrivate,[switch]$ConfigureRemote)
$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Common.ps1')
try{
    if(-not(Get-Command git -ErrorAction SilentlyContinue)){throw 'Git is required.'};$gh=Get-Command gh -ErrorAction SilentlyContinue;if(-not $gh){Write-HubLog 'GitHub CLI not installed. GitHub connector or later CLI install is needed for account/repository checks.' 'WARN';exit 2};gh auth status;if($LASTEXITCODE -ne 0){throw 'GitHub CLI is not authenticated.'};if(-not $Owner){$Owner=(gh api user --jq .login);if($LASTEXITCODE -ne 0 -or -not $Owner){throw 'Unable to resolve authenticated GitHub owner.'}};$full="$Owner/$Repository";$existing=gh repo view $full --json nameWithOwner,visibility,url --jq '[.nameWithOwner,.visibility,.url]|@tsv' 2>$null
    if($LASTEXITCODE -eq 0){Write-Output "Existing repository: $existing";throw 'Repository exists; inspect it manually. Script will not overwrite it.'}
    if($CreatePrivate){$repo=gh repo create $full --private;if($LASTEXITCODE -ne 0){throw 'Private repository creation failed.'};Write-Output $repo}else{Write-Output "No repository verified at $full. Use -CreatePrivate only after reviewing the local diff and confirming first publication."}
    if($ConfigureRemote){$url="https://github.com/$full.git";if($PSCmdlet.ShouldProcess($url,'Set origin remote')){git -C (Get-HubRoot) remote add origin $url;if($LASTEXITCODE -ne 0){throw 'Unable to add origin.'}}}
    exit 0
}catch{Write-Error $_;exit 1}
