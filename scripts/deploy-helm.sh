#!/bin/bash

# Helm Deployment Script for Pet Shelter Application
# Educational MERN Stack Project - HELM BRANCH
# Author: Milan Dima <milan.dima@vives.be>

set -e  # Exit on any error

echo "🐾 Pet Shelter - Helm Chart Deployment (helm branch)"
echo "===================================================="
echo "Educational project by Milan Dima - Vives University College"
echo ""

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed or not in PATH"
    echo "Please install kubectl to interact with Kubernetes"
    exit 1
fi

# Check if Helm is available
if ! command -v helm &> /dev/null; then
    echo "❌ Helm is not installed or not in PATH"
    echo "Please install Helm v3"
    exit 1
fi

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed or not in PATH"
    echo "Please install Docker to build images"
    exit 1
fi

RELEASE_NAME="pet-shelter"
NAMESPACE="pet-shelter-ns"
CHART_PATH="./helm/pet-shelter"

echo "📦 Building Docker images..."

# Build backend image
echo "Building backend image..."
cd backend
docker build -t pet-shelter-backend:latest .

# Build frontend image
echo "Building frontend image..."
cd ../frontend
docker build -t pet-shelter-frontend:latest .

cd ..

echo "🚀 Deploying with Helm..."

# Check if release exists
if helm list -n $NAMESPACE | grep -q $RELEASE_NAME; then
    echo "📈 Upgrading existing release..."
    helm upgrade $RELEASE_NAME $CHART_PATH \
        --namespace $NAMESPACE \
        --wait \
        --timeout 10m \
        --values $CHART_PATH/values.yaml
else
    echo "🆕 Installing new release..."
    helm install $RELEASE_NAME $CHART_PATH \
        --namespace $NAMESPACE \
        --create-namespace \
        --wait \
        --timeout 10m \
        --values $CHART_PATH/values.yaml
fi

echo ""
echo "✅ Helm Deployment Completed!"
echo ""
echo "📋 Release Information:"
echo "======================"
helm status $RELEASE_NAME -n $NAMESPACE

echo ""
echo "📊 Kubernetes Resources:"
echo "======================="
kubectl get all -n $NAMESPACE

echo ""
echo "🌐 Access Information:"
echo "====================="

# Get service information
FRONTEND_SERVICE_TYPE=$(kubectl get service ${RELEASE_NAME}-frontend -n $NAMESPACE -o jsonpath='{.spec.type}')

if [ "$FRONTEND_SERVICE_TYPE" = "LoadBalancer" ]; then
    EXTERNAL_IP=$(kubectl get service ${RELEASE_NAME}-frontend -n $NAMESPACE -o jsonpath='{.status.loadBalancer.ingress[0].ip}')
    if [ -z "$EXTERNAL_IP" ]; then
        echo "Frontend: Waiting for LoadBalancer IP..."
        echo "Run: kubectl get services -n $NAMESPACE"
    else
        echo "Frontend: http://$EXTERNAL_IP"
    fi
elif [ "$FRONTEND_SERVICE_TYPE" = "NodePort" ]; then
    NODE_PORT=$(kubectl get service ${RELEASE_NAME}-frontend -n $NAMESPACE -o jsonpath='{.spec.ports[0].nodePort}')
    echo "Frontend: http://localhost:$NODE_PORT"
else
    echo "Frontend: kubectl port-forward service/${RELEASE_NAME}-frontend 3000:80 -n $NAMESPACE"
fi

echo "Backend API: kubectl port-forward service/${RELEASE_NAME}-backend 5500:5500 -n $NAMESPACE"

echo ""
echo "📚 Learning Focus (helm branch):"
echo "================================"
echo "• Helm chart structure and templating"
echo "• Values-based configuration management"
echo "• Release lifecycle management"
echo "• Template functions and helpers"
echo "• Production-ready Kubernetes deployments"
echo ""
echo "🔧 Useful Helm Commands:"
echo "========================"
echo "• View values: helm get values $RELEASE_NAME -n $NAMESPACE"
echo "• View manifest: helm get manifest $RELEASE_NAME -n $NAMESPACE"
echo "• Rollback: helm rollback $RELEASE_NAME 1 -n $NAMESPACE"
echo "• Uninstall: helm uninstall $RELEASE_NAME -n $NAMESPACE"
echo "• History: helm history $RELEASE_NAME -n $NAMESPACE"
echo ""
echo "🔧 Useful Kubectl Commands:"
echo "==========================="
echo "• View logs: kubectl logs -f deployment/${RELEASE_NAME}-backend -n $NAMESPACE"
echo "• Scale: kubectl scale deployment ${RELEASE_NAME}-backend --replicas=3 -n $NAMESPACE"
echo "• Describe: kubectl describe pod -l app.kubernetes.io/name=pet-shelter -n $NAMESPACE"
echo ""
echo "🎓 Educational Benefits:"
echo "========================"
echo "• Package management for Kubernetes"
echo "• Template-driven configuration"
echo "• Version control for deployments"
echo "• Environment-specific customization"
echo "• Production deployment patterns"
echo ""
echo "Happy learning with Helm! 📊"