# Script de Déploiement TMS SOREPCO
# Auteur: Assistant IA
# Date: 2024

param(
    [string]$Environment = "development",
    [switch]$SkipTests,
    [switch]$BuildOnly,
    [switch]$DeployOnly
)

Write-Host "🚀 Déploiement TMS SOREPCO - Environnement: $Environment" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green

# Configuration des couleurs
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"

# Variables de configuration
$ProjectName = "tms_mobile"
$FlutterPath = "C:\flutter_sdk\bin"
$BuildOutputPath = "build\app\outputs\bundle\release"
$TestResultsPath = "test_results"

# Fonction pour afficher les étapes
function Write-Step {
    param([string]$Message)
    Write-Host "`n📋 $Message" -ForegroundColor Cyan
}

# Fonction pour vérifier les prérequis
function Check-Prerequisites {
    Write-Step "Vérification des prérequis..."
    
    # Vérifier Flutter
    if (-not (Test-Path $FlutterPath)) {
        Write-Host "❌ Flutter non trouvé à: $FlutterPath" -ForegroundColor Red
        Write-Host "   Veuillez installer Flutter d'abord" -ForegroundColor Yellow
        exit 1
    }
    
    # Ajouter Flutter au PATH
    $env:PATH = "$FlutterPath;$env:PATH"
    
    # Vérifier la version de Flutter
    try {
        $flutterVersion = flutter --version
        Write-Host "✅ Flutter détecté: $flutterVersion" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erreur lors de la vérification de Flutter" -ForegroundColor Red
        exit 1
    }
    
    # Vérifier que nous sommes dans le bon dossier
    if (-not (Test-Path "pubspec.yaml")) {
        Write-Host "❌ pubspec.yaml non trouvé. Veuillez exécuter ce script depuis le dossier du projet Flutter" -ForegroundColor Red
        exit 1
    }
    
    Write-Host "✅ Tous les prérequis sont satisfaits" -ForegroundColor Green
}

# Fonction pour nettoyer le projet
function Clean-Project {
    Write-Step "Nettoyage du projet..."
    
    try {
        flutter clean
        Write-Host "✅ Projet nettoyé" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erreur lors du nettoyage" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour récupérer les dépendances
function Get-Dependencies {
    Write-Step "Récupération des dépendances..."
    
    try {
        flutter pub get
        Write-Host "✅ Dépendances récupérées" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erreur lors de la récupération des dépendances" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour exécuter les tests
function Run-Tests {
    if ($SkipTests) {
        Write-Host "⏭️ Tests ignorés (--SkipTests)" -ForegroundColor Yellow
        return
    }
    
    Write-Step "Exécution des tests..."
    
    # Créer le dossier des résultats de test
    if (-not (Test-Path $TestResultsPath)) {
        New-Item -ItemType Directory -Path $TestResultsPath -Force | Out-Null
    }
    
    try {
        # Tests unitaires
        Write-Host "  🧪 Tests unitaires..." -ForegroundColor Blue
        flutter test test/unit/ --reporter=expanded > "$TestResultsPath\unit_tests.txt" 2>&1
        
        # Tests des widgets
        Write-Host "  🎨 Tests des widgets..." -ForegroundColor Blue
        flutter test test/widgets/ --reporter=expanded > "$TestResultsPath\widget_tests.txt" 2>&1
        
        # Tests d'intégration
        Write-Host "  🔗 Tests d'intégration..." -ForegroundColor Blue
        flutter test test/integration/ --reporter=expanded > "$TestResultsPath\integration_tests.txt" 2>&1
        
        Write-Host "✅ Tous les tests sont terminés" -ForegroundColor Green
        Write-Host "📊 Résultats sauvegardés dans: $TestResultsPath" -ForegroundColor Blue
    }
    catch {
        Write-Host "❌ Erreur lors de l'exécution des tests" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour analyser le code
function Analyze-Code {
    Write-Step "Analyse du code..."
    
    try {
        flutter analyze
        Write-Host "✅ Analyse du code terminée" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erreur lors de l'analyse du code" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour construire l'application
function Build-Application {
    Write-Step "Construction de l'application..."
    
    try {
        # Build pour Android
        Write-Host "  📱 Build Android..." -ForegroundColor Blue
        flutter build appbundle --release
        
        # Build pour le web (optionnel)
        Write-Host "  🌐 Build Web..." -ForegroundColor Blue
        flutter build web --release
        
        Write-Host "✅ Application construite avec succès" -ForegroundColor Green
        Write-Host "📦 Fichiers de build disponibles dans: $BuildOutputPath" -ForegroundColor Blue
    }
    catch {
        Write-Host "❌ Erreur lors de la construction" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour déployer
function Deploy-Application {
    if ($BuildOnly) {
        Write-Host "⏭️ Déploiement ignoré (--BuildOnly)" -ForegroundColor Yellow
        return
    }
    
    Write-Step "Déploiement de l'application..."
    
    try {
        # Vérifier que les fichiers de build existent
        if (-not (Test-Path $BuildOutputPath)) {
            Write-Host "❌ Fichiers de build non trouvés. Exécutez d'abord la construction." -ForegroundColor Red
            exit 1
        }
        
        # Lister les fichiers de build
        Write-Host "📦 Fichiers de build disponibles:" -ForegroundColor Blue
        Get-ChildItem $BuildOutputPath -Recurse | ForEach-Object {
            Write-Host "  - $($_.Name)" -ForegroundColor Gray
        }
        
        # Instructions de déploiement
        Write-Host "`n🚀 Instructions de déploiement:" -ForegroundColor Green
        Write-Host "1. Android (Google Play Store):" -ForegroundColor Yellow
        Write-Host "   - Upload du fichier .aab via Google Play Console" -ForegroundColor White
        Write-Host "   - Remplir les métadonnées et soumettre pour review" -ForegroundColor White
        
        Write-Host "`n2. Web:" -ForegroundColor Yellow
        Write-Host "   - Déployer le contenu de build/web/ sur votre serveur web" -ForegroundColor White
        
        Write-Host "`n✅ Déploiement préparé avec succès!" -ForegroundColor Green
    }
    catch {
        Write-Host "❌ Erreur lors du déploiement" -ForegroundColor Red
        exit 1
    }
}

# Fonction pour afficher le résumé
function Show-Summary {
    Write-Host "`n📊 Résumé du déploiement:" -ForegroundColor Green
    Write-Host "==================================================" -ForegroundColor Green
    
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Write-Host "⏰ Timestamp: $timestamp" -ForegroundColor White
    Write-Host "🏗️ Environnement: $Environment" -ForegroundColor White
    Write-Host "📱 Projet: $ProjectName" -ForegroundColor White
    
    if (-not $SkipTests) {
        Write-Host "🧪 Tests: Exécutés" -ForegroundColor Green
    } else {
        Write-Host "🧪 Tests: Ignorés" -ForegroundColor Yellow
    }
    
    if (-not $BuildOnly) {
        Write-Host "🔨 Build: Terminé" -ForegroundColor Green
    } else {
        Write-Host "🔨 Build: Ignoré" -ForegroundColor Yellow
    }
    
    if (-not $DeployOnly) {
        Write-Host "🚀 Déploiement: Préparé" -ForegroundColor Green
    } else {
        Write-Host "🚀 Déploiement: Ignoré" -ForegroundColor Yellow
    }
    
    Write-Host "`n🎉 Déploiement terminé avec succès!" -ForegroundColor Green
}

# Fonction principale
function Main {
    try {
        Check-Prerequisites
        
        if (-not $DeployOnly) {
            Clean-Project
            Get-Dependencies
            Run-Tests
            Analyze-Code
            Build-Application
        }
        
        Deploy-Application
        Show-Summary
    }
    catch {
        Write-Host "`n❌ Erreur fatale lors du déploiement" -ForegroundColor Red
        Write-Host "Détails: $($_.Exception.Message)" -ForegroundColor Red
        exit 1
    }
}

# Exécution du script principal
Main
