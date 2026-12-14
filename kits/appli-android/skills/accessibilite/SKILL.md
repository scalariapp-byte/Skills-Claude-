---
name: accessibilite
description: Rendre une appli Android (Jetpack Compose) utilisable par tout le monde : TalkBack (descriptions, ordre de lecture, rôles), contrastes, taille des zones tactiles, texte agrandi, navigation au clavier, animations réduites. À utiliser quand on parle d'accessibilité, de TalkBack, de malvoyants, de contraste ou de taille de police.
argument-hint: "[audit | corriger] [écran ou fichier]"
---
Demande : $ARGUMENTS

`audit` (défaut) : lister les problèmes sans modifier. `corriger` : appliquer les corrections, écran par écran, avec `verif-android` après chaque fichier. Un nom d'écran ou de fichier limite le travail.

## Points à contrôler (référence : WCAG 2.2 niveau AA et règles Android)
**TalkBack**
- `Icon`/`Image` cliquables ou porteurs de sens : `contentDescription` claire, en français (« Supprimer », pas « icône poubelle »). Décoratives seulement : `null`. Trouver : `grep -rn "contentDescription = null" app/src/main/java`, puis vérifier chaque cas.
- `IconButton` sans texte : description obligatoire.
- Ligne de liste (fichier) : un seul élément lu en entier (`Modifier.semantics(mergeDescendants = true)`) : « rapport.pdf, 2 Mo, modifié hier » ; actions d'appui long exposées (`onLongClickLabel`, `customActions` : Sélectionner, Renommer…).
- État annoncé : case cochée, élément sélectionné (`selected`, `stateDescription`), onglet actif, progression (`progressSemantics`).
- `Modifier.clickable` sur un `Row`/`Box` : `role = Role.Button`/`Checkbox`/`Tab` et `onClickLabel`.
- Titres d'écran : `Modifier.semantics { heading() }` pour sauter de section en section.
- Messages temporaires (copie terminée, erreur) : `liveRegion` ou Snackbar, pas seulement un changement visuel.
- Ordre de lecture logique (`traversalIndex` si la mise en page le casse).

**Visuel**
- Contraste texte/fond ≥ 4,5:1 (≥ 3:1 pour le texte ≥ 18 sp gras et les icônes) en clair, sombre et noir AMOLED : calculer à partir des couleurs du thème (`ui/theme/Theme.kt`) et donner les paires qui échouent.
- Information portée seulement par la couleur (rouge = erreur) → ajouter une icône ou un texte.
- Zones tactiles ≥ 48 × 48 dp (`minimumInteractiveComponentSize`, ne pas réduire les `IconButton`).

**Texte et mise en page**
- Tailles en `sp`, jamais en `dp` pour du texte ; tester mentalement à 200 % : `maxLines` qui coupe une info importante, hauteurs fixes (`height(…)`) autour du texte, boutons côte à côte qui débordent.
- Pas de texte dans les images.

**Autres**
- Navigation clavier / manette (Chromebook, TV) : éléments focusables, focus visible, `Esc`/retour.
- Animations : respecter « Supprimer les animations » (échelle d'animation système à 0).
- Gestes complexes (glisser-déposer, pincer) : toujours une alternative par menu ou bouton.
- Délais : rien qui disparaît trop vite sans possibilité de le relire.

## Réponse
Tableau : écran, problème, fichier:ligne, gravité (bloquant pour TalkBack / gênant / confort), correction. Puis le nombre de problèmes par écran et les 5 corrections les plus utiles. Proposer ensuite un test manuel de 5 minutes avec TalkBack (étapes précises).
