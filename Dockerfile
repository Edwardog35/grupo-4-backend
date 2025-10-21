# ---------- STAGE 1: deps + build ----------
FROM node:22-alpine AS builder
RUN apk add --no-cache python3 make g++ && corepack enable
WORKDIR /app

# deps (cache friendly)
COPY package*.json ./
RUN npm ci

# tsconfigs + código
COPY tsconfig*.json ./
COPY src ./src
# (NO copiar nest-cli.json con comodín; si lo necesitas y existe, usa: COPY nest-cli.json ./)

# build + prune
RUN npm run build
RUN npm prune --omit=dev

# ---------- STAGE 2: runtime ----------
FROM node:22-alpine AS runner
WORKDIR /app

COPY --from=builder /app/node_modules ./node_modules
COPY --from=builder /app/dist ./dist
COPY package*.json ./

ENV PORT=3002
EXPOSE 3002
USER node

# Fallback: intenta dist/src/main.js y si no, dist/main.js
CMD ["sh","-c","node dist/src/main.js || node dist/main.js"]
