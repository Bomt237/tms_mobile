# Guide de Contribution - TMS Mobile SOREPCO

Merci de votre intérêt pour contribuer au projet TMS Mobile SOREPCO ! Ce guide vous aidera à comprendre comment participer efficacement au développement.

## 📋 Table des Matières

1. [Code de Conduite](#code-de-conduite)
2. [Comment Contribuer](#comment-contribuer)
3. [Configuration de l'Environnement](#configuration-de-lenvironnement)
4. [Processus de Développement](#processus-de-développement)
5. [Standards de Code](#standards-de-code)
6. [Tests](#tests)
7. [Documentation](#documentation)
8. [Signalement de Bugs](#signalement-de-bugs)
9. [Demandes de Fonctionnalités](#demandes-de-fonctionnalités)

## 🤝 Code de Conduite

Ce projet adhère au code de conduite [Contributor Covenant](https://www.contributor-covenant.org/). En participant, vous acceptez de respecter ce code.

## 💡 Comment Contribuer

### Types de Contributions Bienvenues

- 🐛 Correction de bugs
- ✨ Nouvelles fonctionnalités
- 📚 Amélioration de la documentation
- 🧪 Ajout de tests
- 🎨 Améliorations de l'UI/UX
- ⚡ Optimisations de performance
- 🔒 Améliorations de sécurité

### Premier Pas

1. **Fork** le repository
2. **Clone** votre fork localement
3. **Créer** une branche pour votre contribution
4. **Développer** votre fonctionnalité ou correction
5. **Tester** vos changements
6. **Commit** avec des messages clairs
7. **Push** vers votre fork
8. **Créer** une Pull Request

## 🔧 Configuration de l'Environnement

### Prérequis

- Flutter SDK ≥ 3.35.2
- Dart SDK ≥ 3.0.0
- Android Studio / VS Code
- Git
- Un serveur Odoo 15 (pour les tests d'intégration)

### Installation

```bash
# Cloner le repository
git clone https://github.com/gridengineering/tms_mobile.git
cd tms_mobile

# Installer les dépendances
flutter pub get

# Générer les fichiers de code
dart run build_runner build

# Lancer les tests
flutter test

# Lancer l'application
flutter run
```

### Configuration IDE

#### VS Code
Extensions recommandées :
- Flutter
- Dart
- GitLens
- Thunder Client (pour tester l'API)

#### Android Studio
Plugins recommandés :
- Flutter
- Dart

## 📝 Processus de Développement

### Workflow Git

1. **Créer une branche** depuis `main`
   ```bash
   git checkout -b feature/ma-nouvelle-fonctionnalite
   ```

2. **Développer** en petits commits atomiques
   ```bash
   git add .
   git commit -m "feat: ajouter fonctionnalité X"
   ```

3. **Synchroniser** régulièrement avec main
   ```bash
   git fetch origin
   git rebase origin/main
   ```

4. **Tester** avant de proposer
   ```bash
   flutter test
   flutter analyze
   ```

### Types de Branches

- `feature/*` - Nouvelles fonctionnalités
- `bugfix/*` - Corrections de bugs
- `hotfix/*` - Corrections urgentes
- `docs/*` - Documentation
- `refactor/*` - Refactoring

### Nommage des Commits

Nous utilisons [Conventional Commits](https://www.conventionalcommits.org/) :

```
<type>[scope optionnel]: <description>

[corps optionnel]

[pied de page optionnel]
```

**Types :**
- `feat`: Nouvelle fonctionnalité
- `fix`: Correction de bug
- `docs`: Documentation
- `style`: Formatage, point-virgules manquants, etc.
- `refactor`: Refactoring de code
- `test`: Ajout de tests
- `chore`: Maintenance

**Exemples :**
```
feat(auth): ajouter authentification JWT
fix(voyage): corriger calcul de distance
docs(readme): mettre à jour instructions d'installation
test(incident): ajouter tests unitaires
```

## 📏 Standards de Code

### Dart/Flutter

- Suivre les [Dart Style Guidelines](https://dart.dev/guides/language/effective-dart/style)
- Utiliser `dart format` pour le formatage
- Respecter les [Flutter Style Guidelines](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo)

### Structure des Fichiers

```
lib/
├── main.dart
├── models/          # Modèles de données
├── screens/         # Écrans de l'app
├── services/        # Services métier
├── providers/       # State management
├── database/        # Base de données locale
├── utils/           # Utilitaires
└── widgets/         # Widgets réutilisables
```

### Conventions de Nommage

- **Classes**: PascalCase (`VoyageService`)
- **Variables/Fonctions**: camelCase (`getCurrentUser`)
- **Constantes**: SCREAMING_SNAKE_CASE (`API_BASE_URL`)
- **Fichiers**: snake_case (`voyage_detail_screen.dart`)

## 🧪 Tests

### Types de Tests

1. **Tests Unitaires** (`test/unit/`)
   ```bash
   flutter test test/unit/
   ```

2. **Tests de Widgets** (`test/widgets/`)
   ```bash
   flutter test test/widgets/
   ```

3. **Tests d'Intégration** (`test/integration/`)
   ```bash
   flutter drive --target=test_driver/app.dart
   ```

### Couverture de Code

- Viser au minimum 80% de couverture
- Générer le rapport de couverture :
  ```bash
  flutter test --coverage
  genhtml coverage/lcov.info -o coverage/html
  ```

### Guidelines de Tests

- Un test par fonctionnalité
- Noms de tests descriptifs
- Arrange-Act-Assert pattern
- Mock des dépendances externes
- Tests de cas limites

## 📚 Documentation

### Code

- Documenter toutes les classes publiques
- Utiliser les commentaires DartDoc (`///`)
- Expliquer le "pourquoi", pas seulement le "quoi"

```dart
/// Service pour gérer les opérations de voyage.
/// 
/// Ce service centralise toutes les opérations CRUD
/// liées aux voyages et leur synchronisation avec Odoo.
class VoyageService {
  /// Crée un nouveau voyage et le synchronise avec le serveur.
  /// 
  /// Retourne l'ID du voyage créé ou null en cas d'erreur.
  Future<int?> createVoyage(Voyage voyage) async {
    // Implementation...
  }
}
```

### README et Guides

- Maintenir le README à jour
- Documenter les nouvelles fonctionnalités
- Ajouter des exemples d'utilisation
- Inclure des captures d'écran si pertinent

## 🐛 Signalement de Bugs

### Avant de Signaler

1. Vérifier les [issues existantes](https://github.com/gridengineering/tms_mobile/issues)
2. S'assurer d'utiliser la dernière version
3. Reproduire le bug de manière consistante

### Template de Bug Report

```markdown
**Description du Bug**
Description claire et concise du problème.

**Étapes pour Reproduire**
1. Aller à '...'
2. Cliquer sur '...'
3. Voir l'erreur

**Comportement Attendu**
Ce qui devrait se passer.

**Captures d'Écran**
Si applicable, ajouter des captures d'écran.

**Environnement**
- OS: [ex. Android 11]
- Version de l'app: [ex. 1.0.0]
- Modèle d'appareil: [ex. Samsung Galaxy S21]

**Logs/Erreurs**
Coller les logs d'erreur ici.

**Contexte Additionnel**
Toute autre information pertinente.
```

## ✨ Demandes de Fonctionnalités

### Template de Feature Request

```markdown
**Problème à Résoudre**
Description claire du problème que cette fonctionnalité résoudrait.

**Solution Proposée**
Description de la solution souhaitée.

**Alternatives Considérées**
Autres solutions envisagées.

**Contexte Additionnel**
Toute autre information utile.

**Mockups/Diagrammes**
Si applicable, ajouter des visuels.
```

## 🔄 Process de Review

### Critères de Pull Request

- [ ] Tests passent
- [ ] Code formaté (`dart format`)
- [ ] Analyse statique propre (`flutter analyze`)
- [ ] Documentation mise à jour
- [ ] Changements testés manuellement
- [ ] Pas de régression

### Checklist du Revieweur

- [ ] Code lisible et maintenable
- [ ] Architecture cohérente
- [ ] Performance acceptable
- [ ] Sécurité respectée
- [ ] Tests appropriés
- [ ] Documentation complète

## 🏷️ Releases

### Processus de Release

1. Mise à jour du `CHANGELOG.md`
2. Bump de version dans `pubspec.yaml`
3. Création du tag Git
4. Génération des artefacts
5. Publication sur GitHub Releases

### Versioning

Nous suivons [Semantic Versioning](https://semver.org/) :
- `MAJOR.MINOR.PATCH`
- `MAJOR` : changements incompatibles
- `MINOR` : nouvelles fonctionnalités compatibles
- `PATCH` : corrections de bugs

## 🙏 Reconnaissance

Tous les contributeurs seront mentionnés dans les notes de release et le fichier AUTHORS.

## 📞 Questions ?

- 📧 Email: dev@gridengineering.com
- 💬 Discussions: [GitHub Discussions](https://github.com/gridengineering/tms_mobile/discussions)
- 🐛 Issues: [GitHub Issues](https://github.com/gridengineering/tms_mobile/issues)

---

Merci de contribuer à TMS Mobile SOREPCO ! 🚛✨
