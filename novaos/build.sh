#!/bin/sh
# Construit l'ISO NovaOS (à lancer sur Debian/Ubuntu, ~15 Go libres, connexion internet)
set -e
cd "$(dirname "$0")"
command -v lb >/dev/null || { echo "Installe d'abord : sudo apt install live-build"; exit 1; }
sudo lb clean --purge || true
sudo lb config
sudo lb build 2>&1 | tee build.log
ls -lh ./*.iso
