FROM node:26.15.0-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3


ENV NODE_ENV production
WORKDIR /app

RUN apk add --no-cache openssl libc6-compat curl

COPY package*.json ./

RUN npm install

COPY --chown=node:node ./ /app/
RUN mkdir -p /app/generated/prisma && chown -R node:node /app/generated

USER node
ENTRYPOINT ["./startup.sh"]