#!/bin/bash

# Docker Verification Script for Pet Shelter Application
# Educational MERN Stack Project - DOCKERIZED BRANCH
# Author: Milan Dima <milan.dima@vives.be>

set -e

echo "🐾 Docker Setup Verification (dockerized branch)"
echo "==============================================="
echo "Educational project by Milan Dima - Vives University College"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Check current branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "dockerized" ]; then
    echo -e "${RED}❌ Wrong branch: '$CURRENT_BRANCH'${NC}"
    echo "Please switch to dockerized branch: git checkout dockerized"
    exit 1
fi

echo -e "${GREEN}✅ On correct branch: dockerized${NC}"

# Test Docker availability
echo -e "${BLUE}🔍 Testing Docker setup...${NC}"

if ! command -v docker &> /dev/null; then
    echo -e "${RED}❌ Docker not found${NC}"
    exit 1
fi

if ! docker info > /dev/null 2>&1; then
    echo -e "${RED}❌ Docker daemon not running${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Docker is available and running${NC}"

# Test Docker Compose
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
elif docker compose version &> /dev/null; then
    COMPOSE_CMD="docker compose"
else
    echo -e "${RED}❌ Docker Compose not available${NC}"
    exit 1
fi

echo -e "${GREEN}✅ Docker Compose available: $COMPOSE_CMD${NC}"

# Test configuration validity
echo -e "${BLUE}🔍 Testing Docker Compose configuration...${NC}"

# Navigate to the docker directory - check if we're already in project root or docker dir
if [ -f "docker-compose.yml" ]; then
    # Already in docker directory
    echo "✅ Running from docker directory"
elif [ -d "docker" ] && [ -f "docker/docker-compose.yml" ]; then
    # In project root, need to cd to docker
    echo "📁 Navigating to docker directory..."
    cd docker
else
    echo -e "${RED}❌ Cannot find docker-compose.yml file${NC}"
    echo "Please run this script from the project root or docker directory"
    exit 1
fi
if ! $COMPOSE_CMD config --quiet; then
    echo -e "${RED}❌ Docker Compose configuration invalid${NC}"
    exit 1
fi
echo -e "${GREEN}✅ Docker Compose configuration valid${NC}"

# Test image builds
echo -e "${BLUE}🔍 Testing Docker image builds...${NC}"

echo "Building backend image..."
if ! $COMPOSE_CMD build backend > /dev/null 2>&1; then
    echo -e "${RED}❌ Backend build failed${NC}"
    echo "Run: docker-compose build backend"
    exit 1
fi
echo -e "${GREEN}✅ Backend image builds successfully${NC}"

echo "Building frontend image..."
if ! $COMPOSE_CMD build frontend > /dev/null 2>&1; then
    echo -e "${RED}❌ Frontend build failed${NC}"
    echo "Run: docker-compose build frontend"
    exit 1
fi
echo -e "${GREEN}✅ Frontend image builds successfully${NC}"

# Check for running containers
if $COMPOSE_CMD ps | grep -q "Up"; then
    echo -e "${YELLOW}⚠️  Some containers are already running${NC}"
    echo "Current status:"
    $COMPOSE_CMD ps
    echo ""
    echo "To stop: $COMPOSE_CMD down"
    echo "To test startup: $COMPOSE_CMD down && $COMPOSE_CMD up"
else
    echo -e "${GREEN}✅ No containers currently running${NC}"
fi

echo ""
echo -e "${GREEN}🎉 Docker Verification Complete!${NC}"
echo "================================="
echo "✅ All Docker components working properly"
echo "✅ Images build successfully"
echo "✅ Configuration is valid"
echo ""
echo -e "${BLUE}📋 Ready to run:${NC}"
echo "• Quick test: ./scripts/test-docker.sh"
echo "• Full deployment: ./scripts/start-docker-compose.sh"
echo ""
echo -e "${BLUE}🌐 Expected URLs after startup:${NC}"
echo "• Frontend: http://localhost:3000"
echo "• Backend API: http://localhost:5500"
echo "• MongoDB: mongodb://admin:adminpass123@localhost:27017/petshelter"
echo ""
echo -e "${BLUE}🔧 Troubleshooting:${NC}"
echo "• View logs: $COMPOSE_CMD logs -f [service-name]"
echo "• Rebuild: $COMPOSE_CMD build --no-cache"
echo "• Clean start: $COMPOSE_CMD down -v && $COMPOSE_CMD up --build"
echo "• See DOCKER_TROUBLESHOOTING.md for detailed help"
echo ""
echo -e "${GREEN}Happy containerizing! 🐳${NC}"