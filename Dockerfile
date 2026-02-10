# 1) Install deps (including dev deps for build if needed)
FROM node:20-alpine AS deps
WORKDIR /app
COPY package*.json ./
RUN npm ci

# 2) Copy source
FROM node:20-alpine AS runner
WORKDIR /app

# Copy only what we need
COPY . .

# If your app listens on 3000 (change if needed)
EXPOSE 80

# Good practice: run as non-root user available in node image
USER node

# Start command (adjust if your entry file differs)
CMD ["node", "index.js"]
