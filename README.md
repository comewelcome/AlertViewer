# Grafana Alerts Dashboard

Cette application FastAPI permet de recevoir des alertes de Grafana via un webhook et de les afficher sur une interface web simple utilisant Bootstrap.

## Structure du projet

```
grafana-alerts-app/
├── main.py
├── requirements.txt
├── Dockerfile
├── docker-compose.yml
├── README.md
└── templates/
    └── index.html
```

## Comment lancer l'application avec Docker Compose

1.  **Assurez-vous d'avoir Docker et Docker Compose installés** sur votre machine.

2.  **Naviguez jusqu'au répertoire racine de l'application** dans votre terminal (là où se trouve le dossier `grafana-alerts-app` et le fichier `docker-compose.yml`).

3.  **Construisez et lancez l'application** en utilisant Docker Compose :

    ```bash
    docker-compose up --build
    ```

    Cette commande va :
    *   Construire l'image Docker de l'application en se basant sur le `Dockerfile`.
    *   Lancer le conteneur `grafana-alerts-app`.

4.  **Accédez à l'interface web** :

    Ouvrez votre navigateur web et allez à l'adresse : `http://localhost:5001`

5.  **Configurer le webhook Grafana** :

    Dans Grafana, configurez un canal de notification de type "Webhook" avec l'URL suivante : `http://host.docker.internal:5001/webhook` (si vous utilisez Docker Desktop sur Windows/Mac) ou `http://<IP_DE_VOTRE_MACHINE_DOCKER>:5001/webhook` (si vous êtes sur Linux ou une VM).

    Lorsque Grafana enverra des alertes à cette URL, elles apparaîtront sur le tableau de bord de l'application.

## Arrêter l'application

Pour arrêter l'application et supprimer les conteneurs :

```bash
docker-compose down