FROM node:22-slim AS builder
WORKDIR /app
RUN corepack enable

COPY package.json pnpm-lock.yaml ./
# Instalamos dependencias y forzamos el binario nativo de Rolldown para Linux x64
RUN pnpm install --no-frozen-lockfile && pnpm add -D @rolldown/binding-linux-x64-gnu

COPY . .
RUN pnpm run build

FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]