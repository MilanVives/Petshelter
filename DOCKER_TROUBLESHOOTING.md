# Docker Troubleshooting Guide

**Author:** Milan Dima (milan.dima@vives.be)  
**Branch:** dockerized  
**Purpose:** Help resolve common Docker issues

## 🔧 Common Issues and Solutions

### 1. **"Docker is not running" Error**

**Problem:** Docker daemon is not started
```bash
Cannot connect to the Docker daemon at unix:///var/run/docker.sock
```

**Solutions:**
- **macOS:** Start Docker Desktop application
- **Linux:** `sudo systemctl start docker`
- **Windows:** Start Docker Desktop

### 2. **Port Already in Use**

**Problem:** Ports 3000, 5500, or 27017 are occupied
```bash
Error starting userland proxy: listen tcp4 0.0.0.0:3000: bind: address already in use
```

**Solutions:**
```bash
# Check what's using the ports
lsof -i :3000
lsof -i :5500
lsof -i :27017

# Stop conflicting services
# Kill process: kill -9 <PID>
# Or change ports in docker-compose.yml
```

### 3. **Build Failures**

**Problem:** Docker build fails during npm install
```bash
npm ERR! network request failed
```

**Solutions:**
```bash
# Clear Docker build cache
docker system prune -a

# Build without cache
cd docker
docker-compose build --no-cache

# Check internet connection and npm registry
```

### 4. **Health Check Failures**

**Problem:** Services fail health checks and restart continuously

**Solutions:**
```bash
# Check container logs
docker logs pet-shelter-backend
docker logs pet-shelter-frontend
docker logs pet-shelter-mongodb

# Disable health checks temporarily (for debugging)
# Comment out healthcheck sections in docker-compose.yml
```

### 5. **MongoDB Connection Issues**

**Problem:** Backend can't connect to MongoDB
```bash
MongoNetworkError: failed to connect to server
```

**Solutions:**
```bash
# Check MongoDB logs
docker logs pet-shelter-mongodb

# Verify MongoDB is ready
docker exec pet-shelter-mongodb mongosh --eval "db.adminCommand('ping')"

# Check network connectivity
docker network ls
docker network inspect docker_pet-shelter-network
```

### 6. **Frontend Not Loading**

**Problem:** Frontend shows blank page or nginx errors

**Solutions:**
```bash
# Check nginx logs
docker logs pet-shelter-frontend

# Verify build was successful
docker exec pet-shelter-frontend ls -la /usr/share/nginx/html

# Check nginx configuration
docker exec pet-shelter-frontend cat /etc/nginx/conf.d/default.conf
```

## 🛠️ Debugging Commands

### Check Service Status
```bash
cd docker
docker-compose ps
docker-compose logs
```

### Individual Service Logs
```bash
# Real-time logs
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f mongodb

# Last 100 lines
docker-compose logs --tail=100 backend
```

### Test Connectivity
```bash
# Test backend health
curl http://localhost:5500/health

# Test frontend
curl http://localhost:3000

# Test MongoDB
docker exec -it pet-shelter-mongodb mongosh -u admin -p adminpass123
```

### Container Inspection
```bash
# Get into running container
docker exec -it pet-shelter-backend sh
docker exec -it pet-shelter-frontend sh

# Check container details
docker inspect pet-shelter-backend
```

## 🔄 Clean Reset

If all else fails, start fresh:

```bash
# Stop and remove everything
cd docker
docker-compose down -v --remove-orphans

# Remove all images
docker system prune -a

# Rebuild everything
docker-compose up --build
```

## 📊 Performance Issues

### Slow Startup
```bash
# Increase memory allocation in Docker Desktop
# Settings > Resources > Memory (recommend 4GB+)

# Check system resources
docker stats

# Pre-pull base images
docker pull node:18-alpine
docker pull nginx:alpine
docker pull mongo:7
```

### Container Crashes
```bash
# Check resource limits
docker stats pet-shelter-backend
docker stats pet-shelter-frontend

# Increase restart delay
# Add: restart_policy: condition: on-failure, delay: 10s
```

## 🧪 Testing Individual Components

### Test Backend Only
```bash
# Start only MongoDB and Backend
docker-compose up mongodb backend

# Test API endpoints
curl http://localhost:5500/health
curl http://localhost:5500/api/pets
```

### Test Frontend Only
```bash
# Build frontend image
docker build -t pet-shelter-frontend ../frontend

# Run with external API
docker run -p 3000:80 -e REACT_APP_API_URL=http://host.docker.internal:5500/api pet-shelter-frontend
```

## 📝 Environment Variables

### Override Default Settings
Create a `.env` file in the `docker` directory:
```bash
# docker/.env
MONGODB_ROOT_PASSWORD=your_secure_password
BACKEND_PORT=5500
FRONTEND_PORT=3000
```

### Development vs Production
```bash
# Development (with hot reload)
docker-compose -f docker-compose.yml -f docker-compose.dev.yml up

# Production (optimized builds)
docker-compose -f docker-compose.yml -f docker-compose.prod.yml up
```

## 🆘 Getting Help

### Check Configuration
```bash
# Validate compose file
docker-compose config

# Check Docker info
docker info
docker version
```

### Collect Diagnostic Info
```bash
# Save logs for debugging
docker-compose logs > docker-logs.txt

# Export container info
docker inspect pet-shelter-backend > backend-inspect.json
```

### Educational Support
- **Instructor:** Milan Dima (milan.dima@vives.be)
- **Course:** Computer Science - Web Development & DevOps
- **Institution:** Vives University College

## 💡 Tips for Success

1. **Always check logs first** - they usually contain the error details
2. **Start simple** - test one service at a time if needed
3. **Clean slate** - when in doubt, clean everything and rebuild
4. **Resource monitoring** - ensure Docker has enough memory/CPU
5. **Network inspection** - verify containers can communicate
6. **Version compatibility** - ensure Docker and Compose versions are recent

Remember: Docker issues are usually configuration or resource-related, and the logs will guide you to the solution! 🐳