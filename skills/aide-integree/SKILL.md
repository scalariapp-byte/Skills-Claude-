---
name: aide-integree
description: Mettre à jour l'aide intégrée de l'appli Android (écran « Aide » des réglages) et le README à partir des fonctions ajoutées ou modifiées. À utiliser après une nouvelle fonction, avant une release, ou quand on demande de mettre à jour l'aide.
argument-hint: "[fonction ou « depuis v1.28.0 »]"
---
Demande : $ARGUMENTS

L'aide est une liste `HELP` de paires `"Titre" to "Explication"` dans `app/src/main/java/<package>/ui/settings/HelpDialog.kt`.

1. **Repérer les nouveautés** : la fonction donnée, sinon `git log <dernier tag>..HEAD --format='%s%n%b'` et `git diff <dernier tag> --stat`. Ne garder que ce que l'utilisateur **voit ou fait** (bouton, geste, menu, réglage). Ignorer les corrections internes.
2. **Vérifier dans le code** le vrai chemin d'accès (nom exact du bouton, du menu, de l'icône) : `grep -rn "Text(\"…\"" app/src/main/java`. Ne jamais décrire une fonction qui n'existe pas.
3. **Écrire** dans le style existant :
   - français simple, vouvoiement (« Touchez », « Sélectionnez ») ou tournure neutre (« Appui long sur… », « Menu ⋮ → … ») ;
   - une à deux phrases, < 220 caractères ; flèche `→` pour un chemin de menu ;
   - titre de 1 à 3 mots.
   Compléter une entrée existante si le thème y est déjà (ex. « Archives »), sinon en ajouter une à la place logique (ordre : usage quotidien d'abord). Retirer ce qui n'existe plus.
4. **README** : vérifier que la section « Fonctions » parle aussi de la nouveauté (sans copier l'aide mot pour mot).
5. **Vérifier** : la liste reste lisible (15 à 20 entrées max ; au-delà, regrouper). Lancer `verif-android rapide` (un guillemet mal échappée casse la compilation).

Réponse : les entrées ajoutées / modifiées / retirées, en citant le texte final.
