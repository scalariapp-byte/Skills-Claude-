---
name: verif-android
description: Vérifier qu'une appli Android compile et que ses tests passent (build debug, tests unitaires, lint), en local ou via la CI GitHub Actions, puis expliquer les erreurs en clair. À utiliser avant un commit, une release, ou quand on demande « est-ce que ça compile », « vérifie », « lance les tests ».
argument-hint: "[rapide|complet]"
---
Demande : $ARGUMENTS

But : dire clairement **OK** ou **pas OK**, avec pour chaque erreur le fichier, la ligne et la correction proposée.

## 1. Choisir où vérifier
- SDK Android présent (`$ANDROID_HOME` ou `$ANDROID_SDK_ROOT`, ou `sdk.dir` dans `local.properties`) → **en local** (étape 2).
- Sinon (ex. session cloud sans SDK) → **via la CI** (étape 3). Ne pas essayer d'installer le SDK s'il faut un hôte réseau non autorisé : le dire et passer à la CI.

## 2. En local
Toujours `./gradlew --no-daemon --console=plain`, sortie filtrée (`2>&1 | tail -80`, ou `grep -E "^e:|error:|FAILED|warning:.*deprecated" `) pour ne pas noyer la conversation.
- `rapide` (défaut) : `assembleDebug` puis `testDebugUnitTest`.
- `complet` : en plus `lintDebug` et `assembleRelease` (vérifie R8/ProGuard : une classe retirée à tort casse seulement la release).
Rapport de tests : `app/build/test-results/testDebugUnitTest/*.xml` ; lint : `app/build/reports/lint-results-debug.txt`.

## 3. Via la CI GitHub
1. Les modifs doivent être poussées (sinon commit + push sur la branche de travail).
2. Dernier run de la branche : `gh api "repos/<owner>/<repo>/actions/runs?branch=<branche>&per_page=1" --jq '.workflow_runs[0] | {id,status,conclusion,head_sha,html_url}'`. Vérifier que `head_sha` = `git rev-parse HEAD`.
3. S'il tourne encore : attendre (relancer la requête de temps en temps, sans boucle serrée).
4. S'il a échoué : `gh api repos/<owner>/<repo>/actions/runs/<id>/jobs --jq '.jobs[] | {name,conclusion,id}'` puis les journaux du job en échec : `gh api repos/<owner>/<repo>/actions/jobs/<job_id>/logs | grep -E "^.{29}(e:|error|FAILED|What went wrong)" -A3 | head -60`.

## 4. Lire les erreurs
- `e: file:///…/X.kt:42:13 Unresolved reference` → import manquant ou nom changé.
- `Type mismatch` → montrer le type attendu et le type reçu.
- Test en échec → nom du test, valeur attendue / obtenue, et si c'est le code ou le test qui a tort.
- `Missing class … R8` → règle `-keep` à ajouter dans `app/proguard-rules.pro`.
- Lint `NewApi` → appel trop récent pour `minSdk` : protéger par `Build.VERSION.SDK_INT >= …`.

Ne jamais désactiver un test ou un contrôle pour obtenir du vert. Proposer la correction, la faire seulement si on l'a demandée (ou si on est dans le skill `release`), puis revérifier.

Réponse finale : une ligne de verdict, puis la liste des problèmes (fichier:ligne → cause → correction).
