# Use official Node.js Alpine image for lightweight build
FROM node:18-alpine

# Create app directory
WORKDIR /usr/src/app

# Install dependencies first (for caching)
COPY package*.json ./
RUN npm install --only=production

# Copy app source
COPY . .

# Expose port (Cloud Run sets PORT env var, typically 8080)
EXPOSE 8080

# Start command
CMD [ "node", "server.js" ]
