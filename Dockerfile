FROM node:20-alpine

WORKDIR /app

# Copiar manifiestos de dependencias e instalar
COPY package*.json ./
RUN npm ci

# Copiar el código fuente y configuración
COPY . .

# Compilar el proyecto TypeScript
RUN npm run build --if-present

# Comando por defecto para ejecutar las pruebas unitarias
CMD ["npm", "test"]