FROM node:20-slim

WORKDIR /app

# Install dependencies
COPY package*.json ./
RUN npm install

# Copy application code
COPY . .

# Expose default port
EXPOSE 3000

# Start server
CMD ["node", "server.js"]
