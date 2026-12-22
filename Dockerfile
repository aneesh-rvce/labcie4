FROM node:18 AS build

WORKDIR /app

COPY server.js package*.json .

RUN npm install

FROM node:18 AS prod

WORKDIR /app

COPY --from=build /app /app

EXPOSE 5000

CMD ["node", "server.js"]
