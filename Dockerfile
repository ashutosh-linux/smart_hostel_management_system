# Use official Node LTS image
FROM node:18-alpine AS build

# Set working directory
WORKDIR /usr/src/app

# Copy package.json and package-lock if present
COPY server/package*.json ./server/

# Install server dependencies
WORKDIR /usr/src/app/server
RUN npm ci --only=production || npm install --only=production

# Copy server source
COPY server/ ./

# Copy public/static assets from project root next to server if needed
COPY assets/ ../assets/
COPY *.html ../

# Set environment variables
ENV NODE_ENV=production
ENV PORT=10000

# Expose port
EXPOSE 10000

# Start the server
CMD ["node", "server.js"]
