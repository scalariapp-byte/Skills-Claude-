---
name: audit-securite-fichiers
description: Audit de sécurité ciblé d'une appli qui manipule des fichiers (gestionnaire de fichiers Android) : archives, chemins, partage, serveur local, coffre chiffré, mises à jour, données personnelles. À utiliser quand on demande un audit de sécurité, avant une release, ou après avoir touché à ces parties.
argument-hint: "[tout|diff|archives|wifi|coffre|maj]"
---
Demande : $ARGUMENTS

`diff` (défaut si la branche a des modifs) : seulement les fichiers changés depuis la branche principale. `tout` : toute l'appli. Sinon le thème donné.

Lire le code, ne rien modifier sans accord. Chaque problème doit être **démontré** (fichier:ligne + scénario concret : quelle entrée → quel effet). Pas de liste générique.

## Points à vérifier
**Archives** (`ArchiveExtractor`, ZIP, 7z, RAR, TAR)
- Zip-slip : chaque entrée résolue par `canonicalPath` et vérifiée sous le dossier cible, pour **tous** les formats ; liens symboliques dans les TAR.
- Bombe de décompression : taille totale / nombre d'entrées limités, espace libre vérifié.
- Noms d'entrée avec `..`, chemin absolu, caractères de contrôle.

**Opérations sur fichiers** (`FileOps`, `TrashManager`, `OperationManager`)
- Copie/déplacement d'un dossier dans lui-même ; écrasement silencieux ; suivi de liens symboliques.
- Enregistrement atomique (fichier temporaire + renommage) ; pas de perte si l'appli est tuée en cours.
- Corbeille : restauration impossible hors de l'emplacement d'origine.

**Transfert Wi-Fi** (`WifiTransfer`)
- Jeton secret long, aléatoire (`SecureRandom`), comparé en temps constant, exigé sur chaque requête.
- Écoute seulement sur l'IP du réseau local, arrêt à la fermeture, pas d'accès hors des fichiers choisis (traversée de chemin dans l'URL).
- Envoi : nom de fichier nettoyé, taille limitée, pas d'écrasement ; protection XSS de la page HTML (noms de fichiers échappés).

**Coffre-fort** (`vault/`)
- Clé dans Android Keystore ou dérivée du code (PBKDF2/Argon2, sel, itérations suffisantes) ; AES-GCM avec IV unique.
- Pas de copie en clair laissée (cache, vignettes, fichiers temporaires de partage) ; limitation des essais de code.

**Partage et Intents** : `FileProvider` (chemins de `file_paths.xml` trop larges ?), droits d'URI temporaires, composants exportés, Intents implicites contenant des données privées.

**Mises à jour** (`UpdateManager`) : HTTPS uniquement, APK téléchargé vérifié (même signature que l'appli installée, ou SHA-256 de `SHA256SUMS.txt`) avant installation.

**Vie privée** : suppression des données GPS (EXIF) sur les copies partagées ; rapport de plantage (`CrashReporter`) envoyé seulement avec accord et sans chemins personnels ; journaux (`Log.d`) sans données sensibles en release.

**Documents** : analyseurs XML (docx, xlsx, odt, epub) protégés contre XXE / entités externes ; WebView (si utilisée) sans JavaScript ni accès fichier inutile.

## Réponse
Pour chaque problème : gravité (critique / élevée / moyenne / faible), fichier:ligne, scénario, correction proposée. Terminer par ce qui a été vérifié et trouvé sain. Proposer d'appliquer les corrections une par une, chacune suivie de `verif-android`.
