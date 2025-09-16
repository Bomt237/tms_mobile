# TMS Mobile SOREPCO

Application mobile de gestion de transport pour SOREPCO - Transport Management System (TMS)

## 📱 Description

Cette application mobile Flutter permet aux chauffeurs et gestionnaires de SOREPCO de gérer efficacement les opérations de transport, incluant la planification des voyages, le suivi GPS, la gestion des incidents et des dépenses.

## ✨ Fonctionnalités Principales

### 🚛 Gestion des Voyages
- Planification et suivi des voyages
- Navigation GPS intégrée
- Codes de confirmation de livraison
- Suivi du kilométrage et consommation

### 📊 Suivi en Temps Réel
- Géolocalisation des véhicules
- Mise à jour automatique du statut
- Synchronisation offline-first
- Alertes et notifications push

### 🔧 Gestion de la Maintenance
- Suivi des opérations de maintenance
- Alertes d'expiration des documents
- Planification des entretiens
- Historique des interventions

### 💰 Gestion Financière
- Enregistrement des dépenses
- Gestion des frais de carburant
- Rapports financiers
- Validation des factures

### 📋 Chargement/Déchargement
- Gestion des cargaisons
- Codes de confirmation
- Photos et signatures
- Contrôle de conformité

### 🚨 Gestion des Incidents
- Déclaration d'incidents
- Photos et géolocalisation
- Suivi des actions correctives
- Notifications automatiques

## 🔧 Technologies Utilisées

- **Frontend**: Flutter (Dart)
- **Backend**: Odoo 15 (Python)
- **Base de données**: SQLite (local) + PostgreSQL (serveur)
- **Authentification**: JWT / JSON-RPC
- **Maps**: Google Maps Flutter
- **Notifications**: Firebase Messaging
- **State Management**: Provider
- **Architecture**: MVVM avec offline-first

## 📋 Prérequis

- Flutter SDK >= 3.35.2
- Dart SDK >= 3.0.0
- Android Studio / Xcode
- Serveur Odoo 15 configuré
- Clés API Google Maps
- Configuration Firebase (optionnel)

## 🚀 Installation

### 1. Cloner le repository
```bash
git clone https://github.com/gridengineering/tms_mobile.git
cd tms_mobile
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Générer les fichiers de code
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Configuration
- Copier `config.example.dart` vers `config.dart`
- Configurer les paramètres Odoo
- Ajouter vos clés API Google Maps
- Configurer Firebase (si utilisé)

### 5. Lancer l'application

#### Sur émulateur Android
```bash
flutter run -d emulator-5554
```

#### Sur appareil physique
```bash
flutter run
```

#### Création d'APK
```bash
# Debug
flutter build apk --debug

# Release
flutter build apk --release
```

## 📁 Structure du Projet

```
lib/
├── main.dart                 # Point d'entrée
├── models/                   # Modèles de données
│   ├── voyage.dart
│   ├── planning.dart
│   ├── incident.dart
│   └── ...
├── screens/                  # Écrans de l'application
│   ├── login_screen.dart
│   ├── home_screen.dart
│   ├── planning_screen.dart
│   └── ...
├── services/                 # Services métier
│   ├── odoo_service.dart
│   ├── location_service.dart
│   ├── notification_service.dart
│   └── ...
├── providers/                # State management
│   └── app_provider.dart
├── database/                 # Base de données locale
│   └── database.dart
└── utils/                    # Utilitaires
    └── app_theme.dart
```

## 📖 Documentation Technique

### Architecture Offline-First
L'application utilise une stratégie offline-first avec :
- SQLite pour le stockage local
- Queue de synchronisation automatique
- Gestion des conflits de données
- Fallback vers cache local

### Intégration Odoo
- API JSON-RPC pour la communication
- Authentification JWT sécurisée
- Synchronisation bidirectionnelle
- Gestion des sessions

### Sécurité
- Chiffrement des données sensibles
- Authentification multi-facteurs
- Validation côté client et serveur
- Audit trail complet

## 🔧 Scripts Utiles

### Lancement automatique sur Android
```bash
.\launch_android.ps1
```

### Création d'APK
```bash
.\build_apk.ps1
```

### Tests
```bash
flutter test
```

## 📱 Plateformes Supportées

- ✅ Android (API 21+)
- ✅ iOS (13.0+)
- ✅ Windows Desktop
- ✅ Web (PWA)

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Support

Pour toute question ou support :
- Email: support@sorepco.com
- Documentation: [Wiki du projet](https://github.com/gridengineering/tms_mobile/wiki)
- Issues: [GitHub Issues](https://github.com/gridengineering/tms_mobile/issues)

## 🏢 SOREPCO

Développé pour SOREPCO - Leader en solutions logistiques et transport en Afrique.

---

**© 2025 SOREPCO. Tous droits réservés.**