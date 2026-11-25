#Requires -Version 7.2
[CmdletBinding()]
param(
    [Parameter(Mandatory)][ValidateSet('DEV','PROD')][string]$Stage,
    [Parameter(Mandatory)][string]$Targets,
    [Parameter(Mandatory)][string]$Artifact,
    [Parameter(Mandatory)][ValidatePattern('^[a-fA-F0-9]{64}$')][string]$Sha256,
    [switch]$Execute,
    [string]$ChangeId
)
$ErrorActionPreference = 'Stop'
$targetsConfig = Get-Content -LiteralPath $Targets -Raw | ConvertFrom-Json
$stageTarget = $targetsConfig.$Stage
foreach ($entry in @($targetsConfig.DEV, $targetsConfig.PROD)) {
    if (!$entry -or $entry.Api -notmatch '^https://[a-zA-Z0-9.-]+(?::[0-9]+)?/?$' -or
        $entry.Api -match '\.invalid/?$' -or !$entry.Org -or !$entry.Space -or
        !( [guid]::TryParse($entry.SpaceGuid, [ref]([guid]::Empty)) )) {
        throw 'Both environments require a real HTTPS API, org, space and space GUID.'
    }
}
if ([guid]$targetsConfig.DEV.SpaceGuid -eq [guid]$targetsConfig.PROD.SpaceGuid -or
    ($targetsConfig.DEV.Api.TrimEnd('/') -eq $targetsConfig.PROD.Api.TrimEnd('/') -and
     $targetsConfig.DEV.Org -eq $targetsConfig.PROD.Org -and $targetsConfig.DEV.Space -eq $targetsConfig.PROD.Space)) {
    throw 'DEV and PROD must target distinct spaces.'
}
$file = Get-Item -LiteralPath $Artifact
if ($file.PSIsContainer -or $file.Extension -ne '.mtar') { throw 'An MTAR file is required.' }
if ((Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -ne $Sha256) { throw 'Artifact hash mismatch.' }
if (!$Execute) {
    Write-Output "Plan $Stage $($stageTarget.Api) $($stageTarget.Org)/$($stageTarget.Space) SHA256 $Sha256"
    return
}
if (!$env:CF_HOME -or !(Test-Path -LiteralPath $env:CF_HOME -PathType Container)) { throw 'Set CF_HOME to the dedicated, already authenticated release session.' }
if ($Stage -eq 'PROD') {
    if ($ChangeId -notmatch '^[A-Za-z0-9][A-Za-z0-9_-]{2,63}$') { throw 'Supply an approved change ID.' }
    if ((Read-Host "Confirm approved release by entering PROD $ChangeId $Sha256") -cne "PROD $ChangeId $Sha256") { throw 'Release confirmation mismatch.' }
}
$env:CF_COLOR = 'false'
$cf = (Get-Command cf -CommandType Application).Source
function Read-CfValue([string[]]$CfArguments) {
    $result = & $cf @CfArguments 2>$null
    if ($LASTEXITCODE) { throw 'CF target check failed.' }
    return ($result -join "`n").Trim()
}
$targetText = Read-CfValue @('target')
$apiEndpoint = [regex]::Match($targetText, '(?m)^API endpoint:\s*(https://\S+)').Groups[1].Value
$orgName = [regex]::Match($targetText, '(?m)^org:\s*([^\r\n]+)').Groups[1].Value.Trim()
$spaceName = [regex]::Match($targetText, '(?m)^space:\s*([^\r\n]+)').Groups[1].Value.Trim()
if ($apiEndpoint.TrimEnd('/') -ne $stageTarget.Api.TrimEnd('/') -or
    $orgName -cne $stageTarget.Org -or $spaceName -cne $stageTarget.Space) {
    throw 'CF target does not match the selected stage.'
}
if ((Read-CfValue @('space', $stageTarget.Space, '--guid')) -ne $stageTarget.SpaceGuid) {
    throw 'CF space GUID mismatch.'
}
if ((Get-FileHash -LiteralPath $file.FullName -Algorithm SHA256).Hash -ne $Sha256) { throw 'Artifact changed before deployment.' }
& $cf deploy $file.FullName
if ($LASTEXITCODE) { throw "CF deployment failed with exit code $LASTEXITCODE." }
