# Build stage
FROM node:18-alpine AS builder

WORKDIR /app

# Copiar package.json e package-lock.json
COPY package*.json ./

# Instalar dependências
RUN npm ci

# Copiar código fonte
COPY . .

# Build da aplicação
RUN npm run build

# Production stage
FROM node:18-alpine AS runner

WORKDIR /app

# Instalar dependências de produção
RUN npm install -g serve

# Copiar build da aplicação
COPY --from=builder /app/.next ./.next
COPY --from=builder /app/public ./public
COPY --from=builder /app/package*.json ./

# Expor porta
EXPOSE 3000

# Comando para iniciar a aplicação
CMD ["npx", "serve", "-s", ".next", "-l", "3000"]
