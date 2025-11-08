#!/bin/bash

# Kubernetes Deployment Script for Pet Shelter Application
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

set -e  # Exit on any error

echo "🐾 Deploying Pet Shelter Application to Kubernetes"
echo "=================================================="

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed or not in PATH"
    exit 1
fi

# Check if Docker is available
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed or not in PATH"
    exit 1
fi

echo "📦 Building Docker images..."

# Build backend image
echo "Building backend image..."
cd ../backend
docker build -t pet-shelter-backend:latest .

# Build frontend image
echo "Building frontend image..."
cd ../frontend
docker build -t pet-shelter-frontend:latest .

cd ../scripts

echo "🚀 Deploying to Kubernetes..."

# Create namespace
echo "Creating namespace..."
kubectl apply -f ../k8s/namespace.yaml

# Apply ConfigMap and Secrets
echo "Applying configuration..."
kubectl apply -f ../k8s/configmap.yaml
kubectl apply -f ../k8s/secrets.yaml

# Deploy MongoDB
echo "Deploying MongoDB..."
kubectl apply -f ../k8s/mongodb-deployment.yaml

# Wait for MongoDB to be ready
echo "Waiting for MongoDB to be ready..."
kubectl wait --for=condition=ready pod -l component=database -n pet-shelter --timeout=300s

# Deploy Backend
echo "Deploying Backend..."
kubectl apply -f ../k8s/backend-deployment.yaml

# Wait for Backend to be ready
echo "Waiting for Backend to be ready..."
kubectl wait --for=condition=ready pod -l component=backend -n pet-shelter --timeout=300s

# Deploy Frontend
echo "Deploying Frontend..."
kubectl apply -f ../k8s/frontend-deployment.yaml

# Wait for Frontend to be ready
echo "Waiting for Frontend to be ready..."
kubectl wait --for=condition=ready pod -l component=frontend -n pet-shelter --timeout=300s

# Optional: Apply Ingress
if [ -f "../k8s/ingress.yaml" ]; then
    echo "Applying Ingress..."
    kubectl apply -f ../k8s/ingress.yaml
fi

echo ""
echo "✅ Deployment completed successfully!"
echo ""
echo "📋 Deployment Summary:"
echo "====================="
kubectl get pods -n pet-shelter
echo ""
kubectl get services -n pet-shelter
echo ""

# Get service URLs
echo "🌐 Access URLs:"
echo "==============="

# Get NodePort or LoadBalancer info
FRONTEND_SERVICE=$(kubectl get service frontend-service -n pet-shelter -o jsonpath='{.spec.type}')
if [ "$FRONTEND_SERVICE" = "LoadBalancer" ]; then
    FRONTEND_URL=$(kubectl get service frontend-service -n pet-shelter -o jsonpath='{.status.loadBalancer.ingress[0].ip}')
    if [ -z "$FRONTEND_URL" ]; then
        echo "Frontend: Waiting for LoadBalancer IP... Use 'kubectl get services -n pet-shelter' to check"
    else
        echo "Frontend: http://$FRONTEND_URL"
    fi
elif [ "$FRONTEND_SERVICE" = "NodePort" ]; then
    NODE_PORT=$(kubectl get service frontend-service -n pet-shelter -o jsonpath='{.spec.ports[0].nodePort}')
    echo "Frontend: http://localhost:$NODE_PORT"
else
    echo "Frontend: Use port-forward - kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
fi

BACKEND_SERVICE=$(kubectl get service backend-service -n pet-shelter -o jsonpath='{.spec.type}')
if [ "$BACKEND_SERVICE" = "NodePort" ]; then
    NODE_PORT=$(kubectl get service backend-service -n pet-shelter -o jsonpath='{.spec.ports[0].nodePort}')
    echo "Backend API: http://localhost:$NODE_PORT"
else
    echo "Backend API: Use port-forward - kubectl port-forward service/backend-service 5500:5500 -n pet-shelter"
fi

echo ""
echo "📚 Educational Notes:"
echo "===================="
echo "• This deployment demonstrates a 3-tier architecture in Kubernetes"
echo "• Each tier (database, backend, frontend) runs in separate pods"
echo "• Configuration is managed through ConfigMaps and Secrets"
echo "• Services provide internal networking between components"
echo "• Health checks ensure pods are ready before routing traffic"
echo ""
echo "🔧 Useful Commands:"
echo "==================="
echo "• View logs: kubectl logs -f deployment/backend-deployment -n pet-shelter"
echo "• Scale backend: kubectl scale deployment backend-deployment --replicas=3 -n pet-shelter"
echo "• Port forward: kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
echo "• Delete deployment: kubectl delete namespace pet-shelter"