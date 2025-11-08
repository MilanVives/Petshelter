#!/bin/bash

# Test Docker setup for Pet Shelter Application
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

set -e

echo "🐾 Testing Docker Configuration (dockerized branch)"
echo "=================================================="

# Check if we're on the right branch
CURRENT_BRANCH=$(git branch --show-current)
if [ "$CURRENT_BRANCH" != "dockerized" ]; then
    echo "⚠️  Warning: You're on branch '$CURRENT_BRANCH', expected 'dockerized'"
    echo "Switch to dockerized branch: git checkout dockerized"
    exit 1
fi

# Check Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed"
    exit 1
fi

if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker daemon is not running"
    exit 1
fi

echo "✅ Docker is available and running"

# Check Docker Compose
if command -v docker-compose &> /dev/null; then
    COMPOSE_CMD="docker-compose"
elif docker compose version &> /dev/null; then
    COMPOSE_CMD="docker compose"
else
    echo "❌ Docker Compose is not available"
    exit 1
fi

echo "✅ Docker Compose is available ($COMPOSE_CMD)"

# Validate docker-compose.yml
echo "🔍 Validating Docker Compose configuration..."
cd docker
$COMPOSE_CMD config --quiet
echo "✅ Docker Compose configuration is valid"

# Check if containers are already running
if $COMPOSE_CMD ps | grep -q "Up"; then
    echo "⚠️  Some containers are already running"
    echo "Stop them with: $COMPOSE_CMD down"
    $COMPOSE_CMD ps
    exit 1
fi

echo ""
echo "🚀 Configuration Test Complete!"
echo "==============================="
echo "✅ All checks passed"
echo "✅ Ready to run: ./scripts/start-docker-compose.sh"
echo ""
echo "📋 What will be started:"
echo "• MongoDB database (port 27017)"
echo "• Backend API (port 5500)"
echo "• Frontend React app (port 3000)"
echo ""
echo "🌐 Access URLs after startup:"
echo "• Frontend: http://localhost:3000"
echo "• Backend API: http://localhost:5500"
echo "• MongoDB: mongodb://admin:adminpass123@localhost:27017/petshelter"