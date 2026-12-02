# Install the shared skills and plugins into Claude Code (Windows PowerShell).
# Safe to re-run: anything you already have is left alone.
#
#   powershell -ExecutionPolicy Bypass -File install.ps1                        everything that needs no account
#   powershell -ExecutionPolicy Bypass -File install.ps1 -List                  show the skill packs
#   powershell -ExecutionPolicy Bypass -File install.ps1 -Packs languages,testing  only these skill packs
#   powershell -ExecutionPolicy Bypass -File install.ps1 -Integrations          also GitHub, GitLab, Linear, Firebase, Terraform, Laravel
#   add -SkillsOnly or -PluginsOnly to do half
param([string]$Packs = "", [switch]$List, [switch]$Integrations, [switch]$SkillsOnly, [switch]$PluginsOnly)

$Here = Split-Path -Parent $MyInvocation.MyCommand.Path
$Dest = Join-Path $HOME ".claude\skills"
$Wanted = @($Packs -split "," | Where-Object { $_ })

if ($List) {
    Get-ChildItem "$Here\skills" -Directory | ForEach-Object {
        "{0,-14} {1,3} skills" -f $_.Name, (Get-ChildItem $_.FullName -Directory).Count
    }
    exit 0
}

function Test-Synced($name) {
    $root = Join-Path $Dest "synced"
    if (-not (Test-Path $root)) { return $false }
    return [bool](Get-ChildItem $root -Directory | Where-Object { Test-Path (Join-Path $_.FullName $name) })
}

if (-not $PluginsOnly) {
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    $added = 0; $skipped = 0
    foreach ($pack in Get-ChildItem "$Here\skills" -Directory) {
        if ($Wanted.Count -gt 0 -and $Wanted -notcontains $pack.Name) { continue }
        Write-Host "== $($pack.Name) =="
        foreach ($d in Get-ChildItem $pack.FullName -Directory) {
            $target = Join-Path $Dest $d.Name
            if (Test-Path $target)        { Write-Host "  skip   $($d.Name) (already installed)"; $skipped++ }
            elseif (Test-Synced $d.Name)  { Write-Host "  skip   $($d.Name) (already provided by your Claude organisation)"; $skipped++ }
            else { Copy-Item $d.FullName $target -Recurse; Write-Host "  added  $($d.Name)"; $added++ }
        }
    }
    Write-Host "Skills: $added added, $skipped already there."

    Write-Host "`n== Hookify rules -> $HOME\.claude =="
    foreach ($r in Get-ChildItem "$Here\hookify-rules" -Filter *.local.md) {
        $t = Join-Path $HOME ".claude\$($r.Name)"
        if (Test-Path $t) { Write-Host "  skip   $($r.Name)" } else { Copy-Item $r.FullName $t; Write-Host "  added  $($r.Name)" }
    }
}

if ($SkillsOnly) { Install-Plugin "vercel@claude-plugins-official"
claude plugin marketplace add cloudflare/skills *> $null
Install-Plugin "cloudflare@cloudflare"

Write-Host "`n== MCP servers =="
foreach ($m in @(@("crosswalk","https://mcp.crosswalk.to"), @("perplexity","https://www.perplexity.ai/rest/computer/mcp"))) {
    claude mcp add --scope user --transport http $m[0] $m[1] *> $null
    if ($LASTEXITCODE -eq 0) { Write-Host "  ok     $($m[0])" } else { Write-Host "  skip   $($m[0]) (already there?)" }
}

Write-Host "`nDone. Restart Claude Code."; exit 0 }

if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
    Write-Host "`nClaude Code isn't on PATH, so plugins were skipped. Install it, then re-run with -PluginsOnly."
    exit 0
}

$Workflow = @("superpowers","feature-dev","code-review","pr-review-toolkit","code-simplifier","commit-commands","hookify",
              "ralph-loop","claude-md-management","claude-code-setup","session-report","project-artifact","receipts")
$Build    = @("frontend-design","playground","plugin-dev","mcp-server-dev","agent-sdk-dev","code-modernization","mcp-tunnels")
$Security = @("security-guidance","claude-security")
$Tools    = @("playwright","serena","context7")
$Lsp      = @("pyright-lsp","typescript-lsp","gopls-lsp","rust-analyzer-lsp","clangd-lsp","csharp-lsp","jdtls-lsp",
              "kotlin-lsp","php-lsp","ruby-lsp","lua-lsp","swift-lsp")
$Integ    = @("github","gitlab","linear","firebase","terraform","laravel-boost")

$Plugins = $Workflow + $Build + $Security + $Tools + $Lsp
if (-not (Test-Synced "skill-creator")) { $Plugins += "skill-creator" }
if ($Integrations) { $Plugins += $Integ }

function Install-Plugin($id) {
    claude plugin install $id *> $null
    if ($LASTEXITCODE -eq 0) { Write-Host "  ok     $id" } else { Write-Host "  FAILED $id  (try: claude plugin install $id)" }
}

Write-Host "`n== Plugins =="
claude plugin marketplace add anthropics/claude-plugins-official *> $null
foreach ($p in $Plugins) { Install-Plugin "$p@claude-plugins-official" }

if (-not (Test-Synced "docx")) {
    claude plugin marketplace add anthropics/skills *> $null
    Install-Plugin "document-skills@anthropic-agent-skills"
}

Write-Host "`nDone. Restart Claude Code, then type / to see everything."
Write-Host "Language servers only work once that language's server is installed. scan-document is macOS-only."
Write-Host "More plugins that need a vendor account: see VENDOR-PLUGINS.md."
