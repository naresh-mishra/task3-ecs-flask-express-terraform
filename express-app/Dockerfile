FROM node:18-alpine

WORKDIR /app

# copy only package files first (for caching)
COPY package.json package-lock.json ./

RUN npm install --production

# copy app code
COPY . .

EXPOSE 3000

CMD ["node", "server.js"]