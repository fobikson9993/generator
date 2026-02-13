param(
    [string]$Message = "CADA: add measurement panel and annotated export (PNG/PDF), include measurements in reports"
)

# Przejdź do katalogu skryptu
if ($PSScriptRoot) { Set-Location $PSScriptRoot }

# Sprawdź czy git jest dostępny
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Error "Git nie znaleziony. Zainstaluj Git i uruchom ponownie skrypt. https://git-scm.com/download/win"
    exit 1
}

# Zainicjuj repo jeśli brak
if (-not (Test-Path .git)) {
    git init | Out-Null
    Write-Host "Repozytorium zainicjalizowane."
}

# Ustaw lokalny user.name / user.email jeśli nie ustawione (nie nadpisuje globalnych ustawień)
try {
    $name = git config user.name
} catch { $name = '' }
try {
    $email = git config user.email
} catch { $email = '' }

if ([string]::IsNullOrWhiteSpace($name)) {
    git config user.name "Tomasz Maciechowski"
    Write-Host "Ustawiono lokalny git user.name = 'Tomasz Maciechowski'"
}
if ([string]::IsNullOrWhiteSpace($email)) {
    git config user.email "tmaci@example.com"
    Write-Host "Ustawiono lokalny git user.email = 'tmaci@example.com'"
}

# Dodaj wszystkie zmiany
git add -A

# Sprawdź status
$status = git status --porcelain
if (-not $status) {
    Write-Host "Brak zmian do zatwierdzenia."
    exit 0
}

# Wykonaj commit
$commit = git commit -m "$Message" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Error "Commit nie powiódł się: `n$commit"
    exit $LASTEXITCODE
}

# Wypisz ostatni commit
$head = git rev-parse --short HEAD
$last = git --no-pager log -1 --pretty=format:"%h %s"
Write-Host "Commit wykonany: $last"
Write-Host "HEAD: $head"

exit 0
