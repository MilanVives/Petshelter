#!/bin/bash

# Docker Compose Startup Script for Pet Shelter Application
# Educational MERN Stack Project - DOCKERIZED BRANCH
# Author: Milan Dima <milan.dima@vives.be>

set -e  # Exit on any error

echo "🐾 Pet Shelter - Dockerized MERN Stack (dockerized branch)"
echo "=========================================================="
echo "Educational project by Milan Dima - Vives University College"
echo ""

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed or not in PATH"
    echo "Please install Docker Desktop"
    exit 1
fi

# Check if Docker Compose is available
if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
    echo "❌ Docker Compose is not installed or not in PATH"
    echo "Please install Docker Compose"
    exit 1
fi

echo "🏗️  Building and starting containers..."

# Navigate to the docker directory - check if we're already in project root or docker dir
if [ -f "docker-compose.yml" ]; then
    # Already in docker directory
    echo "✅ Running from docker directory"
elif [ -d "docker" ] && [ -f "docker/docker-compose.yml" ]; then
    # In project root, need to cd to docker
    echo "📁 Navigating to docker directory..."
    cd docker
else
    echo "❌ Cannot find docker-compose.yml file"
    echo "Please run this script from the project root or docker directory"
    exit 1
fi

# Use docker-compose or docker compose based on availability
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
else
    COMPOSE_CMD="docker compose"
fi

# Build and start all services
$COMPOSE_CMD up --build -d

echo "⏳ Waiting for services to be ready..."

# Function to wait for a service with a simple retry mechanism
wait_for_service() {
    local url=$1
    local service_name=$2
    local max_attempts=30
    local attempt=1
    
    echo "Waiting for $service_name..."
    while [ $attempt -le $max_attempts ]; do
        if curl -s "$url" > /dev/null 2>&1; then
            echo "✅ $service_name is ready!"
            return 0
        fi
        echo "⏺️  Attempt $attempt/$max_attempts - $service_name not ready yet..."
        sleep 3
        attempt=$((attempt + 1))
    done
    echo "⚠️  $service_name took longer than expected to start"
    return 1
}

# Wait for MongoDB (check container logs)
echo "Waiting for MongoDB..."
attempt=1
while [ $attempt -le 20 ]; do
    if docker logs pet-shelter-mongodb 2>&1 | grep -q "Waiting for connections"; then
        echo "✅ MongoDB is ready!"
        break
    fi
    echo "⏺️  Attempt $attempt/20 - MongoDB not ready yet..."
    sleep 3
    attempt=$((attempt + 1))
done

# Wait for Backend to be healthy
wait_for_service "http://localhost:5500/health" "Backend API"

# Wait for Frontend to be ready
wait_for_service "http://localhost:3000" "Frontend"

echo ""
echo "✅ Dockerized Application Started!"
echo ""
echo "🌐 Access URLs:"
echo "==============="
echo "• Frontend: http://localhost:3000"
echo "• Backend API: http://localhost:5500"
echo "• API Health: http://localhost:5500/health"
echo "• MongoDB: mongodb://admin:adminpass123@localhost:27017/petshelter"
echo ""
echo "📊 Container Status:"
echo "==================="
$COMPOSE_CMD ps

echo ""
echo "📚 Learning Focus (dockerized branch):"
echo "======================================"
echo "• All services running in separate containers"
echo "• Frontend (React) → Backend (Express) → Database (MongoDB)"
echo "• Data persisted in Docker volumes"
echo "• Services communicate through Docker network"
echo "• Environment variables configure deployment"
echo ""
echo "🔧 Useful Commands:"
echo "==================="
echo "• View logs: $COMPOSE_CMD logs -f [service-name]"
echo "• Stop services: $COMPOSE_CMD down"
echo "• Rebuild: $COMPOSE_CMD up --build"
echo "• Scale backend: $COMPOSE_CMD up -d --scale backend=3"
echo ""
echo "🚀 Next Steps:"
echo "=============="
echo "• Explore the containerized architecture"
echo "• Try scaling services with Docker Compose"
echo "• Check container logs and health status"
echo "• Ready for Kubernetes? → git checkout kubernetes"
echo ""
echo "🛑 To stop: Run '$COMPOSE_CMD down' or '$COMPOSE_CMD down -v' (removes volumes)"