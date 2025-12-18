# Example Dockerfile for a Node.js web application
# Use the official Node.js LTS image as base
FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy application files
COPY . .

# Expose port
EXPOSE 3000

# Set user for security
USER node

# Start the application
CMD ["node", "index.js"]
