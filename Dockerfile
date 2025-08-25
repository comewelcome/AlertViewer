# Étape 1: Base et installation des dépendances

# Utiliser l'image Python officielle comme image parente
FROM registry-mirror.ul.cnavts.fr/library/python:3.11-slim AS base

# Définir le répertoire de travail dans le conteneur
WORKDIR /app

# Installer uv en utilisant pip, en configurant pip pour utiliser votre dépôt privé
RUN python3 -m pip install \
    --no-cache-dir \
    --trusted-host "python.artifact.ul.cnavts.fr" \
    --index-url "http://python.artifact.ul.cnavts.fr/repository/pypi-group-repository/simple" \
    --user \
    uv>=0.2.0

# Ajouter le répertoire bin local de l'utilisateur root au PATH pour pouvoir exécuter uv directement
ENV PATH="/root/.local/bin:$PATH"

# Copier le fichier requirements.txt dans le conteneur
COPY requirements.txt .

# Installer les dépendances en utilisant uv
RUN uv pip install \
    --system \
    --no-cache \
    -r requirements.txt \
    --index-url "http://python.artifact.ul.cnavts.fr/repository/pypi-group-repository/simple" \
    --trusted-host "python.artifact.ul.cnavts.fr"

# Copier les fichiers de l'application
COPY . .

# Exposer le port sur lequel l'application FastAPI va s'exécuter
EXPOSE 5001

# Commande pour lancer l'application avec Uvicorn
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "5001"]