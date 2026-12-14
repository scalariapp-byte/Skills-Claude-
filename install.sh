#!/usr/bin/env bash
# Installe un kit de skills Claude Code dans le projet courant (.claude/skills)
# ou pour tous les projets (~/.claude/skills) avec --global.
#   curl -fsSL https://raw.githubusercontent.com/scalariapp-byte/Skills-Claude-/main/install.sh | bash -s -- android
set -euo pipefail

usage() {
  echo "Usage : install.sh android|site|tout [--global]"
  echo "  android  Kit Appli Android (/release, /verif-android, /captures…)"
  echo "  site     Kit Site Éco (/eco, /appli, /tuto, /fix…)"
  echo "  idees    Kit Idées (/idea)"
  echo "  tout     tous les kits"
  echo "  --global installe dans ~/.claude/skills (tous les projets)"
}

kits=""; cible=".claude/skills"
for a in "$@"; do
  case "$a" in
    android|appli-android) kits="$kits appli-android" ;;
    site|site-eco)         kits="$kits site-eco" ;;
    idees|idea|idées)      kits="$kits idees" ;;
    tout|all)              kits="site-eco appli-android idees" ;;
    --global|-g)           cible="$HOME/.claude/skills" ;;
    -h|--help)             usage; exit 0 ;;
    *) echo "Kit inconnu : $a" >&2; usage >&2; exit 1 ;;
  esac
done
[ -n "$kits" ] || { usage >&2; exit 1; }

tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
curl -fsSL https://codeload.github.com/scalariapp-byte/Skills-Claude-/tar.gz/refs/heads/main | tar -xz -C "$tmp"
src=$(find "$tmp" -mindepth 1 -maxdepth 1 -type d | head -1)

mkdir -p "$cible"
for k in $kits; do
  for d in "$src/kits/$k/skills"/*/; do
    n=$(basename "$d")
    rm -rf "${cible:?}/$n"; cp -R "$d" "$cible/$n"
    echo "  /$n"
  done
done
echo "Installé dans $cible. Relance Claude Code puis tape / pour voir les commandes."
