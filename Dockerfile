#stage1 :build stage

FROM node:18 AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .

#stage 2

FROM node:18-slim
WORKDIR /app
COPY --from=build /app /app
EXPOSE 3000
CMD ["node","index.js"]


 
