
# Stage 1: Build
FROM node:24-alpine AS build-stage

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY server.js .

# Stage 2: Production
FROM node:24-alpine AS production-stage

WORKDIR /app

ENV NODE_ENV=production

COPY --from=build-stage /app/package.json ./package.json
COPY --from=build-stage /app/node_modules ./node_modules
COPY --from=build-stage /app/server.js ./server.js

EXPOSE 3000

USER node

CMD ["node", "server.js"]
