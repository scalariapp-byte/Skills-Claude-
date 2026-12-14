---
name: play-store
description: Préparer la publication d'une appli Android sur Google Play : fiche (titre, descriptions, mots-clés), captures, politique de confidentialité, section Sécurité des données, déclarations de permissions sensibles, classification, AAB signé et liste de vérification. À utiliser quand on parle de Play Store, Google Play, Play Console, publication ou fiche de l'appli.
argument-hint: "[fiche | confidentialite | donnees | declarations | build | checklist] [langues]"
---
Demande : $ARGUMENTS

Sans argument : tout, dans l'ordre ci-dessous. Lire d'abord le README, le manifeste, `app/build.gradle.kts` et l'aide intégrée pour ne décrire que ce qui existe. Écrire les textes dans `play-store/` à la racine du projet (un fichier par sujet) pour les copier ensuite dans la Play Console. Ne jamais envoyer quoi que ce soit à Google soi-même.

## fiche → `play-store/fiche-<langue>.md`
- **Titre** ≤ 30 caractères : nom + mot-clé principal (« Fichiers : gestionnaire »). Pas de « meilleur », « n° 1 », emoji ni majuscules partout (refusé par Google).
- **Description courte** ≤ 80 caractères : le bénéfice principal.
- **Description longue** ≤ 4 000 caractères : accroche (2 lignes), fonctions groupées par usage avec puces, confidentialité (« vos fichiers restent sur l'appareil »), autorisations expliquées simplement. Mots-clés placés naturellement, sans répétition abusive.
- Afficher le nombre de caractères de chaque texte.
- Catégorie conseillée, mots-clés visés, 3 applis concurrentes à regarder (sans les copier).
- Langues demandées : adapter, pas traduire mot à mot.

## Visuels
- Icône 512 × 512 PNG, bannière 1024 × 500, 2 à 8 captures téléphone (skill `captures play-store` si disponible). Proposer l'ordre et une légende courte par capture.

## confidentialite → `play-store/confidentialite.md`
Politique de confidentialité honnête, tirée du code (réseau, stockage, rapports de plantage, partage) : données collectées, pourquoi, où elles vont, durée, contact. Elle doit être publiée sur une URL publique (ex. une page du site ou GitHub Pages) : le proposer.

## donnees → `play-store/securite-des-donnees.md`
Réponses au formulaire « Sécurité des données » question par question (collecte, partage, chiffrement en transit, suppression), justifiées par les fichiers du code. En cas de doute, le dire plutôt que deviner.

## declarations → `play-store/declarations.md`
Pour chaque permission sensible du manifeste (`MANAGE_EXTERNAL_STORAGE`, `QUERY_ALL_PACKAGES`, `REQUEST_INSTALL_PACKAGES`, localisation, SMS…) : la déclaration à remplir, un texte de justification, et la vidéo de démonstration à tourner (étapes). Signaler ce que Google refusera probablement (ex. mise à jour par APK hors Play Store : proposer une variante Play sans cette fonction). Le skill `audit-permissions` peut être lancé pour le détail.

Aussi : questionnaire de classification du contenu, public cible (âge), annonces oui/non, accès à l'appli pour les testeurs.

## build
- Google Play exige un **AAB** : `./gradlew bundleRelease` → `app/build/outputs/bundle/release/`. `targetSdk` au niveau exigé cette année (vérifier).
- Signature : Play App Signing ; garder la clé d'importation en lieu sûr ; versionCode toujours croissant.
- Si l'appli est déjà distribuée hors Play avec une autre clé : prévenir que les utilisateurs devront désinstaller pour passer à la version Play.

## checklist → `play-store/checklist.md`
Liste à cocher : compte développeur, test fermé (12 testeurs pendant 14 jours pour un nouveau compte personnel), fiche, visuels, confidentialité, sécurité des données, déclarations, classification, AAB, notes de version.

Réponse : fichiers créés, ce qui reste à faire à la main dans la Play Console, et les risques de refus.
