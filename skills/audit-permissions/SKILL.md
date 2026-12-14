---
name: audit-permissions
description: Auditer les autorisations Android d'une appli (AndroidManifest, code qui les demande, règles du Play Store) et signaler ce qui est inutile, mal justifié ou bloquant pour une publication. À utiliser quand on parle de permissions, de Play Store, de refus Google, ou avant une publication.
argument-hint: "[play-store]"
---
Demande : $ARGUMENTS

Ne rien modifier sans accord : c'est un audit. Lire `app/src/main/AndroidManifest.xml`, `app/build.gradle.kts` (minSdk, targetSdk) et les dépendances (leurs manifestes fusionnés ajoutent des permissions : si un build est possible, lire `app/build/intermediates/merged_manifest/release/**/AndroidManifest.xml`).

## Pour chaque permission
Trouver où elle sert : `grep -rn "<NOM>\|Settings.ACTION_…\|requestPermissions\|checkSelfPermission" app/src/main/java`. Remplir :

| Permission | Utilisée où | Justifiée ? | Risque Play Store | Action proposée |

## Points à contrôler (gestionnaire de fichiers)
- `MANAGE_EXTERNAL_STORAGE` : demandée via `ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION`, écran d'explication avant, l'appli ne plante pas si refusée. Play Store : formulaire de déclaration « gestionnaire de fichiers » obligatoire.
- `READ/WRITE_EXTERNAL_STORAGE` : bien limitées par `maxSdkVersion` (32 / 29).
- `QUERY_ALL_PACKAGES` : très surveillée par Google ; vérifier si un bloc `<queries>` ciblé suffit.
- `REQUEST_INSTALL_PACKAGES` / `REQUEST_DELETE_PACKAGES` : déclaration Play Store ; justifiées seulement si l'appli installe/désinstalle vraiment.
- `INTERNET` : à quoi sert le réseau (mises à jour, transfert Wi-Fi local) ; cohérent avec le README et la fiche de confidentialité.
- `FOREGROUND_SERVICE_*` : chaque service a son `foregroundServiceType` correspondant (Android 14+ plante sinon).
- `POST_NOTIFICATIONS` : demandée au moment utile sur Android 13+.
- Bluetooth, caméra, localisation : absentes si l'appli passe par des Intents système (ex. envoi Bluetooth via le partage).
- Composants `exported="true"` : nécessaires ? protégés ? `FileProvider` avec `exported="false"` et chemins de `res/xml/file_paths.xml` aussi étroits que possible.
- `allowBackup`, `requestLegacyExternalStorage` (sans effet à partir de targetSdk 30 : peut rester pour Android 10).
- Mise à jour hors Play Store (téléchargement d'APK depuis GitHub) : interdite par les règles du Play Store → la désactiver dans une variante Play.

Avec l'argument `play-store` : ajouter la liste des déclarations à remplir dans la Play Console et un brouillon de texte de justification pour chacune.

Réponse : le tableau, puis les actions classées (bloquant / conseillé / ok).
