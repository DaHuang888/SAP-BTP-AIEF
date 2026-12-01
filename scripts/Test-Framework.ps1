#Requires -Version 7.2
[CmdletBinding()]
param([switch]$CheckOpenCode)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
    $config = Get-Content -LiteralPath opencode.json -Raw | ConvertFrom-Json
    $agents = @(Get-ChildItem -LiteralPath .opencode/agents -Filter *.md)
    if ($agents.Count -ne 7 -or $config.default_agent -notin $agents.BaseName) { throw 'Agent layout mismatch.' }
    foreach ($agent in $agents) {
        $body = Get-Content -LiteralPath $agent.FullName -Raw
        if ($body -notmatch '(?m)^mode: (primary|subagent)\r?$' -or $body -notmatch '加载 `([a-z0-9-]+)`') { throw "Invalid agent $($agent.Name)" }
        $skill = $Matches[1]
        if ((Get-Content -LiteralPath ".opencode/skills/$skill/SKILL.md" -Raw) -notmatch "(?m)^name: $skill\r?$") { throw "Invalid skill $skill" }
    }
    foreach ($server in $config.mcp.PSObject.Properties.Value) {
        if ($server.type -ne 'local' -or $server.enabled -ne $false -or $server.command.Count -lt 2) { throw 'Invalid default MCP settings.' }
    }
    foreach ($scriptFile in Get-ChildItem -LiteralPath scripts -Filter *.ps1) {
        $parseErrors = $null
        [void][System.Management.Automation.Language.Parser]::ParseFile($scriptFile.FullName, [ref]$null, [ref]$parseErrors)
        if ($parseErrors) { throw ($parseErrors -join "`n") }
    }
    if ($CheckOpenCode) {
        & opencode debug config
        if ($LASTEXITCODE) { throw 'OpenCode rejected the configuration.' }
    }
    Write-Output 'Framework checks passed.'
} finally {
    Pop-Location
}
