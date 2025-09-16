# Script pour créer l'APK de l'application TMS Mobile
Write-Host "📦 Création de l'APK TMS Mobile SOREPCO..." -ForegroundColor Green

# Nettoyer le projet
Write-Host "🧹 Nettoyage du projet..." -ForegroundColor Yellow
flutter clean

# Récupérer les dépendances
Write-Host "📦 Installation des dépendances..." -ForegroundColor Yellow
flutter pub get

# Générer les fichiers de code
Write-Host "⚙️  Génération des fichiers de code..." -ForegroundColor Yellow
dart run build_runner build --delete-conflicting-outputs

# Créer l'APK de debug
Write-Host "🏗️  Création de l'APK de debug..." -ForegroundColor Cyan
flutter build apk --debug

# Créer l'APK de release (si tout va bien)
Write-Host "🏗️  Création de l'APK de release..." -ForegroundColor Cyan
flutter build apk --release

Write-Host "✅ APK créé avec succès dans build/app/outputs/flutter-apk/" -ForegroundColor Green
Write-Host "📱 Vous pouvez maintenant installer l'APK sur votre appareil Android." -ForegroundColor White
