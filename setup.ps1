# Pregateste laboratoarele PAM si (optional) le urca pe GitHub.
# Rulare, din folderul LaboratoarePAM:
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1

$root = $PSScriptRoot
$labs = @('lab1', 'lab2', 'lab3', 'lab4')
$problems = @()

function Run-Step($description, [scriptblock]$command) {
    Write-Host ""
    Write-Host "==> $description" -ForegroundColor Cyan
    & $command
    if ($LASTEXITCODE -ne 0) {
        Write-Host "    ESUAT: $description" -ForegroundColor Red
        $script:problems += $description
    }
}

foreach ($lab in $labs) {
    $path = Join-Path $root $lab
    if (-not (Test-Path $path)) { continue }
    Push-Location $path

    # Genereaza folderele android/ios/web/windows (nu suprascrie codul existent).
    Run-Step "$lab : flutter create" { flutter create --project-name $lab --platforms=android,ios,web,windows . }
    Run-Step "$lab : flutter pub get" { flutter pub get }
    Run-Step "$lab : flutter analyze" { flutter analyze --no-fatal-infos }
    Run-Step "$lab : flutter test" { flutter test }

    Pop-Location
}

Write-Host ""
if ($problems.Count -gt 0) {
    Write-Host "Au aparut probleme la:" -ForegroundColor Red
    $problems | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }
    Write-Host "Copiaza textul rosu de mai sus si trimite-l lui Claude." -ForegroundColor Yellow
    Write-Host "Git nu a fost pornit, ca sa nu urci cod care nu merge." -ForegroundColor Yellow
    exit 1
}

Write-Host "Toate laboratoarele s-au compilat si testele au trecut." -ForegroundColor Green

# ---------- Git ----------
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "Git nu este instalat. Instaleaza-l de pe https://git-scm.com si ruleaza din nou scriptul." -ForegroundColor Yellow
    exit 1
}

Set-Location $root
if (-not (Test-Path (Join-Path $root '.git'))) {
    git init
    git branch -M main
}

if (-not (git config user.name)) {
    $name = Read-Host "Numele tau pentru commit-uri (ex: Morosan Stefan)"
    git config user.name "$name"
}
if (-not (git config user.email)) {
    $email = Read-Host "Email-ul contului GitHub"
    git config user.email "$email"
}

git add .
git commit -m "Laboratoare PAM: lab1-lab4"

Write-Host ""
Write-Host "Creeaza pe github.com un repository GOL numit LaboratoarePAM (fara README)." -ForegroundColor Cyan
$user = Read-Host "Apoi scrie aici numele tau de utilizator GitHub (Enter = sari peste)"
if ($user) {
    if (git remote) { git remote remove origin }
    git remote add origin "https://github.com/$user/LaboratoarePAM.git"
    git push -u origin main
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Gata! https://github.com/$user/LaboratoarePAM" -ForegroundColor Green
    }
}
