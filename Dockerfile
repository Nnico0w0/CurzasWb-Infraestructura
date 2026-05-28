# Dockerfile para Strapi v5
FROM node:24

WORKDIR /app

# Instalar dependencias del proyecto Strapi (carpeta backend) durante el build.
COPY backend/package*.json ./
RUN npm install

# Exponer el puerto de Strapi
EXPOSE 1337

# Arrancar Strapi en modo desarrollo
CMD ["npm", "run", "develop"]
