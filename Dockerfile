FROM node:22-slim

# Install dependencies untuk better-sqlite3 (native module)
RUN apt-get update && apt-get install -y \
    python3 \
    make \
    g++ \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy dari host (build context = folder berisi copy 9router source)
COPY package*.json ./
RUN npm ci --only=production

COPY . .

# Buat folder data
RUN mkdir -p /app/.9router/db

EXPOSE 20128

ENV PORT=20128
ENV NODE_ENV=production

CMD ["node", "app/server.js"]
