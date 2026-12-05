FROM node:22-bookworm-slim

ENV NODE_ENV=production
ENV PORT=3000
ENV HMS_DB=/data/hms.db

WORKDIR /app

COPY package*.json ./
RUN npm ci --omit=dev

COPY --chown=node:node . .
RUN install -d -o node -g node /data

USER node

EXPOSE 3000

CMD ["node", "--no-warnings", "server.js"]
