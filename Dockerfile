# Utiliser la bonne version de Node
FROM node:16.14.2-alpine

# Définir le répertoire de travail
WORKDIR /app


# Copier package.json et package-lock.json
COPY package*.json ./

# Installer les dépendances
RUN npm install

# Copier le reste du code source
COPY . .

# Exposer le port par défaut de React
EXPOSE 3000

# Démarrer l'application
CMD ["npm", "start"]
