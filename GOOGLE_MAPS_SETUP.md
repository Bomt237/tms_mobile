# Configuration de la clé API Google Maps

## Problème
L'application nécessite une clé API Google Maps pour afficher les cartes et la navigation.

## Solution

### 1. Obtenir une clé API Google Maps

1. Allez sur [Google Cloud Console](https://console.cloud.google.com/)
2. Créez un nouveau projet ou sélectionnez un projet existant
3. Activez l'API "Maps SDK for Android" pour votre projet
4. Créez une clé API :
   - Allez dans "APIs & Services" > "Credentials"
   - Cliquez sur "Create Credentials" > "API Key"
   - Copiez la clé API générée

### 2. Configurer la clé dans l'application

1. Ouvrez le fichier `android/app/src/main/res/values/strings.xml`
2. Remplacez `your-api-key` par votre vraie clé API :

```xml
<string name="google_api_key" translatable="false">VOTRE_CLE_API_ICI</string>
```

### 3. Restreindre la clé API (Recommandé)

Pour la sécurité, restreignez votre clé API :
- Dans Google Cloud Console, allez dans "APIs & Services" > "Credentials"
- Cliquez sur votre clé API
- Dans "Application restrictions", sélectionnez "Android apps"
- Ajoutez le nom du package : `com.example.tms_app`
- Ajoutez le SHA-1 de votre certificat de signature

Pour obtenir le SHA-1 :
```bash
# Pour le debug
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# Pour le release
keytool -list -v -keystore votre-keystore.jks -alias votre-alias
```

### 4. Reconstruire l'application

```bash
flutter clean
flutter pub get
flutter run
```

## Note importante

⚠️ **Ne commitez JAMAIS votre clé API dans le dépôt Git !**

Utilisez plutôt :
- Un fichier de configuration local (non versionné)
- Des variables d'environnement
- Un fichier `local.properties` (ajouté au `.gitignore`)

