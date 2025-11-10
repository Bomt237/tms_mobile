# SPÉCIFICATION FONCTIONNELLE ET TECHNIQUE
## APPLICATION MOBILE LOGISTIQUETMS

**Version :** 1.0  
**Date :** Décembre 2024  
**Auteur :** MAVOU CONSULTING  
**Client :** SOREPCO SA  
**Framework :** Flutter  

---

## TABLE DES MATIÈRES

1. [Vue d'ensemble](#1-vue-densemble)
2. [Architecture technique](#2-architecture-technique)
3. [Fonctionnalités principales](#3-fonctionnalités-principales)
4. [Spécifications techniques](#4-spécifications-techniques)
5. [Structure des modèles de données](#5-structure-des-modèles-de-données)
6. [API et intégration](#6-api-et-intégration)
7. [Interface utilisateur](#7-interface-utilisateur)
8. [Sécurité et authentification](#8-sécurité-et-authentification)
9. [Fonctionnement hors ligne](#9-fonctionnement-hors-ligne)
10. [Configuration et déploiement](#10-configuration-et-déploiement)

---

## 1. VUE D'ENSEMBLE

### 1.1 Objectif
L'application mobile LogistiqueTMS est destinée aux chauffeurs de SOREPCO SA pour la gestion en temps réel de leurs missions de transport. Elle permet la communication bidirectionnelle avec le système Odoo 15 central et fonctionne en mode hors ligne avec synchronisation automatique.

### 1.2 Utilisateurs cibles
- **Chauffeurs** : Utilisateurs principaux de l'application
- **Convoyeurs** : Utilisateurs secondaires (si applicable)
- **Contacts externes** : Clients destinataires pour confirmation de livraison

### 1.3 Contexte d'utilisation
- Environnement mobile (smartphones/tablettes)
- Connexion internet intermittente
- Utilisation en déplacement
- Interface tactile optimisée

---

## 2. ARCHITECTURE TECHNIQUE

### 2.1 Architecture générale
```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Application   │    │   Base de       │    │   Serveur       │
│   Mobile        │◄──►│   Données       │◄──►│   Odoo 15       │
│   (Flutter)     │    │   Locale        │    │   (JSON-RPC)    │
│                 │    │   (SQLite)      │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
         │                       │                       │
         │                       │                       │
         ▼                       ▼                       ▼
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Services      │    │   Synchronisation│    │   Authentification│
│   Geolocator    │    │   Offline Queue │    │   JWT           │
│   Local Notif.  │    │   Drift DB      │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### 2.2 Technologies utilisées
- **Framework** : Flutter 3.x (iOS/Android)
- **Langage** : Dart 3.x
- **Base de données locale** : Drift (ex-Moor) sur SQLite
- **Communication** : JSON-RPC avec package http/dio
- **Authentification** : JWT (JSON Web Token) avec flutter_secure_storage
- **Géolocalisation** : Package geolocator
- **Cartes** : flutter_map (OpenStreetMap) ou google_maps_flutter
- **Notifications** : flutter_local_notifications + firebase_messaging (push)
- **State Management** : Provider / Riverpod / Bloc (selon architecture choisie)
- **Stockage sécurisé** : flutter_secure_storage
- **Images/Caméra** : image_picker
- **Formulaires** : flutter_form_builder

### 2.3 Packages Flutter principaux
```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # État et architecture
  provider: ^6.0.0  # ou riverpod / bloc
  
  # Base de données locale
  drift: ^2.14.0
  sqlite3_flutter_libs: ^0.5.0
  path_provider: ^2.1.0
  
  # HTTP et API
  dio: ^5.4.0
  json_annotation: ^4.8.0
  
  # Stockage sécurisé
  flutter_secure_storage: ^9.0.0
  
  # Géolocalisation
  geolocator: ^10.1.0
  
  # Cartes
  flutter_map: ^6.0.0
  latlong2: ^0.9.0
  # ou google_maps_flutter: ^2.5.0
  
  # Images et fichiers
  image_picker: ^1.0.0
  path: ^1.8.0
  
  # Notifications
  flutter_local_notifications: ^16.0.0
  firebase_messaging: ^14.7.0
  
  # UI et formulaires
  flutter_form_builder: ^9.0.0
  intl: ^0.18.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  build_runner: ^2.4.0
  drift_dev: ^2.14.0
  json_serializable: ^6.7.0
```

---

## 3. FONCTIONNALITÉS PRINCIPALES

### 3.1 Gestion des utilisateurs
- Authentification sécurisée (login/mot de passe)
- Récupération de mot de passe
- Gestion des sessions (JWT)

### 3.2 Gestion des voyages
- Création et modification de voyages
- Suivi en temps réel (géolocalisation)
- Historique des voyages

### 3.3 Gestion des réservations (planning)
- Création et modification de réservations
- Consultation du planning
- Notifications de rappel

### 3.4 Gestion des chargements et déchargements
- Saisie des détails de chargement
- Suivi des opérations de chargement/déchargement
- Gestion des incidents et des dépenses associées

### 3.5 Gestion des documents
- Téléchargement et consultation de documents
- Alertes d'expiration de documents

### 3.6 Synchronisation et fonctionnement hors ligne
- Synchronisation automatique des données
- Fonctionnement complet en mode hors ligne
- Gestion des conflits de synchronisation

---

## 4. SPÉCIFICATIONS TECHNIQUES

### 4.1 Plateformes supportées
- **Android** : Version 7.0 (API 24) et supérieure
- **iOS** : Version 12.0 et supérieure
- **Taille d'écran** : 4.7" minimum recommandé
- **Flutter SDK** : 3.16.0 minimum

### 4.2 Performance
- **Temps de démarrage** : < 3 secondes
- **Temps de synchronisation** : < 30 secondes
- **Consommation mémoire** : < 200 MB
- **Taille de l'application** :
  - Android APK : < 50 MB
  - iOS IPA : < 60 MB
  - Avec optimisation --split-per-abi : < 30 MB par ABI

### 4.3 Connexion réseau
- **WiFi** : Priorité pour la synchronisation
- **4G/5G** : Fallback automatique
- **Mode hors ligne** : Fonctionnement complet sans connexion

### 4.4 Stockage local avec Drift
- **Base de données Drift** : Tables pour Voyage, Incident, Dépense, Chargement, etc.
- **DAO (Data Access Objects)** : Séparation logique des requêtes
- **Migrations automatiques** : Versioning de schéma
- **Cache des images** : 50 MB maximum (package cached_network_image)
- **Logs** : Rotation automatique (7 jours)

### 4.5 Structure de l'application Flutter
```
lib/
├── main.dart                       # Point d'entrée
├── app.dart                        # MaterialApp racine
├── config/
│   ├── app_config.dart             # Configuration globale
│   ├── theme.dart                  # Thèmes clair/sombre
│   └── routes.dart                 # Routing
├── core/
│   ├── database/
│   │   ├── app_database.dart       # Drift database
│   │   ├── daos/                   # Data Access Objects
│   │   └── tables/                 # Définitions de tables
│   ├── services/
│   │   ├── odoo_service.dart       # JSON-RPC Odoo
│   │   ├── sync_service.dart       # Synchronisation
│   │   ├── gps_service.dart        # Géolocalisation
│   │   ├── auth_service.dart       # Authentification
│   │   └── notification_service.dart
│   ├── models/                     # Modèles métier Dart
│   └── utils/
│       ├── constants.dart
│       └── helpers.dart
├── features/
│   ├── auth/
│   │   ├── screens/
│   │   ├── widgets/
│   │   └── providers/
│   ├── vehicle/
│   ├── voyage/
│   ├── planning/                   # Module sil.reservation
│   ├── loading/                    # Chargement/Déchargement
│   ├── incident/
│   ├── expense/                    # Dépense
│   ├── document/                   # Documents & Alertes
│   └── ...
└── shared/
    ├── widgets/                    # Widgets réutilisables
    └── extensions/                 # Extensions Dart
```

---

## 5. STRUCTURE DES MODÈLES DE DONNÉES

### 5.0 Diagrammes UML

#### 5.0.1 Diagramme de classes

Le diagramme suivant illustre les relations entre les principaux modèles de données de l'application mobile et leur mapping avec les modèles Odoo.

```plantuml
@startuml LogistiqueTMS_Mobile_Class_Diagram

!define ODOO_COLOR #E8F4F8
!define LOCAL_COLOR #FFF4E6
!define SYNC_COLOR #F0F0F0

skinparam class {
    BackgroundColor<<Odoo>> ODOO_COLOR
    BackgroundColor<<Local>> LOCAL_COLOR
    BackgroundColor<<Sync>> SYNC_COLOR
    BorderColor Black
    ArrowColor Black
}

' ============= MODÈLES PRINCIPAUX (Mapping Odoo) =============

class Voyages <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +status: string
    +writeDate: DateTime
    --Dates--
    +dateDepartPrevue: DateTime
    +dateDepartReelle: DateTime
    +dateArriveePrevue: DateTime
    +dateArriveeReelle: DateTime
    --Ressources--
    +vehicleId: int (FK)
    +chauffeurId: int (FK)
    +transporteurId: int (FK)
    +cargaisonId: int (FK)
    --Odomètre--
    +compteurDepart: float
    +compteurRetour: float
    +distanceParcourue: float
    --Itinéraire--
    +routePlanifiee: text
    +instructionsParticulieres: text
    +agenceDepartIds: JSON
    +zoneDeportIds: JSON
    +agenceArriveeIds: JSON
    +zoneArriveeIds: JSON
    --Finances--
    +revenuVoyage: float
    +currencyId: int (FK)
    --Sync--
    +synced: boolean
    +active: boolean
    +notes: text
    --Mapping--
    <<sil.voyage>>
}

class Reservations <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +status: string
    +writeDate: DateTime
    --Période--
    +dateDebut: DateTime
    +dateFin: DateTime
    +dureeHeures: float
    --Ressources--
    +vehicleId: int (FK)
    +vehicleTagId: int (FK)
    +chauffeurId: int (FK)
    +transporteurId: int (FK)
    +convoyeurIds: JSON
    --Mode & Activité--
    +modeTransport: string
    +activiteType: string
    +cargaisonId: int (FK)
    +conteneurId: int (FK)
    +voyageId: int (FK)
    --Destinations--
    +agenceDepartIds: JSON
    +zoneDepartIds: JSON
    +agenceArriveeIds: JSON
    +zoneArriveeIds: JSON
    +contactDepartIds: JSON
    +contactArriveeIds: JSON
    --Planification--
    +planningPriority: string
    +motif: text
    +notesPlanification: text
    --Finances--
    +revenuPrevisionnelMission: float
    +coutPrevisionnelMission: float
    --Sync--
    +synced: boolean
    +active: boolean
    --Mapping--
    <<sil.reservation>>
}

class Incidents <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Relations--
    +voyageId: int (FK)
    +vehicleId: int (FK)
    +chauffeurId: int (FK)
    --Type & Gravité--
    +typeIncident: string
    +gravite: string
    +status: string
    --Localisation--
    +dateIncident: DateTime
    +latitude: float
    +longitude: float
    +lieuIncident: string
    --Description--
    +description: text
    +causes: text
    +actionsCorrectif: text
    +photosPaths: JSON
    --Sync--
    +synced: boolean
    +active: boolean
    --Mapping--
    <<sil.incident>>
}

class Depenses <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Relations--
    +voyageId: int (FK)
    +vehicleId: int (FK)
    +modeleDepenseId: int (FK)
    --Type & Statut--
    +typeDepense: string
    +status: string
    --Montants--
    +dateDepense: DateTime
    +montantHt: float
    +montantTva: float
    +montantTtc: float
    +currencyId: int (FK)
    --Détails--
    +fournisseurId: int (FK)
    +lieuDepense: string
    +description: text
    +numeroFacture: string
    --Carburant--
    +quantite: float
    +unite: string
    +odometreDepense: float
    +justificatifsPaths: JSON
    --Sync--
    +synced: boolean
    +active: boolean
    --Mapping--
    <<sil.depense>>
}

class Chargements <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Relations--
    +voyageId: int (FK)
    +agenceId: int (FK)
    +familleProduitId: int (FK)
    --Localisation--
    +zoneChargement: string
    --Dates--
    +dateChargement: DateTime
    +dateDebutReelle: DateTime
    +dateFinReelle: DateTime
    --Quantités--
    +valeurCharge: float
    +uniteMesure: string
    +odometreDepart: float
    +photosPaths: JSON
    --Sync--
    +synced: boolean
    +active: boolean
    +notes: text
    --Mapping--
    <<sil.chargement>>
}

class Dechargements <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Relations--
    +voyageId: int (FK)
    +agenceId: int (FK)
    +familleProduitId: int (FK)
    --Localisation--
    +zoneDechargement: string
    --Dates--
    +dateDechargement: DateTime
    +dateDebutReelle: DateTime
    +dateFinReelle: DateTime
    --Quantités--
    +valeurDecharge: float
    +uniteMesure: string
    +odometreArrivee: float
    +photosPaths: JSON
    --Sync--
    +synced: boolean
    +active: boolean
    +notes: text
    --Mapping--
    <<sil.dechargement>>
}

class Documents <<Odoo>> {
    +id: int (PK)
    +localUuid: string
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Type & Statut--
    +typeDocument: string
    +status: string
    --Relations--
    +vehicleId: int (FK)
    +partnerId: int (FK)
    --Dates--
    +dateEmission: DateTime
    +dateExpiration: DateTime
    +delaisAlert: int
    +isBlocking: boolean
    --Fichier--
    +fichierPath: string
    +nomFichier: string
    --Sync--
    +synced: boolean
    +active: boolean
    --Mapping--
    <<sil.document>>
}

class Vehicles <<Odoo>> {
    +id: int (PK)
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Identification--
    +licensePlate: string
    +typeVehicule: string
    +typeCarrosserie: string
    --Caractéristiques--
    +ptac: float
    +tonnage: float
    +consommation100km: float
    +capaciteReservoir: float
    --Statut--
    +disponibilite: string
    +odometer: float
    --Chauffeur--
    +driverId: int (FK)
    +driverName: string
    --Sync--
    +lastSync: DateTime
    +active: boolean
    --Mapping--
    <<fleet.vehicle>>
}

class Partners <<Odoo>> {
    +id: int (PK)
    +serverId: int (FK Odoo)
    +name: string
    +writeDate: DateTime
    --Type--
    +isEmployeLogistique: boolean
    +roleLogistique: string
    +isClient: boolean
    +isTransporteur: boolean
    --Contacts--
    +telephoneLogistique: string
    +emailLogistique: string
    +phone: string
    +email: string
    --Sync--
    +lastSync: DateTime
    +active: boolean
    --Mapping--
    <<res.partner>>
}

' ============= MODÈLES LOCAUX (Sans mapping Odoo) =============

class SyncQueue <<Local>> {
    +id: int (PK)
    --Opération--
    +operation: string
    +modelName: string
    +localUuid: string
    +serverId: int
    --Payload--
    +payload: JSON
    --Erreurs--
    +retryCount: int
    +status: string
    +errorMessage: string
    --Priorité--
    +priority: int
    --Dates--
    +createdAt: DateTime
    +lastAttemptAt: DateTime
    --Note--
    <<Local uniquement>>
}

class PositionsGPS <<Local>> {
    +id: int (PK)
    --Relations--
    +voyageId: int (FK)
    +vehicleId: int (FK)
    --Coordonnées--
    +latitude: float
    +longitude: float
    +altitude: float
    +vitesse: float
    +accuracy: float
    --Sync--
    +timestamp: DateTime
    +synced: boolean
    --Note--
    <<Local uniquement>>
}

class SyncMetadata <<Local>> {
    +modelName: string (PK)
    --Sync--
    +lastSyncTime: DateTime
    +lastSuccessfulSync: DateTime
    --Statistiques--
    +recordsCount: int
    +pendingCount: int
    +errorCount: int
    --Status--
    +syncStatus: string
    +lastError: string
    --Note--
    <<Local uniquement>>
}

' ============= RELATIONS =============

' Relations Voyage
Voyages "1" --> "0..*" Chargements : contient
Voyages "1" --> "0..*" Dechargements : contient
Voyages "1" --> "0..*" Incidents : signale
Voyages "1" --> "0..*" Depenses : engendre
Voyages "0..*" --> "1" Vehicles : utilise
Voyages "0..*" --> "1" Partners : conduit par\n(chauffeur)
Voyages "0..1" <-- "1" Reservations : génère

' Relations Document
Documents "0..*" --> "0..1" Vehicles : concerne
Documents "0..*" --> "0..1" Partners : concerne

' Relations GPS
PositionsGPS "0..*" --> "0..1" Voyages : track
PositionsGPS "0..*" --> "0..1" Vehicles : localise

' Relations Sync
SyncQueue ..> Voyages : sync
SyncQueue ..> Reservations : sync
SyncQueue ..> Incidents : sync
SyncQueue ..> Depenses : sync
SyncQueue ..> Chargements : sync
SyncQueue ..> Dechargements : sync
SyncQueue ..> Documents : sync

SyncMetadata ..> Voyages : metadata
SyncMetadata ..> Reservations : metadata
SyncMetadata ..> Incidents : metadata
SyncMetadata ..> Depenses : metadata

note right of Voyages
  **Modèle principal**
  Représente un voyage complet
  avec toutes ses opérations
  (chargement, déchargement,
  incidents, dépenses)
end note

note right of Reservations
  **Planning/Planification**
  Génère automatiquement
  un voyage lors du démarrage
  de la mission
end note

note right of SyncQueue
  **Queue de synchronisation**
  Gère les opérations offline
  avec retry automatique
  et priorisation
end note

note bottom of PositionsGPS
  **Tracking GPS**
  Enregistrement périodique
  de la position du véhicule
  durant les voyages
end note

@enduml
```

#### 5.0.2 Diagramme de déploiement

Le diagramme de déploiement illustre l'architecture physique et la distribution des composants de l'application.

```plantuml
@startuml LogistiqueTMS_Deployment_Diagram

!define DEVICE_COLOR #E3F2FD
!define SERVER_COLOR #FFF3E0
!define CLOUD_COLOR #F3E5F5

skinparam node {
    BackgroundColor<<Device>> DEVICE_COLOR
    BackgroundColor<<Server>> SERVER_COLOR
    BackgroundColor<<Cloud>> CLOUD_COLOR
    BorderColor Black
}

skinparam component {
    BackgroundColor White
    BorderColor Black
}

' ============= COUCHE CLIENT MOBILE =============

node "Appareil Mobile Android" <<Device>> as android {
    component "Application Flutter" as flutter_app {
        component "UI Layer\n(Screens & Widgets)" as ui
        component "Business Logic\n(Providers/BLoC)" as logic
        component "Data Layer\n(Repositories)" as data
    }
    
    database "SQLite\n(Drift)" as sqlite {
        component "Voyages"
        component "Reservations"
        component "Incidents"
        component "Depenses"
        component "SyncQueue"
    }
    
    component "Services Natifs" as native_android {
        component "GPS\n(Geolocator)"
        component "Caméra\n(Image Picker)"
        component "Notifications\n(FCM)"
        component "Stockage Sécurisé"
    }
}

node "Appareil Mobile iOS" <<Device>> as ios {
    component "Application Flutter" as flutter_app_ios {
        component "UI Layer"
        component "Business Logic"
        component "Data Layer"
    }
    
    database "SQLite\n(Drift)" as sqlite_ios
    
    component "Services Natifs" as native_ios {
        component "GPS\n(CoreLocation)"
        component "Caméra"
        component "Push Notifications\n(APNs)"
        component "Keychain"
    }
}

' ============= COUCHE RÉSEAU =============

cloud "Internet" <<Cloud>> as internet {
    component "HTTPS/TLS" as https
    component "WebSocket" as ws
}

' ============= COUCHE SERVEUR =============

node "Serveur Odoo 15" <<Server>> as odoo_server {
    component "Web Server\n(Nginx)" as nginx
    
    component "Odoo Application" as odoo_app {
        component "JSON-RPC API" as jsonrpc
        component "Session Management" as session
        component "Business Logic" as odoo_logic
        component "ORM (Models)" as orm
    }
    
    database "PostgreSQL" as postgres {
        component "sil.voyage"
        component "sil.reservation"
        component "sil.incident"
        component "sil.depense"
        component "fleet.vehicle"
        component "res.partner"
    }
    
    component "File Storage" as file_storage {
        component "Documents"
        component "Photos"
        component "Justificatifs"
    }
}

' ============= SERVICES CLOUD =============

node "Firebase Cloud" <<Cloud>> as firebase {
    component "Firebase Cloud Messaging" as fcm
    component "Crashlytics" as crashlytics
    component "Analytics" as analytics
}

' ============= RELATIONS =============

flutter_app ..> sqlite : "CRUD Operations"
flutter_app ..> native_android : "Appels Natifs"
flutter_app_ios ..> sqlite_ios : "CRUD Operations"
flutter_app_ios ..> native_ios : "Appels Natifs"

flutter_app --> https : "JSON-RPC\nRequests"
flutter_app_ios --> https : "JSON-RPC\nRequests"

https --> nginx : "HTTPS/443"
nginx --> jsonrpc : "Proxy"

jsonrpc ..> session : "Auth & Token"
jsonrpc --> odoo_logic : "Business Rules"
odoo_logic --> orm : "Data Access"
orm --> postgres : "SQL Queries"

odoo_logic --> file_storage : "File I/O"

native_android --> fcm : "Push Token"
native_ios --> firebase : "Push Token"
fcm --> flutter_app : "Notifications"

flutter_app --> crashlytics : "Error Reports"
flutter_app --> analytics : "Usage Stats"

note right of android
  **Plateforme Android**
  - API Level 24+
  - Taille APK: < 50 MB
  - RAM: 200 MB max
  - Stockage: 100 MB cache
end note

note right of ios
  **Plateforme iOS**
  - iOS 12.0+
  - Taille IPA: < 60 MB
  - RAM: 200 MB max
  - Stockage: 100 MB cache
end note

note bottom of odoo_server
  **Infrastructure Serveur**
  - URL: http://162.19.169.28:12169
  - Database: SIL_TMS
  - Protocole: JSON-RPC
  - Auth: JWT / Session Cookie
end note

note right of sqlite
  **Base de Données Locale**
  - Mode Offline-First
  - Synchronisation Delta
  - Gestion des Conflits
  - Queue de Sync
end note

@enduml
```

#### 5.0.3 Diagramme d'activité - Flux principal chauffeur

Le diagramme d'activité illustre le workflow typique d'un chauffeur utilisant l'application mobile.

```plantuml
@startuml LogistiqueTMS_Activity_Diagram

|Chauffeur|
start
:Ouvrir l'application;
:Se connecter\n(Login/Password);

if (Authentification OK?) then (oui)
    :Charger le dashboard;
    :Synchroniser les données\n(Planning, Documents);
    
    |Application|
    :Afficher les alertes\n(Documents expirés,\nPlanning imminent);
    
    |Chauffeur|
    :Consulter le planning;
    
    if (Mission planifiée\naujourd'hui?) then (oui)
        :Sélectionner la réservation;
        :Vérifier les détails\n(Véhicule, Destination,\nCargaison);
        
        if (Documents OK?) then (oui)
            :Appuyer sur\n"Démarrer la mission";
            
            |Application|
            :Créer le voyage;
            :Activer le tracking GPS;
            
            |Chauffeur|
            :Saisir l'odomètre départ;
            :Démarrer le trajet;
            
            repeat
                :Conduire vers destination;
                
                |Application|
                :Enregistrer positions GPS\n(toutes les X minutes);
                
                |Chauffeur|
                if (Incident?) then (oui)
                    :Signaler incident;
                    :Prendre photos;
                    :Géolocaliser;
                    
                    |Application|
                    :Sauvegarder incident\n(mode offline);
                endif
                
                if (Dépense?) then (oui)
                    :Saisir dépense;
                    :Photographier justificatif;
                    
                    |Application|
                    :Sauvegarder dépense\n(mode offline);
                endif
                
            repeat while (Arrivé à destination?) is (non)
            
            :Arriver à destination;
            
            |Point de Chargement|
            :Début chargement;
            :Saisir détails\n(Agence, Produits, Quantités);
            :Prendre photos;
            :Noter l'odomètre;
            :Fin chargement;
            
            |Application|
            :Enregistrer chargement\n(mode offline);
            
            |Chauffeur|
            if (Autres points\nde chargement?) then (oui)
                :Continuer vers\nprochain point;
            else (non)
                :Route vers destination finale;
            endif
            
            |Point de Déchargement|
            :Arriver à livraison;
            :Début déchargement;
            :Saisir détails\n(Agence, Produits, Quantités);
            :Prendre photos;
            :Noter l'odomètre;
            :Fin déchargement;
            
            |Application|
            :Enregistrer déchargement\n(mode offline);
            
            |Chauffeur|
            if (Autres points\nde déchargement?) then (oui)
                :Continuer vers\nprochain point;
            else (non)
                :Mission terminée;
            endif
            
            :Appuyer sur\n"Terminer la mission";
            :Saisir l'odomètre retour;
            
            |Application|
            :Mettre à jour le voyage;
            :Calculer distance parcourue;
            :Libérer les ressources;
            :Arrêter le tracking GPS;
            
            if (Connexion Internet?) then (oui)
                :Synchroniser immédiatement\n(Voyage, Incidents, Dépenses,\nChargements, Déchargements);
            else (non)
                :Mettre en queue\nde synchronisation;
            endif
            
            |Chauffeur|
            :Consulter le récapitulatif;
            :Consulter les revenus/dépenses;
            
        else (non)
            :Afficher alerte\n"Documents expirés";
            stop
        endif
        
    else (non)
        :Consulter l'historique;
        :Consulter les statistiques;
    endif
    
else (non)
    :Afficher erreur\nauthentification;
    stop
endif

|Application|
:Synchronisation\nautomatique en arrière-plan;

|Chauffeur|
:Se déconnecter;

stop

@enduml
```

#### 5.0.4 Diagramme de séquence - Démarrage de mission et synchronisation

Le diagramme de séquence illustre les interactions entre les composants lors du démarrage d'une mission et de la synchronisation des données.

```plantuml
@startuml LogistiqueTMS_Sequence_Diagram

actor Chauffeur as C
participant "UI Screen" as UI
participant "Provider/BLoC" as BL
participant "Repository" as REPO
participant "Drift Database" as DB
participant "OdooService" as ODOO
participant "SyncService" as SYNC
participant "ServeurOdoo" as SERVER
participant "GPSService" as GPS

== Authentification ==

C -> UI: Ouvrir l'application
activate UI
UI -> BL: initApp()
activate BL
BL -> REPO: checkAuthentication()
activate REPO
REPO -> DB: readSecureStorage('session_id')
activate DB
DB --> REPO: session_id
deactivate DB
REPO --> BL: isAuthenticated
deactivate REPO

alt Non authentifié
    BL --> UI: showLoginScreen()
    UI --> C: Afficher écran login
    C -> UI: Saisir login/password
    UI -> BL: authenticate(login, password)
    BL -> ODOO: authenticate(login, password)
    activate ODOO
    ODOO -> SERVER: POST /web/session/authenticate
    activate SERVER
    SERVER --> ODOO: {session_id, uid, username}
    deactivate SERVER
    ODOO -> DB: saveSecureStorage('session_id', session_id)
    ODOO --> BL: authResult
    deactivate ODOO
    BL --> UI: authSuccess
end

deactivate BL

== Synchronisation Initiale ==

UI -> SYNC: syncAllData()
activate SYNC

SYNC -> ODOO: searchRead('sil.reservation',\n[['chauffeur_id', '=', uid]])
activate ODOO
ODOO -> SERVER: POST /jsonrpc
activate SERVER
SERVER --> ODOO: [reservations...]
deactivate SERVER
ODOO --> SYNC: reservations_data
deactivate ODOO

loop Pour chaque réservation
    SYNC -> DB: upsertReservation(reservation_data)
    activate DB
    DB --> SYNC: ok
    deactivate DB
end

SYNC -> ODOO: searchRead('fleet.vehicle',\n[['driver_id', '=', uid]])
ODOO -> SERVER: POST /jsonrpc
SERVER --> ODOO: [vehicles...]
ODOO --> SYNC: vehicles_data

SYNC -> DB: upsertVehicles(vehicles_data)
DB --> SYNC: ok

SYNC -> ODOO: searchRead('sil.document',\n[['partner_id', '=', uid]])
ODOO -> SERVER: POST /jsonrpc
SERVER --> ODOO: [documents...]
ODOO --> SYNC: documents_data

SYNC -> DB: upsertDocuments(documents_data)
DB --> SYNC: ok

SYNC --> UI: syncCompleted
deactivate SYNC

UI --> C: Afficher dashboard\navec planning

== Démarrage de Mission ==

C -> UI: Sélectionner réservation\net appuyer sur "Démarrer"
UI -> BL: startMission(reservation_id)
activate BL

BL -> REPO: getReservation(reservation_id)
activate REPO
REPO -> DB: SELECT * FROM reservations\nWHERE id = ?
activate DB
DB --> REPO: reservation_data
deactivate DB
REPO --> BL: reservation
deactivate REPO

BL -> BL: validateDocuments()
BL -> BL: checkVehicleStatus()

alt Documents OK
    BL -> REPO: createVoyage(voyage_data)
    activate REPO
    REPO -> DB: INSERT INTO voyages\n(local_uuid, name, status,\nvehicle_id, chauffeur_id,...)
    activate DB
    DB --> REPO: voyage_id (local)
    deactivate DB
    
    REPO -> DB: INSERT INTO sync_queue\n(operation='create',\nmodel='sil.voyage',\npayload=...)
    DB --> REPO: queue_id
    REPO --> BL: voyage_created
    deactivate REPO
    
    BL -> GPS: startTracking(voyage_id)
    activate GPS
    GPS -> GPS: startLocationUpdates()
    GPS --> BL: tracking_started
    deactivate GPS
    
    BL -> REPO: updateReservationStatus('en_cours')
    REPO -> DB: UPDATE reservations\nSET status='en_cours'
    DB --> REPO: ok
    
    BL --> UI: missionStarted
    deactivate BL
    UI --> C: Afficher écran voyage\navec tracking actif
    
else Documents expirés
    BL --> UI: showError('Documents expirés')
    UI --> C: Afficher alerte
end

deactivate UI

== Tracking GPS en Arrière-plan ==

loop Toutes les X minutes
    GPS -> GPS: getCurrentPosition()
    GPS -> DB: INSERT INTO positions_gps\n(voyage_id, latitude,\nlongitude, timestamp,\nsynced=false)
    activate DB
    DB --> GPS: position_saved
    deactivate DB
end

== Signalement Incident ==

C -> UI: Appuyer sur "Signaler Incident"
activate UI
UI -> BL: createIncident(incident_data)
activate BL
BL -> REPO: saveIncident(incident_data)
activate REPO
REPO -> DB: INSERT INTO incidents\n(local_uuid, voyage_id,\ntype_incident, latitude,\nlongitude, photos,\nsynced=false)
activate DB
DB --> REPO: incident_id
deactivate DB

REPO -> DB: INSERT INTO sync_queue\n(operation='create',\nmodel='sil.incident',\npriority=1)
DB --> REPO: queue_id
REPO --> BL: incident_saved
deactivate REPO
BL --> UI: incidentCreated
deactivate BL
UI --> C: Confirmation\n"Incident enregistré"
deactivate UI

== Synchronisation Automatique ==

note over SYNC: Déclenchement périodique\nou sur événement réseau

SYNC -> DB: SELECT * FROM sync_queue\nWHERE status='pending'\nORDER BY priority DESC
activate DB
DB --> SYNC: [queue_items...]
deactivate DB

loop Pour chaque item dans la queue
    alt operation == 'create'
        SYNC -> ODOO: create(model, payload)
        activate ODOO
        ODOO -> SERVER: POST /jsonrpc\n{model, method:'create'}
        activate SERVER
        alt Succès
            SERVER --> ODOO: {id: server_id}
            deactivate SERVER
            ODOO --> SYNC: server_id
            deactivate ODOO
            
            SYNC -> DB: UPDATE table\nSET server_id=?,\nsynced=true\nWHERE local_uuid=?
            activate DB
            DB --> SYNC: ok
            deactivate DB
            
            SYNC -> DB: UPDATE sync_queue\nSET status='synced'\nWHERE id=?
            DB --> SYNC: ok
            
        else Erreur réseau/serveur
            SERVER --> ODOO: error
            ODOO --> SYNC: error
            SYNC -> DB: UPDATE sync_queue\nSET status='error',\nretry_count++,\nerror_message=?\nWHERE id=?
            DB --> SYNC: ok
        end
        deactivate DB
        
    else operation == 'update'
        SYNC -> ODOO: write(model, [server_id], payload)
        ODOO -> SERVER: POST /jsonrpc\n{model, method:'write'}
        SERVER --> ODOO: success
        ODOO --> SYNC: ok
        SYNC -> DB: UPDATE sync_queue\nSET status='synced'
        DB --> SYNC: ok
    end
end

SYNC -> DB: DELETE FROM sync_queue\nWHERE status='synced'\nAND created_at < NOW()-7days
DB --> SYNC: cleaned

note over C, SERVER: La synchronisation continue\nen arrière-plan de manière transparente

@enduml
```

#### Légende des diagrammes

**Diagramme de déploiement :**
- 🔵 **Bleu** : Appareils mobiles (Android/iOS)
- 🟡 **Orange** : Serveur Odoo
- 🟣 **Violet** : Services Cloud (Firebase)

**Diagramme d'activité :**
- **Couloirs (Lanes)** : Représentent les acteurs (Chauffeur, Application, Points de chargement/déchargement)
- **Losanges** : Points de décision
- **Rectangles** : Actions/Activités
- **Flèches** : Flux de contrôle

**Diagramme de séquence :**
- **Acteurs** : Utilisateur (Chauffeur)
- **Participants** : Composants logiciels
- **Flèches pleines** : Appels synchrones
- **Flèches pointillées** : Réponses
- **Rectangles de vie** : Période d'activité d'un composant

**Notes importantes sur les diagrammes :**

1. **Déploiement** :
   - Architecture hybride avec composants natifs et Flutter
   - Synchronisation bidirectionnelle entre mobile et serveur
   - Services cloud pour notifications et analytics

2. **Activité** :
   - Workflow complet d'une mission de transport
   - Gestion des cas d'erreur (documents expirés, incidents)
   - Mode offline avec synchronisation différée

3. **Séquence** :
   - Détails des interactions pour démarrage de mission
   - Gestion de la queue de synchronisation
   - Retry automatique en cas d'erreur réseau

### 5.1 Modèles Dart avec json_serializable
Note: Modèle Odoo: sil.voyage

```dart
// filepath: lib/database/model/voyage.dart
import 'package:json_annotation/json_annotation.dart';

part 'voyage.g.dart';

@JsonSerializable()
class Voyage {
  final int? id;
  @JsonKey(name: 'local_uuid')
  final String? localUuid;
  final String name;
  final String status;
  @JsonKey(name: 'write_date')
  final DateTime? writeDate;
  @JsonKey(name: 'date_depart_prevue')
  final DateTime? dateDepartPrevue;
  @JsonKey(name: 'vehicle_id')
  final List<dynamic>? vehicleId; // [id, name]
  @JsonKey(name: 'chauffeur_id')
  final List<dynamic>? chauffeurId;
  // ... autres champs
  
  bool synced; // local field
  
  Voyage({
    this.id,
    this.localUuid,
    required this.name,
    required this.status,
    this.writeDate,
    this.dateDepartPrevue,
    this.vehicleId,
    this.chauffeurId,
    this.synced = false,
  });
  
  factory Voyage.fromJson(Map<String, dynamic> json) => _$VoyageFromJson(json);
  Map<String, dynamic> toJson() => _$VoyageToJson(this);
}
```

### 5.2 Tables Drift pour stockage local

#### 5.2.1 Table Voyages
Mapping Odoo: sil.voyage
```dart
// filepath: lib/database/model/voyage_table.dart
import 'package:drift/drift.dart';

class Voyages extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  DateTimeColumn get createDate => dateTime().nullable()();
  
  // Dates et horaires
  DateTimeColumn get dateDepartPrevue => dateTime().nullable()();
  DateTimeColumn get dateDepartReelle => dateTime().nullable()();
  DateTimeColumn get dateArriveePrevue => dateTime().nullable()();
  DateTimeColumn get dateArriveeReelle => dateTime().nullable()();
  
  // Ressources
  IntColumn get vehicleId => integer().nullable()();
  TextColumn get vehicleName => text().nullable()();
  IntColumn get chauffeurId => integer().nullable()();
  TextColumn get chauffeurName => text().nullable()();
  IntColumn get transporteurId => integer().nullable()();
  
  // Cargaison
  IntColumn get cargaisonId => integer().nullable()();
  TextColumn get cargaisonName => text().nullable()();
  
  // Odomètre
  RealColumn get compteurDepart => real().nullable()();
  RealColumn get compteurRetour => real().nullable()();
  RealColumn get distanceParcourue => real().nullable()();
  
  // Itinéraire
  TextColumn get routePlanifiee => text().nullable()();
  TextColumn get instructionsParticulieres => text().nullable()();
  
  // Agences et zones (stockage des IDs en JSON)
  TextColumn get agenceDepartIds => text().nullable()();
  TextColumn get zoneDeportIds => text().nullable()();
  TextColumn get agenceArriveeIds => text().nullable()();
  TextColumn get zoneArriveeIds => text().nullable()();
  
  // Finances
  RealColumn get revenuVoyage => real().nullable()();
  IntColumn get currencyId => integer().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}
```

#### 5.2.2 Table Reservations (Planning)
Mapping Odoo: sil.reservation
```dart
// filepath: lib/database/model/reservation_table.dart
import 'package:drift/drift.dart';

class Reservations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  TextColumn get status => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Période de mission
  DateTimeColumn get dateDebut => dateTime()();
  DateTimeColumn get dateFin => dateTime()();
  RealColumn get dureeHeures => real().nullable()();
  
  // Ressources
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get vehicleTagId => integer().nullable()();
  IntColumn get chauffeurId => integer().nullable()();
  IntColumn get transporteurId => integer().nullable()();
  TextColumn get convoyeurIds => text().nullable()(); // JSON array
  
  // Mode et activité
  TextColumn get modeTransport => text().nullable()();
  TextColumn get activiteType => text()();
  
  // Cargaison et conteneur
  IntColumn get cargaisonId => integer().nullable()();
  IntColumn get conteneurId => integer().nullable()();
  IntColumn get voyageId => integer().nullable()();
  
  // Destinations (JSON arrays)
  TextColumn get agenceDepartIds => text().nullable()();
  TextColumn get zoneDepartIds => text().nullable()();
  TextColumn get agenceArriveeIds => text().nullable()();
  TextColumn get zoneArriveeIds => text().nullable()();
  TextColumn get contactDepartIds => text().nullable()();
  TextColumn get contactArriveeIds => text().nullable()();
  
  // Planification
  TextColumn get planningPriority => text().nullable()();
  TextColumn get motif => text()();
  TextColumn get notesPlanification => text().nullable()();
  
  // Finances prévisionnelles
  RealColumn get revenuPrevisionnelMission => real().nullable()();
  RealColumn get coutPrevisionnelMission => real().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}
```

#### 5.2.3 Table Incidents
Mapping Odoo: sil.incident
```dart
// filepath: lib/database/model/incident_table.dart
import 'package:drift/drift.dart';

class Incidents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Relations
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get chauffeurId => integer().nullable()();
  
  // Type et gravité
  TextColumn get typeIncident => text()();
  TextColumn get gravite => text()();
  TextColumn get status => text()();
  
  // Localisation
  DateTimeColumn get dateIncident => dateTime()();
  RealColumn get latitude => real().nullable()();
  RealColumn get longitude => real().nullable()();
  TextColumn get lieuIncident => text().nullable()();
  
  // Description
  TextColumn get description => text()();
  TextColumn get causes => text().nullable()();
  TextColumn get actionsCorrectif => text().nullable()();
  
  // Photos (stockage des chemins locaux en JSON)
  TextColumn get photosPaths => text().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}
```

#### 5.2.4 Table Depenses
Mapping Odoo: sil.depense
```dart
// filepath: lib/database/model/depense_table.dart
import 'package:drift/drift.dart';

class Depenses extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Relations
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get modeleDepenseId => integer().nullable()();
  
  // Type et statut
  TextColumn get typeDepense => text()();
  TextColumn get status => text()();
  
  // Montants
  DateTimeColumn get dateDepense => dateTime()();
  RealColumn get montantHt => real()();
  RealColumn get montantTva => real().nullable()();
  RealColumn get montantTtc => real()();
  IntColumn get currencyId => integer().nullable()();
  
  // Détails
  IntColumn get fournisseurId => integer().nullable()();
  TextColumn get lieuDepense => text().nullable()();
  TextColumn get description => text().nullable()();
  TextColumn get numeroFacture => text().nullable()();
  
  // Spécifique carburant
  RealColumn get quantite => real().nullable()();
  TextColumn get unite => text().nullable()();
  RealColumn get odometreDepense => real().nullable()();
  
  // Justificatifs (chemins locaux en JSON)
  TextColumn get justificatifsPaths => text().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}
```

#### 5.2.5 Table Chargements
Mapping Odoo: sil.chargement
```dart
// filepath: lib/database/model/chargement_table.dart
import 'package:drift/drift.dart';

class Chargements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Relations
  IntColumn get voyageId => integer()();
  IntColumn get agenceId => integer().nullable()();
  IntColumn get familleProduitId => integer().nullable()();
  
  // Localisation
  TextColumn get zoneChargement => text().nullable()();
  
  // Dates
  DateTimeColumn get dateChargement => dateTime()();
  DateTimeColumn get dateDebutReelle => dateTime().nullable()();
  DateTimeColumn get dateFinReelle => dateTime().nullable()();
  
  // Quantités
  RealColumn get valeurCharge => real()();
  TextColumn get uniteMesure => text()();
  RealColumn get odometreDepart => real().nullable()();
  
  // Photos (chemins locaux en JSON)
  TextColumn get photosPaths => text().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}
```

#### 5.2.6 Table Dechargements
Mapping Odoo: sil.dechargement
```dart
// filepath: lib/database/model/dechargement_table.dart
import 'package:drift/drift.dart';

class Dechargements extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Relations
  IntColumn get voyageId => integer()();
  IntColumn get agenceId => integer().nullable()();
  IntColumn get familleProduitId => integer().nullable()();
  
  // Localisation
  TextColumn get zoneDechargement => text().nullable()();
  
  // Dates
  DateTimeColumn get dateDechargement => dateTime()();
  DateTimeColumn get dateDebutReelle => dateTime().nullable()();
  DateTimeColumn get dateFinReelle => dateTime().nullable()();
  
  // Quantités
  RealColumn get valeurDecharge => real()();
  TextColumn get uniteMesure => text()();
  RealColumn get odometreArrivee => real().nullable()();
  
  // Photos (chemins locaux en JSON)
  TextColumn get photosPaths => text().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
  TextColumn get notes => text().nullable()();
}
```

#### 5.2.7 Table Documents
Mapping Odoo: sil.document
```dart
// filepath: lib/database/model/document_table.dart
import 'package:drift/drift.dart';

class Documents extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get localUuid => text().nullable()();
  IntColumn get serverId => integer().nullable()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Type et statut
  TextColumn get typeDocument => text()();
  TextColumn get status => text()();
  
  // Relations
  IntColumn get vehicleId => integer().nullable()();
  IntColumn get partnerId => integer().nullable()();
  
  // Dates
  DateTimeColumn get dateEmission => dateTime().nullable()();
  DateTimeColumn get dateExpiration => dateTime().nullable()();
  IntColumn get delaisAlert => integer().nullable()();
  BoolColumn get isBlocking => boolean().withDefault(const Constant(false))();
  
  // Fichier (chemin local)
  TextColumn get fichierPath => text().nullable()();
  TextColumn get nomFichier => text().nullable()();
  
  // Synchronisation
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}
```

#### 5.2.8 Table Vehicles
Mapping Odoo: fleet.vehicle
```dart
// filepath: lib/database/model/vehicle_table.dart
import 'package:drift/drift.dart';

class Vehicles extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serverId => integer()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Identification
  TextColumn get licensePlate => text().nullable()();
  TextColumn get typeVehicule => text().nullable()();
  TextColumn get typeCarrosserie => text().nullable()();
  
  // Caractéristiques
  RealColumn get ptac => real().nullable()();
  RealColumn get tonnage => real().nullable()();
  RealColumn get consommation100km => real().nullable()();
  RealColumn get capaciteReservoir => real().nullable()();
  
  // Statut
  TextColumn get disponibilite => text().nullable()();
  RealColumn get odometer => real().nullable()();
  
  // Chauffeur
  IntColumn get driverId => integer().nullable()();
  TextColumn get driverName => text().nullable()();
  
  // Synchronisation
  DateTimeColumn get lastSync => dateTime().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}
```

#### 5.2.9 Table Partners (Contacts)
Mapping Odoo: res.partner
```dart
// filepath: lib/database/model/partner_table.dart
import 'package:drift/drift.dart';

class Partners extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get serverId => integer()();
  TextColumn get name => text()();
  DateTimeColumn get writeDate => dateTime().nullable()();
  
  // Type
  BoolColumn get isEmployeLogistique => boolean().withDefault(const Constant(false))();
  TextColumn get roleLogistique => text().nullable()();
  BoolColumn get isClient => boolean().withDefault(const Constant(false))();
  BoolColumn get isTransporteur => boolean().withDefault(const Constant(false))();
  
  // Contacts
  TextColumn get telephoneLogistique => text().nullable()();
  TextColumn get emailLogistique => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get email => text().nullable()();
  
  // Synchronisation
  DateTimeColumn get lastSync => dateTime().nullable()();
  BoolColumn get active => boolean().withDefault(const Constant(true))();
}
```

#### 5.2.10 Table SyncQueue (Queue de synchronisation)
Mapping Odoo: Local uniquement (pas de modèle Odoo)
```dart
// filepath: lib/database/model/sync_queue_table.dart
import 'package:drift/drift.dart';

class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  // Opération
  TextColumn get operation => text()(); // 'create', 'update', 'delete'
  TextColumn get modelName => text()();
  TextColumn get localUuid => text()();
  IntColumn get serverId => integer().nullable()();
  
  // Payload JSON
  TextColumn get payload => text()();
  
  // Gestion des erreurs
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text()(); // 'pending', 'uploading', 'error', 'synced'
  TextColumn get errorMessage => text().nullable()();
  
  // Priorité
  IntColumn get priority => integer().withDefault(const Constant(0))(); // 0=normal, 1=high, 2=urgent
  
  // Dates
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();
}
```

#### 5.2.11 Table PositionsGPS
Mapping Odoo: Local uniquement (pas de modèle Odoo)
```dart
// filepath: lib/database/model/position_gps_table.dart
import 'package:drift/drift.dart';

class PositionsGPS extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  // Relations
  IntColumn get voyageId => integer().nullable()();
  IntColumn get vehicleId => integer().nullable()();
  
  // Coordonnées
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get altitude => real().nullable()();
  RealColumn get vitesse => real().nullable()();
  RealColumn get accuracy => real().nullable()();
  
  // Date et synchronisation
  DateTimeColumn get timestamp => dateTime()();
  BoolColumn get synced => boolean().withDefault(const Constant(false))();
}
```

#### 5.2.12 Table SyncMetadata (Métadonnées de synchronisation)
Mapping Odoo: Local uniquement (pas de modèle Odoo)
```dart
// filepath: lib/database/model/sync_metadata_table.dart
import 'package:drift/drift.dart';

class SyncMetadata extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  // Modèle et dernière sync
  TextColumn get modelName => text()();
  DateTimeColumn get lastSyncTime => dateTime()();
  DateTimeColumn get lastSuccessfulSync => dateTime().nullable()();
  
  // Statistiques
  IntColumn get recordsCount => integer().withDefault(const Constant(0))();
  IntColumn get pendingCount => integer().withDefault(const Constant(0))();
  IntColumn get errorCount => integer().withDefault(const Constant(0))();
  
  // Métadonnées
  TextColumn get syncStatus => text().nullable()(); // 'idle', 'syncing', 'error'
  TextColumn get lastError => text().nullable()();
  
  @override
  Set<Column> get primaryKey => {modelName};
}
```

### 5.3 Base de données Drift principale

```dart
// filepath: lib/core/database/app_database.dart
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'dart:io';

import 'tables/voyage_table.dart';
import 'tables/reservation_table.dart';
import 'tables/incident_table.dart';
import 'tables/depense_table.dart';
import 'tables/chargement_table.dart';
import 'tables/dechargement_table.dart';
import 'tables/document_table.dart';
import 'tables/vehicle_table.dart';
import 'tables/partner_table.dart';
import 'tables/sync_queue_table.dart';
import 'tables/position_gps_table.dart';
import 'tables/sync_metadata_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Voyages,
  Reservations,
  Incidents,
  Depenses,
  Chargements,
  Dechargements,
  Documents,
  Vehicles,
  Partners,
  SyncQueue,
  PositionsGPS,
  SyncMetadata,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
  
  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (Migrator m) async {
      await m.createAll();
      
      // Indexes pour améliorer les performances des recherches
      await customStatement('''
        CREATE INDEX idx_voyages_status ON voyages(status);
        CREATE INDEX idx_voyages_synced ON voyages(synced);
        CREATE INDEX idx_voyages_chauffeur ON voyages(chauffeur_id);
        
        CREATE INDEX idx_reservations_status ON reservations(status);
        CREATE INDEX idx_reservations_dates ON reservations(date_debut, date_fin);
        CREATE INDEX idx_reservations_chauffeur ON reservations(chauffeur_id);
        
        CREATE INDEX idx_incidents_synced ON incidents(synced);
        CREATE INDEX idx_incidents_voyage ON incidents(voyage_id);
        
        CREATE INDEX idx_depenses_synced ON depenses(synced);
        CREATE INDEX idx_depenses_voyage ON depenses(voyage_id);
        
        CREATE INDEX idx_sync_queue_status ON sync_queue(status, priority);
        CREATE INDEX idx_sync_queue_model ON sync_queue(model_name);
        
        CREATE INDEX idx_positions_gps_voyage ON positions_gps(voyage_id);
        CREATE INDEX idx_positions_gps_synced ON positions_gps(synced);
      ''');
    },
    onUpgrade: (Migrator m, int from, int to) async {
      // Migrations futures
      if (from < 2) {
        // Exemple : await m.addColumn(voyages, voyages.newColumn);
      }
    },
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'logistique_tms.db'));
    return NativeDatabase(file);
  });
}
```

---

## 6. API ET INTÉGRATION

### 6.1 Service Odoo avec Dio

```dart
// filepath: lib/core/services/odoo_service.dart
import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class OdooService {
  final Dio _dio;
  final FlutterSecureStorage _storage;
  
  OdooService() : _dio = Dio(), _storage = const FlutterSecureStorage() {
    _dio.options.baseUrl = 'http://162.19.169.28:12169';
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
  }
  
  Future<Map<String, dynamic>> authenticate(String db, String login, String password) async {
    final response = await _dio.post('/web/session/authenticate', data: {
      'jsonrpc': '2.0',
      'method': 'call',
      'params': {
        'db': db,
        'login': login,
        'password': password,
      }
    });
    
    // Stocker le JWT/session
    final sessionId = response.data['result']['session_id'];
    await _storage.write(key: 'session_id', value: sessionId);
    
    return response.data['result'];
  }
  
  Future<List<dynamic>> searchRead(String model, List<dynamic> domain, 
      {List<String>? fields, int? limit}) async {
    final sessionId = await _storage.read(key: 'session_id');
    
    final response = await _dio.post('/jsonrpc', 
      data: {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': model,
          'method': 'search_read',
          'args': [domain],
          'kwargs': {
            if (fields != null) 'fields': fields,
            if (limit != null) 'limit': limit,
          }
        }
      },
      options: Options(headers: {'Cookie': 'session_id=$sessionId'})
    );
    
    return response.data['result'];
  }
  
  Future<int> create(String model, Map<String, dynamic> values) async {
    final sessionId = await _storage.read(key: 'session_id');
    
    final response = await _dio.post('/jsonrpc',
      data: {
        'jsonrpc': '2.0',
        'method': 'call',
        'params': {
          'model': model,
          'method': 'create',
          'args': [values],
        }
      },
      options: Options(headers: {'Cookie': 'session_id=$sessionId'})
    );
    
    return response.data['result'];
  }
  
  // ... autres méthodes (write, unlink, etc.)
}
```

### 6.2 Service de synchronisation

```dart
// filepath: lib/core/services/sync_service.dart
import 'package:drift/drift.dart';
import '../database/app_database.dart';
import 'odoo_service.dart';

class SyncService {
  final AppDatabase _db;
  final OdooService _odoo;
  
  SyncService(this._db, this._odoo);
  
  Future<void> syncVoyages() async {
    // 1. Pull : récupérer les modifications serveur
    final lastSync = await _getLastSyncTime('voyage');
    final serverRecords = await _odoo.searchRead(
      'sil.voyage',
      [['write_date', '>', lastSync.toIso8601String()]],
      fields: ['id', 'name', 'status', 'write_date', 'local_uuid', /* ... */],
    );
    
    // 2. Upsert dans la DB locale
    for (final record in serverRecords) {
      await _db.into(_db.voyages).insertOnConflictUpdate(
        VoyagesCompanion(
          serverId: Value(record['id']),
          name: Value(record['name']),
          status: Value(record['status']),
          writeDate: Value(DateTime.parse(record['write_date'])),
          synced: const Value(true),
          // ... mapping complet
        ),
      );
    }
    
    // 3. Push : envoyer les modifications locales
    final pendingRecords = await (_db.select(_db.voyages)
          ..where((t) => t.synced.equals(false))).get();
    
    for (final local in pendingRecords) {
      try {
        if (local.serverId == null) {
          // Create
          final serverId = await _odoo.create('sil.voyage', {
            'local_uuid': local.localUuid,
            'name': local.name,
            'status': local.status,
            // ... autres champs
          });
          
          // Mettre à jour avec serverId
          await (_db.update(_db.voyages)..where((t) => t.id.equals(local.id)))
              .write(VoyagesCompanion(
                serverId: Value(serverId),
                synced: const Value(true),
              ));
        } else {
          // Update
          await _odoo.write('sil.voyage', [local.serverId!], {
            'name': local.name,
            'status': local.status,
            // ... modifications
          });
          
          await (_db.update(_db.voyages)..where((t) => t.id.equals(local.id)))
              .write(const VoyagesCompanion(synced: Value(true)));
        }
      } catch (e) {
        // Gérer les conflits/erreurs
        print('Erreur sync voyage ${local.name}: $e');
      }
    }
    
    // 4. Mettre à jour le timestamp de dernière sync
    await _setLastSyncTime('voyage', DateTime.now());
  }
  
  Future<DateTime> _getLastSyncTime(String model) async {
    // Implémenter lecture depuis shared_preferences ou DB
    return DateTime(2000); // Placeholder
  }
  
  Future<void> _setLastSyncTime(String model, DateTime time) async {
    // Implémenter écriture dans shared_preferences ou DB
  }
}
```

---

## 7. INTERFACE UTILISATEUR

### 7.1 Principes de design Flutter
- **Material Design 3** : Utilisation des widgets Material 3
- **Adaptive design** : Adaptation iOS (Cupertino) si nécessaire
- **Responsive** : LayoutBuilder et MediaQuery pour différentes tailles
- **Theming** : ThemeData personnalisé (clair/sombre)
- **Accessibilité** : Semantic widgets et contraste WCAG

### 7.2 Navigation Flutter
- **GoRouter** ou **Navigator 2.0** pour routing déclaratif
- **Drawer** pour menu principal
- **BottomNavigationBar** pour navigation rapide

```dart
// filepath: lib/config/routes.dart
import 'package:go_router/go_router.dart';

final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/vehicle',
      builder: (context, state) => const VehicleScreen(),
    ),
    GoRoute(
      path: '/planning',
      builder: (context, state) => const PlanningScreen(),
    ),
    GoRoute(
      path: '/voyage/:id',
      builder: (context, state) {
        final id = int.parse(state.pathParameters['id']!);
        return VoyageDetailScreen(voyageId: id);
      },
    ),
    // ... autres routes
  ],
);
```

### 7.3 Widgets personnalisés

```dart
// filepath: lib/shared/widgets/big_action_button.dart
import 'package:flutter/material.dart';

class BigActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;
  final IconData? icon;
  
  const BigActionButton({
    Key? key,
    required this.label,
    required this.onPressed,
    required this.color,
    this.icon,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: icon != null ? Icon(icon, size: 28) : const SizedBox.shrink(),
        label: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
```

---

## 8. SÉCURITÉ ET AUTHENTIFICATION

### 8.1 Authentification Flutter
- **flutter_secure_storage** : Stockage sécurisé du JWT/session
- **Session timeout** : Timer automatique avec Provider/Riverpod
- **Biométrie** : local_auth pour empreinte/Face ID (optionnel)

```dart
// filepath: lib/core/services/auth_service.dart
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'odoo_service.dart';

class AuthService {
  final OdooService _odoo;
  final FlutterSecureStorage _storage;
  
  AuthService(this._odoo) : _storage = const FlutterSecureStorage();
  
  Future<bool> login(String db, String login, String password) async {
    try {
      final result = await _odoo.authenticate(db, login, password);
      await _storage.write(key: 'user_id', value: result['uid'].toString());
      await _storage.write(key: 'username', value: result['username']);
      return true;
    } catch (e) {
      return false;
    }
  }
  
  Future<bool> isAuthenticated() async {
    final sessionId = await _storage.read(key: 'session_id');
    return sessionId != null;
  }
  
  Future<void> logout() async {
    await _storage.deleteAll();
  }
}
```

---

## 9. FONCTIONNEMENT HORS LIGNE

### 9.1 Stratégie offline-first avec Drift
- **Drift** : Base de données réactive avec Stream
- **Queue de synchronisation** : Table dédiée dans Drift
- **Background sync** : WorkManager (Android) / Background Fetch (iOS)

```dart
// filepath: lib/database/model/sync_queue_table.dart
import 'package:drift/drift.dart';

class SyncQueue extends Table {
  IntColumn get id => integer().autoIncrement()();
  
  // Opération
  TextColumn get operation => text()(); // 'create', 'update', 'delete'
  TextColumn get modelName => text()();
  TextColumn get localUuid => text()();
  IntColumn get serverId => integer().nullable()();
  
  // Payload JSON
  TextColumn get payload => text()();
  
  // Gestion des erreurs
  IntColumn get retryCount => integer().withDefault(const Constant(0))();
  TextColumn get status => text()(); // 'pending', 'uploading', 'error', 'synced'
  TextColumn get errorMessage => text().nullable()();
  
  // Priorité
  IntColumn get priority => integer().withDefault(const Constant(0))(); // 0=normal, 1=high, 2=urgent
  
  // Dates
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();
}
```

---

## 10. CONFIGURATION ET DÉPLOIEMENT

### 10.1 Configuration Flutter
- **Environnements** : dev, staging, production avec flavors
- **Configuration fichiers** :
  - `android/app/build.gradle` : versionCode, versionName
  - `ios/Runner/Info.plist` : CFBundleVersion
  - `.env` files : Variables d'environnement

### 10.2 Build et déploiement
```bash
# Android APK
flutter build apk --release --split-per-abi

# Android App Bundle (pour Play Store)
flutter build appbundle --release

# iOS (nécessite Mac avec Xcode)
flutter build ios --release

# Obfuscation pour production
flutter build apk --release --obfuscate --split-debug-info=build/debug-info
```

### 10.3 CI/CD avec GitHub Actions / Codemagic
- **Tests automatisés** : `flutter test`
- **Analyse statique** : `flutter analyze`
- **Build automatique** : APK/IPA sur commit
- **Déploiement** : Firebase App Distribution ou stores

---

## 11. PLAN DE DÉVELOPPEMENT

### 11.1 Phase 1 - Setup et fondations (2 semaines)
- Configuration projet Flutter
- Architecture de base (Provider/Riverpod)
- Database Drift avec tables principales
- Services Odoo et Auth
- Écrans de login et home

### 11.2 Phase 2 - Fonctionnalités core (4 semaines)
- Module Véhicule
- Module Planning (sil.reservation)
- Module Voyage avec actions (Démarrer/Arrivée)
- Module Chargement/Déchargement
- Géolocalisation GPS

### 11.3 Phase 3 - Fonctionnalités avancées (3 semaines)
- Module Incident avec photos
- Module Dépense avec justificatifs
- Module Documents & Alertes
- Notifications push (Firebase)
- Synchronisation offline robuste

### 11.4 Phase 4 - Polish et tests (2 semaines)
- UI/UX refinement
- Tests unitaires et d'intégration
- Performance optimization
- Documentation utilisateur
- Déploiement beta (TestFlight/Play Console)

---

## 12. CRITÈRES D'ACCEPTATION

### 12.1 Fonctionnels
- ✅ Authentification avec paramètres Odoo configurables
- ✅ Affichage véhicule assigné avec informations complètes
- ✅ Accès planning chauffeur (sil.reservation) avec filtres
- ✅ Gestion voyage (Démarrer/Arrivée/Retour) avec odomètre
- ✅ Chargement/Déchargement avec photos et quantités
- ✅ Signalement incidents géolocalisés avec photos obligatoires
- ✅ Saisie dépenses avec justificatifs
- ✅ Documents véhicule/chauffeur avec alertes d'expiration
- ✅ Notifications push pour alertes critiques
- ✅ Synchronisation bidirectionnelle offline/online
- ✅ Navigation GPS intégrée

### 12.2 Techniques Flutter
- ✅ Build Android/iOS successful
- ✅ Taille APK < 50 MB (avec split-per-abi)
- ✅ Temps de démarrage < 3 secondes
- ✅ Fonctionnement stable hors ligne avec Drift
- ✅ Synchronisation automatique en arrière-plan
- ✅ Interface Material Design 3 responsive
- ✅ Gestion mémoire < 200 MB
- ✅ Sécurité : HTTPS, flutter_secure_storage
- ✅ Tests unitaires coverage > 70%

### 12.3 UX/UI
- ✅ Interface intuitive et fluide (60 FPS)
- ✅ Boutons d'action larges et accessibles
- ✅ Messages d'erreur clairs avec actions de retry
- ✅ Indicateurs de statut de synchronisation visibles
- ✅ Support thème clair/sombre
- ✅ Animations Material Design cohérentes

---

**Document approuvé par :**
- **Direction SOREPCO SA**
- **MAVOU CONSULTING**
- **Date :** Décembre 2024
- **Framework :** Flutter 3.x
