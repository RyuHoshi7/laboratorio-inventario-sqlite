$ErrorActionPreference = 'Stop'

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  throw 'Git no está instalado o no está agregado al PATH.'
}
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
  throw 'Instala GitHub CLI desde https://cli.github.com/ y vuelve a ejecutar este script.'
}

gh auth status
if ($LASTEXITCODE -ne 0) {
  throw 'Primero inicia sesión con: gh auth login'
}

if (-not (Test-Path 'pubspec.lock')) {
  throw 'Falta pubspec.lock. Ejecuta primero scripts/preparar_y_verificar.ps1.'
}

$remote = git remote get-url origin 2>$null
if ($LASTEXITCODE -eq 0 -and $remote) {
  Write-Host "Ya existe un remoto origin: $remote" -ForegroundColor Yellow
  git add .
  git commit -m 'Completar laboratorio Inventario con SQLite'
  if ($LASTEXITCODE -ne 0) { Write-Host 'No hay cambios nuevos para confirmar.' }
  git push -u origin main
} else {
  git init -b main
  git add .
  git commit -m 'Publicar laboratorio Inventario con SQLite'
  gh repo create laboratorio-inventario-sqlite --public --source . --remote origin --push
}

Write-Host 'Publicación finalizada. Copia el enlace del repositorio que aparece arriba.' -ForegroundColor Green
