# Script pour lancer l'application TMS Mobile sur Android
Write-Host "🚀 Lancement de l'application TMS Mobile SOREPCO..." -ForegroundColor Green

# Vérifier les appareils connectés
Write-Host "📱 Vérification des appareils connectés..." -ForegroundColor Yellow
flutter devices

# Lancer l'émulateur si nécessaire
$devices = flutter devices
if ($devices -notmatch "emulator-5554") {
    Write-Host "🔄 Lancement de l'émulateur Android..." -ForegroundColor Yellow
    flutter emulators --launch Medium_Phone_API_36.0
    Start-Sleep -Seconds 30
}

# Lancer l'application
Write-Host "▶️  Lancement de l'application sur l'émulateur..." -ForegroundColor Cyan
flutter run -d emulator-5554

Write-Host "✅ Application lancée avec succès !" -ForegroundColor Green
