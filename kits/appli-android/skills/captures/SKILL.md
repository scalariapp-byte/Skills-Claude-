---
name: captures
description: Générer ou mettre à jour les captures d'écran de l'appli Android (tests Roborazzi rendus sur la JVM, modes clair/sombre/AMOLED), pour le README, le site ou le Play Store. À utiliser quand on demande des captures, screenshots, images de l'appli, ou après un changement visuel.
argument-hint: "[écran à ajouter] [readme|site|play-store]"
---
Demande : $ARGUMENTS

Les captures viennent de `app/src/test/java/<package>/ScreenshotTest.kt` (Robolectric + Roborazzi, données fictives, sans téléphone). Fichiers produits : `app/screenshots/NN_nom.png`. La CI les génère à chaque push et les publie sur la branche `screenshots`.

## 1. Ajouter un écran (si demandé)
- Rendre le **contenu** de l'écran (composable sans ViewModel, ex. `HomeContent`, `AnalyzerContent`) avec des données fictives réalistes en français, dans `FichiersTheme` (ou le thème de l'appli).
- Ajouter `@Test fun <nom>() = capture("NN_nom_en_francais") { … }`, avec le numéro suivant ; variante `dark = true` ou `mode = ThemeMode.BLACK` si utile.
- Si le composable n'est pas accessible (privé, lié au ViewModel) : extraire la partie affichage en `…Content(state, actions)` sans changer le comportement.

## 2. Générer
- SDK Android présent : `./gradlew --no-daemon recordRoborazziDebug 2>&1 | tail -30`.
- Sinon : pousser, attendre la fin du job « screenshots » de la CI (voir `verif-android`), puis récupérer les images : `git fetch origin screenshots --depth=1 && git archive FETCH_HEAD | tar -x -C <dossier temporaire>`.
- Regarder les images (outil de lecture d'image) : texte coupé, chevauchements, contraste en mode sombre, données fictives crédibles. Corriger et régénérer si besoin.

## 3. Utiliser
- `readme` : mettre 2 à 4 captures (accueil clair, explorateur sombre…) dans `docs/captures/` et les afficher en haut du README.
- `site` : copier les captures choisies dans le dépôt du site (ex. `assets/` du site GitHub Pages), en WebP ou PNG compressé, largeur ~ 540 px, et les référencer dans la page de l'appli.
- `play-store` : format portrait 9:16, 1080 × 1920 minimum, 2 à 8 images, sans cadre de téléphone obligatoire ; lister lesquelles prendre et dans quel ordre.

Ne jamais committer `app/screenshots/` dans la branche principale (c'est un résultat de build) sauf si demandé.

Réponse : la liste des captures (nom → ce qu'elle montre) et où elles ont été mises.
