#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p preuves
docker version > preuves/moteur.txt
for version in 1.0.0 1.1.0; do
  APP_VERSION="$version" docker compose build web
done
docker image ls defi-s3-php > preuves/images.txt
for version in 1.1.0 1.0.0; do
  export APP_VERSION="$version"
  docker compose up -d --no-build --wait
  id=$(docker compose ps -q web)
  tag="defi-s3-php:$version"
  actual=$(docker inspect --format '{{.Image}}' "$id")
  expected=$(docker image inspect --format '{{.Id}}' "$tag")
  test "$actual" = "$expected"
  base="http://$(docker compose port web 80)"
  dossier="preuves/$version"
  mkdir -p "$dossier"
  docker compose ps > "$dossier/compose.txt"
  echo "$tag $actual" > "$dossier/image.txt"
  curl -fsS "$base/" > "$dossier/accueil.html"
  curl -fsS "$base/info.php" > "$dossier/info.html"
  curl -fsS "$base/health.php" > "$dossier/sante.json"
  grep -Fq "<strong>$version</strong>" "$dossier/accueil.html"
  grep -Fq "Version de l’image : $version" "$dossier/info.html"
  grep -Fq '"status":"ok"' "$dossier/sante.json"
  echo "Version $version vérifiée. Ouvrir $base et enregistrer la capture dans $dossier."
  printf 'Après la capture, appuyer sur Entrée pour continuer : '
  read -r reponse
done
