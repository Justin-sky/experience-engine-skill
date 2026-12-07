param(
    [switch]$All,
    [switch]$Project
)

$ErrorActionPreference = "Stop"

$SkillName = "experience-engine"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$SrcDir = Join-Path (Join-Path $RepoRoot "skills") $SkillName

if (-not (Test-Path (Join-Path $SrcDir "SKILL.md"))) {
    Write-Error "SKILL.md not found at $SrcDir"
    exit 1
}

function Install-SkillTo {
    param([string]$Label, [string]$Dest)
    $parent = Split-Path -Parent $Dest
    if (-not (Test-Path $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    if (Test-Path $Dest) {
        Remove-Item -Recurse -Force $Dest
    }
    Copy-Item -Recurse -Force $SrcDir $Dest
    Write-Host "  [OK] $Label -> $Dest" -ForegroundColor Green
}

if ($Project) {
    Write-Host "Installing $SkillName into current project..."
    $projDest = Join-Path (Join-Path (Get-Location).Path ".agents\skills") $SkillName
    Install-SkillTo -Label "Project (.agents/skills)" -Dest $projDest
    exit 0
}

$HomeDir = $env:USERPROFILE
$Targets = @(
    @{ Label = "Claude Code";                     Detect = "$HomeDir\.claude";           Dest = "$HomeDir\.claude\skills\$SkillName" },
    @{ Label = "Cursor";                          Detect = "$HomeDir\.cursor";           Dest = "$HomeDir\.cursor\skills\$SkillName" },
    @{ Label = "OpenAI Codex / Universal";        Detect = "$HomeDir\.agents";           Dest = "$HomeDir\.agents\skills\$SkillName" },
    @{ Label = "OpenAI Codex (~/.codex)";         Detect = "$HomeDir\.codex";            Dest = "$HomeDir\.codex\skills\$SkillName" },
    @{ Label = "Google Antigravity / Gemini CLI"; Detect = "$HomeDir\.gemini";           Dest = "$HomeDir\.gemini\config\skills\$SkillName" },
    @{ Label = "Windsurf";                        Detect = "$HomeDir\.codeium\windsurf"; Dest = "$HomeDir\.codeium\windsurf\skills\$SkillName" },
    @{ Label = "OpenCode";                        Detect = "$HomeDir\.config\opencode";  Dest = "$HomeDir\.config\opencode\skills\$SkillName" },
    @{ Label = "GitHub Copilot";                  Detect = "$HomeDir\.copilot";          Dest = "$HomeDir\.copilot\skills\$SkillName" }
)

Write-Host "Installing $SkillName..."
$Installed = 0
foreach ($t in $Targets) {
    if ($All -or (Test-Path $t.Detect)) {
        Install-SkillTo -Label $t.Label -Dest $t.Dest
        $Installed++
    }
}

if ($Installed -eq 0) {
    Install-SkillTo -Label "Universal (.agents)" -Dest "$HomeDir\.agents\skills\$SkillName"
    $Installed = 1
}

Write-Host "Done! Installed $SkillName to $Installed target(s)." -ForegroundColor Cyan
