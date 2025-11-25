#Stage 1 - Build Stage
FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPT . .

#stage 2 - Runtime Stage 
FROM node:18-slim
WORKDIR /app
COPY --from=build /app /app
EXOPSE 3000
CMD ["node", "index.js"]
