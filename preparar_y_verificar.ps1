$ErrorActionPreference = 'Stop'

Write-Host '== Verificando Flutter ==' -ForegroundColor Cyan
flutter --version

Write-Host '== Generando plataformas Android e iOS ==' -ForegroundColor Cyan
flutter create --org edu.curso --project-name inventario_sqlite --platforms android,ios .

Write-Host '== Resolviendo dependencias y generando pubspec.lock ==' -ForegroundColor Cyan
flutter pub get

Write-Host '== Analizando el proyecto ==' -ForegroundColor Cyan
flutter analyze
if ($LASTEXITCODE -ne 0) { throw 'flutter analyze encontró problemas. Corrígelos antes de continuar.' }

Write-Host '== Ejecutando pruebas automatizadas ==' -ForegroundColor Cyan
flutter test
if ($LASTEXITCODE -ne 0) { throw 'flutter test falló. Revisa los errores antes de continuar.' }

Write-Host '== Dispositivos disponibles ==' -ForegroundColor Cyan
flutter devices

Write-Host ''
Write-Host 'Preparación completada. Selecciona un emulador Android en Android Studio y ejecuta: flutter run' -ForegroundColor Green
