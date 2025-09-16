# Script de release pour TMS Mobile SOREPCO
param(
    [Parameter(Mandatory=$true)]
    [string]$Version,
    
    [Parameter(Mandatory=$false)]
    [string]$Message = "Release version $Version"
)

Write-Host "🚀 Préparation de la release TMS Mobile v$Version" -ForegroundColor Green

# Vérifier que nous sommes sur la branche main
$currentBranch = git branch --show-current
if ($currentBranch -ne "main") {
    Write-Host "❌ Erreur: Vous devez être sur la branche main pour créer une release" -ForegroundColor Red
    exit 1
}

# Vérifier que tous les changements sont committés
$status = git status --porcelain
if ($status) {
    Write-Host "❌ Erreur: Il y a des changements non committés" -ForegroundColor Red
    Write-Host "Committez d'abord tous vos changements avant de créer une release" -ForegroundColor Yellow
    exit 1
}

# Mettre à jour pubspec.yaml avec la nouvelle version
Write-Host "📝 Mise à jour de la version dans pubspec.yaml..." -ForegroundColor Yellow
$pubspecPath = "pubspec.yaml"
$pubspecContent = Get-Content $pubspecPath -Raw
$pubspecContent = $pubspecContent -replace "version: \d+\.\d+\.\d+\+\d+", "version: $Version+1"
Set-Content $pubspecPath $pubspecContent

# Nettoyer et reconstruire
Write-Host "🧹 Nettoyage du projet..." -ForegroundColor Yellow
flutter clean

Write-Host "📦 Installation des dépendances..." -ForegroundColor Yellow
flutter pub get

Write-Host "⚙️ Génération des fichiers de code..." -ForegroundColor Yellow
dart run build_runner build --delete-conflicting-outputs

# Tests
Write-Host "🧪 Exécution des tests..." -ForegroundColor Yellow
flutter test

if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Les tests ont échoué. Corrigez les erreurs avant de continuer." -ForegroundColor Red
    exit 1
}

# Construire les APKs
Write-Host "🏗️ Construction de l'APK de release..." -ForegroundColor Cyan
flutter build apk --release

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ APK de release créé avec succès" -ForegroundColor Green
} else {
    Write-Host "⚠️ Échec de la création de l'APK de release" -ForegroundColor Yellow
}

# Construire pour le web
Write-Host "🌐 Construction pour le web..." -ForegroundColor Cyan
flutter build web --release

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Build web créé avec succès" -ForegroundColor Green
} else {
    Write-Host "⚠️ Échec du build web" -ForegroundColor Yellow
}

# Committer les changements de version
Write-Host "📝 Commit des changements de version..." -ForegroundColor Yellow
git add pubspec.yaml
git commit -m "chore: Bump version to $Version"

# Créer le tag
Write-Host "🏷️ Création du tag v$Version..." -ForegroundColor Yellow
git tag -a "v$Version" -m "$Message"

# Pousser vers GitHub
Write-Host "⬆️ Push vers GitHub..." -ForegroundColor Yellow
git push origin main
git push origin "v$Version"

# Créer le dossier de release
$releaseDir = "releases/v$Version"
New-Item -ItemType Directory -Path $releaseDir -Force

# Copier les artefacts
if (Test-Path "build/app/outputs/flutter-apk/app-release.apk") {
    Copy-Item "build/app/outputs/flutter-apk/app-release.apk" "$releaseDir/tms-mobile-v$Version.apk"
    Write-Host "📱 APK copié vers $releaseDir" -ForegroundColor Green
}

if (Test-Path "build/web") {
    Compress-Archive -Path "build/web/*" -DestinationPath "$releaseDir/tms-mobile-web-v$Version.zip"
    Write-Host "🌐 Build web compressé vers $releaseDir" -ForegroundColor Green
}

# Créer les notes de release
$releaseNotes = @"
# TMS Mobile SOREPCO v$Version

## 📱 Fichiers de Release

- **Android APK**: ``tms-mobile-v$Version.apk``
- **Web Build**: ``tms-mobile-web-v$Version.zip``

## 🚀 Installation

### Android
1. Télécharger le fichier APK
2. Activer l'installation depuis des sources inconnues
3. Installer l'APK sur votre appareil

### Web
1. Télécharger et extraire le fichier ZIP
2. Déployer le contenu sur un serveur web
3. Accéder via navigateur

## 📋 Configuration Requise

- **Android**: API 21+ (Android 5.0+)
- **Web**: Navigateurs modernes (Chrome, Firefox, Safari, Edge)
- **Serveur Odoo 15**: Configuré avec les modules TMS

## 🔧 Configuration

1. Lancer l'application
2. Aller dans les paramètres de connexion
3. Configurer l'URL du serveur Odoo
4. Saisir les identifiants de connexion
5. Tester la connexion

## 📞 Support

- **Email**: support@sorepco.com
- **GitHub**: https://github.com/gridengineering/tms_mobile/issues

---
**Généré automatiquement le $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")**
"@

Set-Content "$releaseDir/RELEASE_NOTES.md" $releaseNotes

Write-Host "✅ Release v$Version créée avec succès !" -ForegroundColor Green
Write-Host "📁 Fichiers disponibles dans: $releaseDir" -ForegroundColor Cyan
Write-Host "🔗 Tag créé: v$Version" -ForegroundColor Cyan
Write-Host "⬆️ Poussé vers GitHub: https://github.com/gridengineering/tms_mobile" -ForegroundColor Cyan

Write-Host "`n🎉 Release terminée ! Vous pouvez maintenant créer une release sur GitHub." -ForegroundColor Green
