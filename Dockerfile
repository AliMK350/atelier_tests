# FROM node:20-alpine
# WORKDIR /app
# COPY package*.json ./
# RUN npm ci --omit=dev
# COPY src ./src
# COPY public ./public
# USER node
# EXPOSE 3000
# CMD ["node", "src/server.js"]
FROM node:22-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev