---
name: perf-android
description: Trouver et corriger ce qui rend une appli Android lente ou lourde (démarrage, listes qui saccadent, recompositions Compose, travail sur le thread principal, mémoire, batterie, taille de l'APK). À utiliser quand l'appli « rame », démarre lentement, chauffe, consomme, ou avant une release.
argument-hint: "[demarrage | listes | memoire | batterie | taille | tout]"
---
Demande : $ARGUMENTS

Analyse du code (pas besoin de téléphone). Chaque problème doit être concret : fichier:ligne, pourquoi c'est lent, gain attendu, correction. Classer par gain / effort. Ne corriger qu'après accord, une chose à la fois, avec `verif-android` après chaque correction.

## demarrage
- `Application.onCreate` et `MainActivity.onCreate` : tout ce qui lit des fichiers, la base, DataStore, le réseau ou initialise une grosse bibliothèque (lecteur vidéo, PDF, VLC…) → le rendre paresseux (`by lazy`) ou le décaler (coroutine, WorkManager).
- Premier écran : données affichées tout de suite depuis un cache, le reste chargé après.
- Profil de démarrage (`baseline-prof.txt`, `profileinstaller`) présent et à jour avec les écrans actuels.
- `runBlocking`, `.first()` sur DataStore, `SharedPreferences.commit()` au démarrage.

## listes (Compose)
- `LazyColumn`/`LazyVerticalGrid` : `key = { it.path }` et `contentType` présents.
- Calculs dans les items (tri, format de taille/date, `File.length()`, `listFiles()`, décodage d'image) → les faire une fois, hors composition (`remember(key)`, ViewModel, `Dispatchers.IO`).
- Paramètres instables (classes `data` avec `List`, lambdas recréées) qui forcent les recompositions : `@Immutable`/`@Stable`, `ImmutableList`, lambdas mémorisées, `derivedStateOf` pour un état dérivé du défilement.
- Lecture d'état trop haut (ex. `scrollState.value` lu dans le parent) → déplacer dans un lambda (`Modifier.offset { }`, `graphicsLayer { }`).
- Vignettes : Coil avec taille demandée (`size`), cache mémoire et disque, pas de bitmap pleine résolution.

## Thread principal
`File`, `ContentResolver`, `MediaStore`, `ZipFile`, `PdfRenderer`, JSON, regex lourdes, `Bitmap.decode*` appelés hors `Dispatchers.IO`/`Default`. Proposer d'activer `StrictMode` en debug pour les voir (code prêt à coller).

## memoire
Bitmaps non recyclés ou gardés dans un objet statique, `Context` d'activité gardé dans un singleton, listeners/receivers jamais retirés, flux (`InputStream`) non fermés (`use { }`), caches sans limite, copies complètes de fichiers en mémoire (`readBytes()` sur un gros fichier).

## batterie
Travaux périodiques trop fréquents (WorkManager : contraintes réseau/charge), wakelocks, services au premier plan qui restent actifs, `while(true)` / polling, localisation ou capteurs non arrêtés.

## taille
- `isMinifyEnabled` + `isShrinkResources` en release ; règles ProGuard trop larges (`-keep class **`).
- Bibliothèques natives lourdes (VLC, FFmpeg) : APK par architecture (`splits.abi`) ou App Bundle.
- Images PNG → WebP, polices et ressources inutilisées, bibliothèques importées pour une seule fonction.
- Si un build est possible : `./gradlew assembleRelease` puis lister les plus gros fichiers de l'APK (`unzip -lv app-*.apk | sort -k1 -n -r | head -20`).

Réponse : tableau (problème, fichier:ligne, gain, effort), puis les 3 corrections à faire en premier.
