---
name: release
description: Sortir une nouvelle version de l'appli Android (numéro de version, README, aide, commit, tag qui déclenche la release GitHub). À utiliser quand on demande « sors la version », « nouvelle version », « release », « publie la v1.x ».
argument-hint: "[patch|minor|major|1.29.0] [résumé des nouveautés]"
---
Demande : $ARGUMENTS

Projet visé : appli Android Kotlin/Compose (ex. Gestionnaire de fichiers). La version est dans `app/build.gradle.kts`, la CI `.github/workflows/android.yml` publie la release GitHub quand un tag `vX.Y.Z` est poussé, et l'appli se met à jour via `releases/latest`.

1. **État** : `git status` propre (sinon demander quoi faire des modifs en cours). Lire `versionCode` et `versionName` dans `app/build.gradle.kts`, et le dernier tag : `git ls-remote --tags origin 'v*' | sort -V -k2 | tail -1`.
2. **Nouvelle version** : `patch` (corrections) = 1.28.0 → 1.28.1 ; `minor` (nouvelles fonctions, par défaut) = 1.29.0 ; `major` = 2.0.0 ; ou le numéro donné. Refuser un numéro déjà tagué ou inférieur au dernier.
3. **Nouveautés** : `git log <dernier tag>..HEAD --format='%s%n%b'`. En faire une liste courte, en français, pour des utilisateurs (pas de jargon technique).
4. **Modifier** :
   - `app/build.gradle.kts` : `versionCode` + 1 (obligatoire, sinon Android refuse la mise à jour) et `versionName = "X.Y.Z"`.
   - `README.md`, section « Fonctions » : ajouter une ligne `- **vX.Y** : …` avec les nouveautés (même style que les lignes existantes).
   - Si une fonction visible a été ajoutée : lancer aussi le skill `aide-integree`.
5. **Vérifier** : appliquer le skill `verif-android` (compilation + tests). Ne pas continuer si ça échoue.
6. **Commit** : message au format du dépôt : `vX.Y.Z : <résumé en une ligne>` puis une ligne vide et la liste des nouveautés. Pousser sur la branche de travail.
7. **Publier** : la release se fait depuis la branche principale. Si la branche de travail n'est pas fusionnée, donner le lien de la pull request et s'arrêter : ne jamais fusionner soi-même.
   Une fois fusionné, créer et pousser le tag : `git tag vX.Y.Z <commit fusionné> && git push origin vX.Y.Z`.
   Si le push du tag est refusé (droits, proxy), donner à la place le lien `https://github.com/<owner>/<repo>/actions/workflows/android.yml` → « Run workflow » avec `vX.Y.Z`.
8. **Contrôler** : `gh api repos/<owner>/<repo>/actions/runs?per_page=3` puis, quand le run est fini, `gh api repos/<owner>/<repo>/releases/latest --jq '.tag_name, .html_url, [.assets[].name]'`. Il doit y avoir les 3 APK + `SHA256SUMS.txt`.

Attention : la release échoue volontairement si les secrets `KEYSTORE_BASE64` / `KEYSTORE_PASSWORD` manquent (sinon l'APK ne s'installerait pas par-dessus l'ancien). Le dire clairement, ne jamais contourner.

Réponse finale : version, nouveautés, lien de la release (ou ce qui reste à faire).
