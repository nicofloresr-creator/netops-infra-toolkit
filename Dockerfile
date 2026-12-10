FROM node:22-alpine

# Actualiza npm global para parchar cross-spawn (CVE-2026-137199)
RUN npm install -g npm@latest

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

RUN npm run build --if-present

CMD ["npm", "test"]