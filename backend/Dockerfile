# Pet Shelter Backend Dockerfile
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

# Use official Node.js runtime as base image
FROM node:18-alpine

# Install curl for health checks
RUN apk add --no-cache curl

# Set working directory in container
WORKDIR /app

# Create non-root user for security
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

# Copy package files
COPY package.json ./

# Install dependencies (including dev dependencies for nodemon)
RUN npm install && \
    npm cache clean --force

# Copy application source code
COPY src/ ./src/

# Change ownership to nodejs user
RUN chown -R nodejs:nodejs /app
USER nodejs

# Expose port
EXPOSE 5500

# Health check using curl
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:5500/health || exit 1

# Start the application
CMD ["npm", "start"]