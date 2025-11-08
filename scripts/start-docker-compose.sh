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

# Get the script directory to handle relative paths correctly
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
DOCKER_DIR="$PROJECT_ROOT/docker"

# Check if docker directory exists
if [ ! -d "$DOCKER_DIR" ]; then
    echo "❌ Docker directory not found at: $DOCKER_DIR"
    echo "Please run this script from the project root or ensure docker/ directory exists"
    exit 1
fi

cd "$DOCKER_DIR"

# Use docker-compose or docker compose based on availability
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
else
    COMPOSE_CMD="docker compose"
fi

# Build and start all services
$COMPOSE_CMD up --build -d

echo "⏳ Waiting for services to be ready..."

# Wait for MongoDB to be healthy
echo "Waiting for MongoDB..."
timeout 60 bash -c 'until docker logs pet-shelter-mongodb 2>&1 | grep -q "Waiting for connections"; do sleep 2; done'

# Wait for Backend to be healthy
echo "Waiting for Backend API..."
timeout 60 bash -c 'until curl -s http://localhost:5500/health > /dev/null; do sleep 2; done'

# Wait for Frontend to be ready
echo "Waiting for Frontend..."
timeout 30 bash -c 'until curl -s http://localhost:3000 > /dev/null; do sleep 2; done'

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