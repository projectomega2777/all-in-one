param(
  [ValidateSet('all', 'opencode', 'antigravity', 'codex', 'claude')]
  [string]$Agent = 'all',

  [ValidateSet('global', 'project')]
  [string]$Scope = 'global',

  [string]$TargetDir = (Get-Location).Path
)

$ErrorActionPreference = 'Stop'

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceSkills = Join-Path $scriptRoot 'skills'

if (-not (Test-Path $sourceSkills)) {
  throw "Could not find skills directory at: $sourceSkills"
}

$skillDirs = Get-ChildItem -Directory $sourceSkills | Sort-Object Name

function Copy-SkillsTo {
  param(
    [string]$Label,
    [string]$Destination
  )

  New-Item -ItemType Directory -Force -Path $Destination | Out-Null
  foreach ($dir in $skillDirs) {
    $destSkill = Join-Path $Destination $dir.Name
    if (Test-Path $destSkill) {
      Remove-Item -Path $destSkill -Recurse -Force
    }
    Copy-Item -Path $dir.FullName -Destination $destSkill -Recurse -Force
  }
  Write-Host "Installed $($skillDirs.Count) skills for $Label -> $Destination" -ForegroundColor Green
}

if ($Scope -eq 'global') {
  $homeDir = [Environment]::GetFolderPath('UserProfile')
  switch ($Agent) {
    'opencode'    { Copy-SkillsTo 'OpenCode'    (Join-Path $homeDir '.config\opencode\skills') }
    'antigravity' { Copy-SkillsTo 'Antigravity' (Join-Path $homeDir '.gemini\config\skills') }
    'codex'       { Copy-SkillsTo 'Codex'       (Join-Path $homeDir '.agents\skills') }
    'claude'      { Copy-SkillsTo 'Claude Code' (Join-Path $homeDir '.claude\skills') }
    'all' {
      Copy-SkillsTo 'OpenCode'    (Join-Path $homeDir '.config\opencode\skills')
      Copy-SkillsTo 'Antigravity' (Join-Path $homeDir '.gemini\config\skills')
      Copy-SkillsTo 'Codex'       (Join-Path $homeDir '.agents\skills')
      Copy-SkillsTo 'Claude Code' (Join-Path $homeDir '.claude\skills')
    }
  }
} else {
  switch ($Agent) {
    'opencode'    { Copy-SkillsTo 'OpenCode'                 (Join-Path $TargetDir '.opencode\skills') }
    'antigravity' { Copy-SkillsTo 'Antigravity'              (Join-Path $TargetDir '.agents\skills') }
    'codex'       { Copy-SkillsTo 'Codex'                    (Join-Path $TargetDir '.agents\skills') }
    'claude'      { Copy-SkillsTo 'Claude Code'              (Join-Path $TargetDir '.claude\skills') }
    'all' {
      # .agents/skills is discovered by Antigravity, Codex, and OpenCode without duplicate warnings.
      Copy-SkillsTo 'Antigravity / Codex / OpenCode' (Join-Path $TargetDir '.agents\skills')
      Copy-SkillsTo 'Claude Code'                    (Join-Path $TargetDir '.claude\skills')
      Write-Host "Note: OpenCode also reads .agents/skills automatically. Use -Agent opencode if you prefer .opencode/skills." -ForegroundColor Yellow
    }
  }
}
