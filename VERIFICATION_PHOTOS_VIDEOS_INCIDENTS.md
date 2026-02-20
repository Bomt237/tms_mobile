# 🔍 RAPPORT DE VÉRIFICATION - Photos et Vidéos dans les Incidents

**Date**: 17 février 2026  
**Statut**: ⚠️ **INCOHÉRENCES DÉTECTÉES**

---

## 📋 RÉSUMÉ EXÉCUTIF

Les modifications pour inclure des photos et vidéos dans les incidents présentent plusieurs **incohérences critiques** entre:
- Le modèle Odoo (`sil_incident.py`)
- Le modèle Dart (`lib/models/incident.dart`)
- La couche service (`lib/services/odoo_service_clean.dart`)
- La couche provider (`lib/providers/app_provider.dart`)
- Les écrans (ex: `lib/screens/incident_screen.dart`)

---

## 🔴 PROBLÈMES DE COHÉRENCE IDENTIFIÉS

### 1️⃣ **PROBLÈME CRITIQUE: Appel Dupliqué dans incident_screen.dart**

**File**: [lib/screens/incident_screen.dart](lib/screens/incident_screen.dart#L1032-L1038)

```dart
// ❌ PREMIÈRE CRÉATION (sans photos/vidéos)
await provider.createIncident(incidentData);

// ⚠️ DEUXIÈME CRÉATION (avec photos/vidéos) ← DUPLIQUE L'INCIDENT !
await provider.createIncident(
  incidentData,
  photos: _photoFile != null ? [_photoFile!] : [],
  videos: _videoFile != null ? [_videoFile!] : [],
);
```

**Impact**: 
- ✗ Crée **DEUX incidents** au lieu d'UN
- ✗ Le premier sans media, le second avec media
- ✗ Doublon incompréhensible pour l'utilisateur

**Correction requise**: Fusionner en UN SEUL appel avec les paramètres photos/vidéos

---

### 2️⃣ **PROBLÈME MAJEUR: Photos/Vidéos Non Utilisées dans app_provider.dart**

**File**: [lib/providers/app_provider.dart](lib/providers/app_provider.dart#L1098-L1200)

```dart
Future<void> createIncident(Map<String, dynamic> incidentData, {
  List<MediaFile>? photos,      // ← PARAMÈTRE ACCEPTÉ
  List<MediaFile>? videos,       // ← PARAMÈTRE ACCEPTÉ
  // ... mais JAMAIS UTILISÉS dans la fonction !
```

**Observations**:
- ✗ Les paramètres `photos` et `videos` sont **JAMAIS utilisés**
- ✗ Jamais passés à `odoo_service_clean.dart`
- ✗ Les photos/vidéos sont **perdus**
- ✗ Le modèle Incident stocke: `photoPath` (unique), `videoPath` (unique)
  - Mais les photos/vidéos selectionnés par l'utilisateur ne sont pas sauvegardés

**Traçabilité**: 
- Photos/vidéos reçues ✓
- Photos/vidéos utilisées ✗
- Photos/vidéos synchronisées ✗

---

### 3️⃣ **PROBLÈME ARCHITECTURAL: Modèle Incident Limité (Singulier vs Pluriel)**

#### Modèle Odoo (`sil_incident.py`)
```python
# One2many - PLUSIEURS photos
photo_ids = fields.One2many(
    'ir.attachment',
    'res_id',
    domain=[
        ('res_model', '=', 'sil.incident'),
        ('mimetype', 'ilike', 'image')
    ],
    string='Photos'
)

# One2many - PLUSIEURS vidéos  
video_ids = fields.One2many(
    'ir.attachment',
    'res_id',
    domain=[
        ('res_model', '=', 'sil.incident'),
        ('mimetype', 'ilike', 'video')
    ],
    string='Vidéos'
)
```

#### Modèle Dart (`lib/models/incident.dart`)
```dart
// ❌ SINGULIER - une SEULE photo
final String? photoPath;

// ❌ SINGULIER - une SEULE vidéo
final String? videoPath;
```

**Impact**:
- ✗ Odoo supporte N photos/vidéos
- ✗ Dart ne supporte que 1 photo + 1 vidéo MAX
- ✗ **Incompatibilité certaine**
- ✗ Si l'utilisateur sélectionne plusieurs photos: DONNÉES PERDUES

---

### 4️⃣ **PROBLÈME: Fonction createIncident Surchargée**

**File**: [lib/services/odoo_service_clean.dart](lib/services/odoo_service_clean.dart#L4036)

Il existe **DEUX définitions** de `createIncident`:

1. **Version avec photos/vidéos** (ligne 4036)
   ```dart
   Future<bool> createIncident(
     Incident incident, {
       List<MediaFile>? photos,
       List<MediaFile>? videos,
     }) async { ... }
   ```

2. **Version commentée** (ligne 4176, entre `/*` et `*/`)
   ```dart
   // /* ← DÉBUT DU COMMENTAIRE MULTILIGNE
   Future<bool> createIncident(Incident incident) async { ... }
   // */ ← FIN DU COMMENTAIRE MULTILIGNE
   ```

**Problème**:
- ✗ Version 1 n'est JAMAIS appelée du provider
- ✗ Provider appelle une version inexistante (vérifier les appels)
- ✗ Code obsolète qui confond les mainteneurs

---

### 5️⃣ **PROBLÈME: Pas d'Intégration Synchronisation Photos/Vidéos**

**File**: [lib/providers/app_provider.dart](lib/providers/app_provider.dart#L1200-L1230)

```dart
// La queue de sync reçoit:
await SyncService().addToSyncQueue(
  modelName: 'incident',
  recordId: incident.id,
  operation: 'create',
  data: jsonData,  // ← Ne contient que photoPath/videoPath (singulier)
);
```

**Problème**:
- ✗ Les photos/vidéos ne sont JAMAIS ajoutés à la queue de synchronisation
- ✗ Impossible de synchroniser les media vers Odoo
- ✗ Lors de la sync: `photoPath` et `videoPath` restent `null`

---

### 6️⃣ **PROBLÈME: Pas d'Appel à `_uploadAttachment` du Provider**

**File**: [lib/services/odoo_service_clean.dart](lib/services/odoo_service_clean.dart#L4110-L4135)

La fonction `createIncident` version avec photos/vidéos contient le code:

```dart
// 3️⃣ UPLOAD PHOTOS
if (photos != null && photos.isNotEmpty) {
  for (final photo in photos) {
    await _uploadAttachment(
      resId: incidentId,
      file: photo,
      mimetype: 'image/jpeg',  // ← Attention: forçage du type
    );
  }
}

// 4️⃣ UPLOAD VIDEOS
if (videos != null && videos.isNotEmpty) {
  for (final video in videos) {
    await _uploadAttachment(
      resId: incidentId,
      file: video,
      mimetype: 'video/mp4',  // ← Attention: forçage du type
    );
  }
}
```

**Mais** cette fonction **N'EST JAMAIS APPELÉE** du provider!

---

## ✅ VÉRIFICATIONS POSITIVES

### Points Corrects ✓

1. **Modèle Odoo bien structuré**
   - `photo_ids` et `video_ids` sont correctement définis
   - Utilise `ir.attachment` - standard Odoo
   - Domaines de filtrage corrects (mimetype='image' et 'video')

2. **Classe MediaFile appropriée**
   - Structure correcte pour transporter les fichiers
   - Méthode `toOdooPayload()` utile
   - Support du base64encoding

3. **Fonction `_uploadAttachment` bien implémentée**
   - Appel correct à `ir.attachment.create`
   - Base64 encoding correct
   - Mimetypes configurables

---

## 📋 TABLEAU COMPARATIF

| Aspect | Modèle Odoo | Modèle Dart | app_provider | odoo_service_clean |
|--------|-------------|-------------|-------------|--------------------|
| **Photos** | `photo_ids` (1..N) | `photoPath` (0..1) | Accepte List | Supporté ✓ |
| **Vidéos** | `video_ids` (1..N) | `videoPath` (0..1) | Accepte List | Supporté ✓ |
| **Utilisation** | N/A | ✓ | ✗ Pas utilisées | ✓ Mais jamais appelée |
| **Sync** | N/A | Non sync | ✗ Pas passés | ✓ Code existe |

---

## 🛠️ RECOMMANDATIONS DE CORRECTION

### Priorité 1 (CRITIQUE) 🔴

**1. Supprimer l'appel dupliqué dans incident_screen.dart**

```dart
// ❌ AVANT (2 appels)
await provider.createIncident(incidentData);
await provider.createIncident(
  incidentData,
  photos: _photoFile != null ? [_photoFile!] : [],
  videos: _videoFile != null ? [_videoFile!] : [],
);

// ✅ APRÈS (1 seul appel)
await provider.createIncident(
  incidentData,
  photos: _photoFile != null ? [_photoFile!] : [],
  videos: _videoFile != null ? [_videoFile!] : [],
);
```

**2. Passer photos/vidéos du provider à odoo_service_clean**

```dart
// Dans app_provider.dart createIncident()
if (_isConnected) {
  // Transmettre les photos et vidéos
  await _odooService.createIncident(
    incident,
    photos: photos,  // ← Ajouter
    videos: videos,  // ← Ajouter
  );
}
```

### Priorité 2 (MOYEN) 🟡

**3. Restructurer le modèle Incident pour supporter N photos/vidéos**

Considérer:
- Changer `photoPath` (String?) → `photoPaths` (List<String>)
- Changer `videoPath` (String?) → `videoPaths` (List<String>)
- Ou garder singulier MAIS stocker en JSON: `"photo1.jpg,photo2.jpg"`

**4. Nettoyer le code obsolète**

- Supprimer la fonction `createIncident` commentée (ligne 4176-4274)
- Supprimer la vieille implémentation de `createIncident` dans `odoo_service.dart`

### Priorité 3 (AMÉLIORATION) 🟢

**5. Ajouter des tests**

Vérifier:
- [ ] Créer incident avec 1 photo
- [ ] Créer incident avec N photos
- [ ] Créer incident avec vidéo
- [ ] Créer incident avec photos + vidéo
- [ ] Vérifier les mimetypes corrects

---

## 📝 CHECKLIST DE VALIDATION

- [ ] Les appels dupliqués sont fusionnés
- [ ] Les photos/vidéos sont passés du provider au service
- [ ] La fonction `_uploadAttachment` est appelée
- [ ] Les pièces jointes sont créées dans Odoo
- [ ] Les photos et vidéos apparaissent dans les `photo_ids` et `video_ids`
- [ ] Le modèle Dart supporte multiple photos/vidéos (ou bien documenté la limitation)
- [ ] Les tests passent
- [ ] Pas de doublon d'incidents

---

## 🔗 FICHIERS AFFECTÉS

- [lib/screens/incident_screen.dart](lib/screens/incident_screen.dart) - **À corriger**
- [lib/providers/app_provider.dart](lib/providers/app_provider.dart) - **À corriger**
- [lib/services/odoo_service_clean.dart](lib/services/odoo_service_clean.dart) - **Code bon, mal appelé**
- [lib/models/incident.dart](lib/models/incident.dart) - **À évaluer**
- [sil_incident.py](sil_incident.py) - **OK ✓**
- [lib/models/media_file.dart](lib/models/media_file.dart) - **OK ✓**

---

## 📞 CONCLUSION

Le support des **photos et vidéos existe partiellement** mais contient des **incohérences graves**:

1. ✗ **Appel dupliqué** crée des incidents fantômes
2. ✗ **Paramètres inutilisés** perdent les données
3. ✗ **Mismatch singulier/pluriel** entre Odoo et Dart
4. ✗ **Code non appelé** même si implémenté

**Action immédiate**: Les corrections **Priorité 1** doivent être appliquées avant toute utilisation en production.

