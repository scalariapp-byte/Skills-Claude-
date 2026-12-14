# Kit Appli Android — skills Claude Code

Commandes [Claude Code](https://claude.com/claude-code) pour développer et publier une appli Android (Kotlin, Jetpack Compose), écrites pour le [Gestionnaire de fichiers](https://github.com/scalariapp-byte/Gestionnaire-de-fichiers-android).

| Commande | Rôle | Exemple |
|---|---|---|
| `/release` | Nouvelle version : versionCode/versionName, README, aide, commit, tag → release GitHub | `/release minor` |
| `/verif-android` | Compile, tests, lint (en local ou via la CI) et explique les erreurs | `/verif-android complet` |
| `/audit-permissions` | Passe en revue le manifeste et les règles du Play Store | `/audit-permissions play-store` |
| `/audit-securite-fichiers` | Audit ciblé : archives, Wi-Fi, coffre, mises à jour, vie privée | `/audit-securite-fichiers diff` |
| `/captures` | Captures d'écran Roborazzi pour le README, le site ou le Play Store | `/captures site` |
| `/aide-integree` | Met à jour l'écran Aide de l'appli et le README | `/aide-integree depuis v1.28.0` |

## Installer

**Comme plugin** (mises à jour faciles) — dans Claude Code :

```
/plugin marketplace add scalariapp-byte/Skills-Claude-
/plugin install android-appli@scalari-skills
```

Les commandes s'appellent alors `/android-appli:release`, etc.

**Par copie** — copiez le dossier `skills/` dans `.claude/skills/` de votre projet (ou dans `~/.claude/skills/` pour tous vos projets), puis tapez `/`.

## Structure

```
.claude-plugin/   plugin.json, marketplace.json
skills/<nom>/SKILL.md
```
