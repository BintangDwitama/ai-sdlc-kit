# ai-sdlc kit installer for Windows PowerShell.
# Adds the ai-sdlc marketplace and installs the loop plus its dependencies
# (superpowers, Karpathy guidelines, diagram-design). Optionally installs the
# OpenSpec CLI. Run it once per machine; then run /ai-sdlc:sdlc-setup per project.
param(
  [string]$Repo = "BintangDwitama/ai-sdlc-kit",
  [switch]$WithUI,        # also install the UI plugins: impeccable and frontend-design
  [switch]$SkipOpenSpec   # don't install the OpenSpec CLI
)
$ErrorActionPreference = "Stop"
function Test-Cmd($n) { [bool](Get-Command $n -ErrorAction SilentlyContinue) }

if (-not (Test-Cmd claude)) { throw "Claude Code CLI not found. Install it first: https://claude.com/claude-code" }
if (-not (Test-Cmd node))   { throw "Node.js not found. Install Node.js 22.20 or newer from https://nodejs.org" }

Write-Host "Adding the ai-sdlc marketplace from $Repo ..."
claude plugin marketplace add $Repo
Write-Host "Installing ai-sdlc (also installs superpowers, Karpathy guidelines, diagram-design) ..."
claude plugin install ai-sdlc@ai-sdlc
if ($WithUI) {
  claude plugin install impeccable@ai-sdlc
  claude plugin install frontend-design@claude-plugins-official
}

$needOpenSpec = -not (Test-Cmd openspec)
if (-not $needOpenSpec) {
  $v = (openspec --version) -replace '[^0-9.].*',''
  if ([int]($v.Split('.')[0]) -lt 2) { $needOpenSpec = $true; Write-Host "OpenSpec $v found; the kit needs 2.x." }
}
if (-not $SkipOpenSpec -and $needOpenSpec) {
  Write-Host "Installing the OpenSpec CLI (latest) ..."
  npm install -g @fission-ai/openspec@latest
  openspec config set telemetry.enabled false
  Write-Host "OpenSpec usage stats turned off (openspec config set telemetry.enabled true to turn back on)."
}

Write-Host ""
Write-Host "Done. Restart Claude Code, open your project and run:  /ai-sdlc:sdlc-setup"
