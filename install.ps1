# Copies skills\ into ~\.claude\skills and installs the plugins in plugins.txt.
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
$root = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME ".claude" }
$dest = Join-Path $root "skills"
New-Item -ItemType Directory -Force $dest | Out-Null
Copy-Item -Recurse -Force "skills\*" $dest
Write-Host "Skills copied to $dest: $((Get-ChildItem skills -Directory).Count)"
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) { Write-Host "claude not on PATH; skipped plugins"; exit 0 }
$ErrorActionPreference = "Continue"
Get-Content plugins.txt | Where-Object { $_ -and -not $_.StartsWith("#") } | ForEach-Object {
  $kind, $name = $_ -split '\s+', 2
  if ($kind -eq "marketplace") { claude plugin marketplace add $name } else { claude plugin install $name }
}
