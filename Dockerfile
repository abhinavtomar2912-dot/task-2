From node:18 as builder
WORKDIR /app
COPY . .
RUN npm install

FROM node:alpine
WORKDIR /app
COPY --from=builder /app .
EXPOSE 5006
CMD ["node", "index.js"]
