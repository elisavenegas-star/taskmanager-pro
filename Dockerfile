# Etapa 1: Construir la aplicación Angular
FROM node:22-alpine AS build
WORKDIR /app

# Copiamos primero los archivos de dependencias para aprovechar la caché
COPY package*.json ./
RUN npm install

# Copiamos el resto del código y construimos
COPY . .
RUN npm run build

# Etapa 2: Servir la aplicación con Nginx
FROM nginx:alpine
# Copiamos los archivos construidos (dist) a la carpeta de Nginx
# NOTA: En Angular 17+, la ruta incluye /browser.
COPY --from=build /app/dist/taskmanager-pro/browser /usr/share/nginx/html

# Exponemos el puerto 80 del contenedor
EXPOSE 80

# Arrancamos Nginx
CMD ["nginx", "-g", "daemon off;"]