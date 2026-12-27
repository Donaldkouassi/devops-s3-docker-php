# TP Docker PHP — Donald Kouassi
Sources du défi autonome de la semaine 3. Cette variante reprend l’accueil du TP et ajoute une page d’information. Chaque image contient son numéro de livraison et le code des trois routes.

## Reproduire la démonstration
Extraire le dossier sur une machine équipée de Docker avec Compose v2 ou ultérieur et curl. Dans ce dossier, lancer `sh demonstration.sh`. Le script construit les deux versions, déploie 1.1.0, vérifie les trois routes et l’identifiant réel de l’image, puis attend la capture avant de restaurer 1.0.0. Il conserve les sorties dans preuves/. Le projet utilise le port 8082 pour cohabiter avec le TP sur 8080 et 8081. Pour changer le port, copier .env.example dans .env et adapter APP_PORT.
Voir docs/procedure-deploiement.md pour le registre et la remise.
