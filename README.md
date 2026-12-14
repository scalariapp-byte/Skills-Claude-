# Skills Claude Code — trois kits

## Installer en une commande

À lancer dans le dossier de votre projet (ajoutez `--global` pour tous vos projets).

**Kit Appli Android**
```bash
curl -fsSL https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.sh | bash -s -- android
```

**Kit Site Éco**
```bash
curl -fsSL https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.sh | bash -s -- site
```

**Kit Idées**
```bash
curl -fsSL https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.sh | bash -s -- idees
```

**Tous les kits** : remplacez `android` par `tout`.

Windows (PowerShell) :
```powershell
$env:KIT='android'; irm https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.ps1 | iex
```

**Android et iOS** (appli Claude, onglet Code, sur le dépôt de votre projet) : envoyez ce message à Claude.
```
Installe le Kit Appli Android dans ce dépôt : lance curl -fsSL https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.sh | bash -s -- android puis commit et pousse le dossier .claude/skills.
```
Le kit est alors enregistré dans le dépôt et disponible dans chaque nouvelle session.

Relancez Claude Code puis tapez `/`. Relancer la même commande met les skills à jour.

**Comme plugin Claude Code** (autre méthode) :
```
/plugin marketplace add scalariapp-byte/Skills-Claude-
/plugin install appli-android@scalari-skills
```
(`site-eco@scalari-skills` pour l'autre kit ; les commandes s'appellent alors `/appli-android:release`, etc.)

## Kit Appli Android

Pour développer et publier une appli Android (Kotlin, Jetpack Compose), écrit pour le [Gestionnaire de fichiers](https://github.com/scalariapp-byte/Gestionnaire-de-fichiers-android).

| Commande | Rôle | Exemple |
|---|---|---|
| `/release` | Nouvelle version : versionCode/versionName, README, aide, commit, tag → release GitHub | `/release minor` |
| `/verif-android` | Compile, tests, lint (en local ou via la CI) et explique les erreurs | `/verif-android complet` |
| `/audit-permissions` | Passe en revue le manifeste et les règles du Play Store | `/audit-permissions play-store` |
| `/audit-securite-fichiers` | Audit ciblé : archives, Wi-Fi, coffre, mises à jour, vie privée | `/audit-securite-fichiers diff` |
| `/captures` | Captures d'écran Roborazzi pour le README, le site ou le Play Store | `/captures site` |
| `/aide-integree` | Met à jour l'écran Aide de l'appli et le README | `/aide-integree depuis v1.28.0` |
| `/traduction` | Sort les textes en dur vers `strings.xml` et traduit l'appli | `/traduction en es` |
| `/play-store` | Fiche Google Play, confidentialité, sécurité des données, déclarations, AAB | `/play-store fiche` |
| `/perf-android` | Démarrage, listes Compose, thread principal, mémoire, batterie, taille de l'APK | `/perf-android listes` |
| `/accessibilite` | TalkBack, contrastes, zones tactiles, texte agrandi | `/accessibilite audit` |

## Kit Site Éco

Pour faire évoluer un site statique avec Claude Code en dépensant le moins de tokens possible. Écrit pour [MyBlackWhite](https://scalariapp-byte.github.io) : adaptez le « Mémo projet » de `/eco` à votre site.

| Commande | Rôle | Exemple |
|---|---|---|
| `/eco` | Mode économie : réponses courtes, plus petite modif, lecture ciblée | `/eco` |
| `/appli` | Ajoute une appli : liste, page dédiée, sitemap | `/appli Bloc-notes : appli Android` |
| `/tuto` | Écrit un tuto pas à pas et l'ajoute à la liste | `/tuto installer un APK` |
| `/style` | Change l'apparence en respectant le design | `/style boutons plus arrondis` |
| `/fix` | Corrige un bug avec la plus petite modif | `/fix le bouton déborde sur mobile` |
| `/publier` | Prépare une pull request prête à fusionner | `/publier` |
| `/question` | Répond sans toucher au code | `/question combien d'applis ?` |

## Kit Idées

Une seule commande, `/idea`, pour trouver des idées d'applis et de logiciels originales et réalisables, puis les transformer en cahier des charges.

| Exemple | Résultat |
|---|---|
| `/idea all` | 12 idées : une par plateforme (Android, iOS, Windows, Mac, Linux, web, extension, terminal, jeu, IA, bot, montre) |
| `/idea android` | 5 idées d'applis Android |
| `/idea jeu facile 3` | 3 jeux faisables en un week-end |
| `/idea web sans-serveur argent` | sites sans serveur qui peuvent rapporter |
| `/idea extension vie privée` | extensions de navigateur sur un thème |
| `/idea approfondir 2` | cahier des charges complet de l'idée n° 2 |
| `/idea garder 2` | note l'idée dans `IDEES.md` |
| `/idea complement` | idées qui complètent le projet ouvert |

Plateformes : `all`, `android`, `ios`, `mobile`, `windows`, `mac`, `linux`, `pc`, `web`, `pwa`, `extension`, `cli`, `jeu`, `ia`, `bot`, `widget`, `montre`, `tv`, `auto`, `plugin`, `dev`, `domotique`, `api`, `saas`. Filtres : `facile`, `moyen`, `ambitieux`, `hors-ligne`, `sans-serveur`, `gratuit`, `open-source`, `argent`, `niche`, `fun`, un nombre. Tout autre mot est pris comme thème.

## Structure

```
install.sh, install.ps1          installation en une commande
.claude-plugin/marketplace.json  les deux kits comme plugins
kits/<kit>/skills/<nom>/SKILL.md
```

## Licence

[Licence d'usage personnel MyBlackWhite](LICENSE) : vous pouvez installer et utiliser ces skills dans vos projets (ce que vous créez avec reste à vous), mais pas les republier, les revendre ni en publier une version modifiée sans autorisation.
