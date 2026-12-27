# Procédure de livraison
Depuis la racine extraite, utiliser `docker compose config` pour contrôler la configuration. Le Dockerfile copie uniquement les pages PHP et définit un healthcheck HTTP qui vérifie le JSON. La page info affiche le numéro inscrit dans l’image au build.

## Mise à jour et rollback
Exécuter demonstration.sh comme indiqué dans le README. Pour rejouer séparément le déploiement d’une image déjà construite, utiliser `APP_VERSION=1.1.0 docker compose up -d --no-build --wait`. Remplacer 1.1.0 par 1.0.0 pour le rollback. Inspecter `docker compose ps`, `docker compose logs --tail 30 web` et `curl -fsS http://localhost:8082/health.php`. Pour les captures ouvrir la page d’accueil à chaque pause du script et inclure la barre d’adresse.

## Publication Docker Hub
Choisir un dépôt autorisé pour le cours. Dans le terminal, définir REGISTRE comme le nom complet du dépôt (par exemple identifiant/mon-app-php), puis :
```sh
docker login
for version in 1.0.0 1.1.0; do
  docker tag "defi-s3-php:$version" "${REGISTRE:?Définir le dépôt}:$version" &&
  docker push "$REGISTRE:$version" || break
done
```
Vérifier dans le registre la présence des deux tags et leurs dates. Enregistrer la capture dans preuves/04-registre.png. Saisir les identifiants exclusivement dans le mécanisme interactif de connexion.

## Nettoyage et remise
Après la collecte des preuves, exécuter `docker compose down` dans ce dossier puis `docker image rm defi-s3-php:1.1.0 defi-s3-php:1.0.0`. Contrôler l’espace avec `docker system df`. Depuis le dossier parent, recréer l’archive avec `zip -r S3_DOCKER_KOUASSI_DONALD.zip docker-tp-php -x '*/.env' '*/.DS_Store'`. Vérifier son contenu avant le dépôt.
