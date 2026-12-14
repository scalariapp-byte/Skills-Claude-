---
name: traduction
description: Traduire une appli Android (Kotlin, Jetpack Compose) : sortir les textes écrits en dur vers res/values/strings.xml, puis créer les traductions (values-en, values-es…). À utiliser quand on demande de traduire l'appli, d'ajouter une langue, ou de « passer les textes dans strings.xml ».
argument-hint: "[extraire] [en es de it pt …] [fichier ou dossier]"
---
Demande : $ARGUMENTS

`extraire` seul : sortir les textes sans traduire. Des codes de langue : traduire (et extraire d'abord ce qui reste en dur). Un fichier/dossier : se limiter à lui. Sans rien : extraire puis proposer l'anglais.

## 1. État des lieux
- Compter les textes en dur : `grep -rn 'Text("\|text = "\|label = "\|title = "\|contentDescription = "\|Toast.makeText(.*"' app/src/main/java | wc -l`, et lister les fichiers les plus touchés.
- Lire `res/values/strings.xml` et les dossiers `values-*` existants.
- Annoncer le plan (nombre de textes, fichiers, langues) avant de modifier en masse ; travailler **fichier par fichier**, en commençant par les écrans les plus visibles.

## 2. Extraire vers strings.xml
- Clé en anglais, en snake_case, préfixée par l'écran : `home_recent_files`, `browser_delete_confirm`, `common_cancel`. Réutiliser les clés communes (Annuler, OK, Supprimer…) au lieu de dupliquer.
- Compose : `Text(stringResource(R.string.x))` ; hors Compose : `context.getString(R.string.x)`. Dans un ViewModel, garder un `@StringRes Int` et résoudre dans l'UI.
- Valeurs variables : `%1$s`, `%1$d` (jamais de concaténation : l'ordre des mots change selon la langue) → `stringResource(R.string.x, nom)`.
- Pluriels : `<plurals>` + `pluralStringResource(R.plurals.files_count, n, n)` (« 1 fichier », « 3 fichiers »).
- Échapper `'` en `\'`, `"` en `\"` ; `…` (un seul caractère) plutôt que `...`.
- **Ne pas extraire** : clés techniques, extensions de fichiers, types MIME, noms de formats, URLs, textes de logs, noms de marque.
- Après chaque fichier : compiler (skill `verif-android rapide`).

## 3. Traduire
- Créer `res/values-<code>/strings.xml` avec **toutes** les clés, dans le même ordre.
- Traduction naturelle pour un utilisateur de téléphone, pas mot à mot ; mêmes `%1$s` et mêmes formes de pluriel que la langue l'exige (l'anglais : one/other ; le polonais, le russe : few/many…).
- Textes courts sur les boutons (vérifier qu'un texte allemand ne déborde pas : signaler ceux de plus de ~20 caractères dans un bouton).
- Garder le même tutoiement/vouvoiement que la langue d'origine quand la langue le distingue.
- Ajouter `res/xml/locales_config.xml` (liste des langues) et `android:localeConfig="@xml/locales_config"` dans `<application>` : la langue de l'appli se choisit alors dans les réglages Android 13+.
- Si l'appli a des textes ailleurs (aide intégrée, README, fiche Play Store) : le signaler et proposer de les traduire aussi.

## 4. Vérifier
- Clés manquantes ou en trop entre `values` et chaque `values-xx` (script rapide avec `grep -o 'name="[^"]*"'` + `comm`).
- Lint : `MissingTranslation`, `StringFormatMatches`, `PluralsCandidate` (skill `verif-android complet`).
- Si le skill `captures` est disponible : proposer une capture en anglais pour contrôler les débordements.

Réponse : nombre de textes extraits, langues ajoutées, fichiers modifiés, et ce qui reste en dur volontairement.
