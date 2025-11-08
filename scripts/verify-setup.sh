#!/bin/bash

# Setup Verification Script for Pet Shelter Application
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

echo "🐾 Pet Shelter Application - Setup Verification"
echo "==============================================="
echo "Educational MERN Stack Project by Milan Dima"
echo "Vives University College - Computer Science"
echo ""

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to check if a command exists
check_command() {
    if command -v $1 &> /dev/null; then
        echo -e "${GREEN}✅ $1 is installed${NC}"
        return 0
    else
        echo -e "${RED}❌ $1 is not installed${NC}"
        return 1
    fi
}

# Function to check if a file exists
check_file() {
    if [ -f "$1" ]; then
        echo -e "${GREEN}✅ $1 exists${NC}"
        return 0
    else
        echo -e "${RED}❌ $1 is missing${NC}"
        return 1
    fi
}

# Function to check if a directory exists
check_directory() {
    if [ -d "$1" ]; then
        echo -e "${GREEN}✅ $1 directory exists${NC}"
        return 0
    else
        echo -e "${RED}❌ $1 directory is missing${NC}"
        return 1
    fi
}

echo -e "${BLUE}📋 Checking Prerequisites...${NC}"
echo "================================"

# Check required commands
MISSING_COMMANDS=0
check_command "node" || ((MISSING_COMMANDS++))
check_command "npm" || ((MISSING_COMMANDS++))
check_command "docker" || ((MISSING_COMMANDS++))

# Check optional commands
echo ""
echo -e "${BLUE}📋 Checking Optional Tools...${NC}"
echo "============================="
check_command "docker-compose" || check_command "docker compose" || echo -e "${YELLOW}⚠️  Docker Compose not found (optional)${NC}"
check_command "kubectl" || echo -e "${YELLOW}⚠️  kubectl not found (optional for Kubernetes)${NC}"
check_command "mongosh" || check_command "mongo" || echo -e "${YELLOW}⚠️  MongoDB CLI not found (optional)${NC}"

echo ""
echo -e "${BLUE}📁 Checking Project Structure...${NC}"
echo "==============================="

# Check main directories
MISSING_DIRS=0
check_directory "backend" || ((MISSING_DIRS++))
check_directory "frontend" || ((MISSING_DIRS++))
check_directory "docker" || ((MISSING_DIRS++))
check_directory "k8s" || ((MISSING_DIRS++))
check_directory "scripts" || ((MISSING_DIRS++))

# Check backend files
echo ""
echo -e "${BLUE}🔧 Checking Backend Files...${NC}"
echo "=========================="
MISSING_BACKEND=0
check_file "backend/package.json" || ((MISSING_BACKEND++))
check_file "backend/src/server.js" || ((MISSING_BACKEND++))
check_file "backend/src/models/Pet.js" || ((MISSING_BACKEND++))
check_file "backend/src/routes/pets.js" || ((MISSING_BACKEND++))
check_file "backend/src/controllers/petController.js" || ((MISSING_BACKEND++))
check_file "backend/src/config/database.js" || ((MISSING_BACKEND++))
check_file "backend/Dockerfile" || ((MISSING_BACKEND++))
check_file "backend/.env" || ((MISSING_BACKEND++))

# Check frontend files
echo ""
echo -e "${BLUE}🎨 Checking Frontend Files...${NC}"
echo "=========================="
MISSING_FRONTEND=0
check_file "frontend/package.json" || ((MISSING_FRONTEND++))
check_file "frontend/src/App.js" || ((MISSING_FRONTEND++))
check_file "frontend/src/index.js" || ((MISSING_FRONTEND++))
check_file "frontend/src/services/api.js" || ((MISSING_FRONTEND++))
check_file "frontend/src/pages/Home.js" || ((MISSING_FRONTEND++))
check_file "frontend/src/pages/PetList.js" || ((MISSING_FRONTEND++))
check_file "frontend/src/components/Header.js" || ((MISSING_FRONTEND++))
check_file "frontend/Dockerfile" || ((MISSING_FRONTEND++))

# Check Docker files
echo ""
echo -e "${BLUE}🐳 Checking Docker Files...${NC}"
echo "========================"
MISSING_DOCKER=0
check_file "docker/docker-compose.yml" || ((MISSING_DOCKER++))
check_file "docker/mongo-init.js" || ((MISSING_DOCKER++))

# Check Kubernetes files
echo ""
echo -e "${BLUE}☸️  Checking Kubernetes Files...${NC}"
echo "=============================="
MISSING_K8S=0
check_file "k8s/namespace.yaml" || ((MISSING_K8S++))
check_file "k8s/configmap.yaml" || ((MISSING_K8S++))
check_file "k8s/secrets.yaml" || ((MISSING_K8S++))
check_file "k8s/mongodb-deployment.yaml" || ((MISSING_K8S++))
check_file "k8s/backend-deployment.yaml" || ((MISSING_K8S++))
check_file "k8s/frontend-deployment.yaml" || ((MISSING_K8S++))

# Check scripts
echo ""
echo -e "${BLUE}📜 Checking Scripts...${NC}"
echo "===================="
MISSING_SCRIPTS=0
check_file "scripts/start-local.sh" || ((MISSING_SCRIPTS++))
check_file "scripts/start-docker-compose.sh" || ((MISSING_SCRIPTS++))
check_file "scripts/deploy-k8s.sh" || ((MISSING_SCRIPTS++))

# Check documentation
echo ""
echo -e "${BLUE}📚 Checking Documentation...${NC}"
echo "=========================="
MISSING_DOCS=0
check_file "README.md" || ((MISSING_DOCS++))
check_file "DEVELOPMENT.md" || ((MISSING_DOCS++))
check_file "LICENSE" || ((MISSING_DOCS++))

# Summary
echo ""
echo -e "${BLUE}📊 Verification Summary${NC}"
echo "======================"

TOTAL_ISSUES=$((MISSING_COMMANDS + MISSING_DIRS + MISSING_BACKEND + MISSING_FRONTEND + MISSING_DOCKER + MISSING_K8S + MISSING_SCRIPTS + MISSING_DOCS))

if [ $TOTAL_ISSUES -eq 0 ]; then
    echo -e "${GREEN}🎉 All checks passed! Your Pet Shelter application is ready.${NC}"
    echo ""
    echo -e "${GREEN}🚀 Next Steps:${NC}"
    echo "1. Start MongoDB: mongod (or use Docker/Atlas)"
    echo "2. Run locally: ./scripts/start-local.sh"
    echo "3. Or with Docker: ./scripts/start-docker-compose.sh"
    echo "4. Or with Kubernetes: ./scripts/deploy-k8s.sh"
else
    echo -e "${RED}❌ Issues found: $TOTAL_ISSUES${NC}"
    echo ""
    echo -e "${YELLOW}🔧 To fix issues:${NC}"
    echo "• Install missing prerequisites"
    echo "• Re-run the setup process"
    echo "• Check the DEVELOPMENT.md guide"
fi

echo ""
echo -e "${BLUE}📖 Educational Project Information:${NC}"
echo "=================================="
echo "• Author: Milan Dima (milan.dima@vives.be)"
echo "• Institution: Vives University College"
echo "• Purpose: Learn MERN stack, Docker, and Kubernetes"
echo "• License: Creative Commons BY 4.0"
echo ""
echo "Happy learning! 🎓"