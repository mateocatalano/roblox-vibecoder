# Valida el paquete: cada subskill tiene SKILL.md, el manifest coincide y el router
# menciona todas. Uso:  powershell -File skills\roblox-vibecoder\tools\verify.ps1
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$skillsDir = Join-Path $root 'skills'
$manifestPath = Join-Path $root 'manifest.json'
$routerPath = Join-Path $root 'SKILL.md'
$ok = $true

$dirs = Get-ChildItem $skillsDir -Directory
Write-Host "subskills: $($dirs.Count)"
if ($dirs.Count -ne 66) { Write-Host "ERROR: se esperaban 66 subskills" -ForegroundColor Red; $ok = $false }

foreach ($d in $dirs) {
    $md = Join-Path $d.FullName 'SKILL.md'
    if (-not (Test-Path -LiteralPath $md)) {
        Write-Host "ERROR: falta $($d.Name)\SKILL.md" -ForegroundColor Red; $ok = $false
    }
}

$man = Get-Content $manifestPath -Raw | ConvertFrom-Json
Write-Host "manifest: $($man.skill_count) skills, $($man.ui_packs.assets.Count) packs"
if ($man.skill_count -ne $dirs.Count) { Write-Host "ERROR: skill_count no coincide" -ForegroundColor Red; $ok = $false }

foreach ($s in $man.skills) {
    $p = Join-Path $root $s.path
    if (-not (Test-Path -LiteralPath $p)) { Write-Host "ERROR: manifest apunta a $($s.path)" -ForegroundColor Red; $ok = $false }
}
foreach ($a in $man.ui_packs.assets) {
    $p = Join-Path $root $a.path
    if (-not (Test-Path -LiteralPath $p)) { Write-Host "ERROR: falta pack $($a.path)" -ForegroundColor Red; $ok = $false }
}

$router = Get-Content $routerPath -Raw
$mentioned = [regex]::Matches($router, '`((?:roblox|setup)-[a-z0-9-]+)`') |
    ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
$names = $man.skills | ForEach-Object { $_.name } | Sort-Object -Unique
$missing = Compare-Object $names $mentioned | Where-Object SideIndicator -eq '<='
if ($missing) {
    Write-Host "ERROR: el router no menciona: $($missing.InputObject -join ', ')" -ForegroundColor Red; $ok = $false
}

if ($ok) { Write-Host 'OK: paquete consistente' -ForegroundColor Green; exit 0 }
exit 1
