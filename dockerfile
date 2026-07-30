# ETAPA 1

# iMAGEN BASE PARA LEVANTAR EL PROYECTO
FROM node:22-alpine AS build

## DIRECTORIO DE TRABAJO
WORKDIR /app

# INSTALAR PNPM
RUN corepack enable 

#Copiar promero solo los archivos de dependencias para instalar las dependencias
COPY package.json pnpm-lock.yaml ./

# INSTALAR DEPENDENCIAS
RUN pnpm install --frozen-lockfile

#Copiar el resto de los archivos del proyecto
COPY . .

#ejecutar el build del proyecto
RUN pnpm build

#ETAPA 2: Production image
FROM nginx:alpine AS production

# Copiar los archivos de build desde la etapa anterior
COPY --from=build /app/dist /usr/share/nginx/html

#Puerto en el que se expondrá la aplicación
EXPOSE 80

# Comando para ejecutar Nginx en primer plano
CMD ["nginx", "-g", "daemon off;"]