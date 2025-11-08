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

# Determine base directory - check if we're in scripts dir or project root
if [ -d "backend" ] && [ -d "frontend" ]; then
    # Running from project root
    BASE_DIR="$PWD"
elif [ -d "../backend" ] && [ -d "../frontend" ]; then
    # Running from scripts directory
    BASE_DIR="$PWD/.."
else
    echo "❌ Cannot find backend and frontend directories"
    echo "Please run this script from project root or scripts directory"
    exit 1
fi

# Check if we're using minikube and enable ingress
if kubectl config current-context | grep -q minikube; then
    echo "🔧 Configuring Minikube..."
    
    # Enable ingress addon
    echo "Enabling ingress addon..."
    minikube addons enable ingress
    
    # Get minikube IP for reference
    MINIKUBE_IP=$(minikube ip)
    echo "Minikube IP: $MINIKUBE_IP"
fi

# Build backend image
echo "Building backend image..."
cd "$BASE_DIR/backend"
docker build -t pet-shelter-backend:latest .

# Build frontend image
echo "Building frontend image..."
cd "$BASE_DIR/frontend"
docker build -t pet-shelter-frontend:latest .

# Load images into Minikube (if using Minikube)
if kubectl config current-context | grep -q minikube; then
    echo "Loading images into Minikube..."
    minikube image load pet-shelter-backend:latest
    minikube image load pet-shelter-frontend:latest
fi

# Return to script directory
cd "$BASE_DIR/scripts" 2>/dev/null || cd "$BASE_DIR"

echo "🚀 Deploying to Kubernetes..."

# Create namespace
echo "Creating namespace..."
kubectl apply -f "$BASE_DIR/k8s/namespace.yaml"

# Apply ConfigMap and Secrets
echo "Applying configuration..."
kubectl apply -f "$BASE_DIR/k8s/configmap.yaml"
kubectl apply -f "$BASE_DIR/k8s/secrets.yaml"

# Deploy MongoDB
echo "Deploying MongoDB..."
kubectl apply -f "$BASE_DIR/k8s/mongodb-deployment.yaml"

# Wait for MongoDB to be ready
echo "Waiting for MongoDB to be ready..."
echo "Checking pod status..."
kubectl get pods -l app=pet-shelter,component=database -n pet-shelter

# Wait for pod to exist first
echo "Waiting for MongoDB pod to be created..."
kubectl wait --for=condition=PodScheduled pod -l app=pet-shelter,component=database -n pet-shelter --timeout=60s

# Check pod status before waiting for ready
echo "Current pod status:"
kubectl get pods -l app=pet-shelter,component=database -n pet-shelter -o wide

# Wait for pod to be ready
echo "Waiting for pod to be ready (timeout: 10 minutes)..."
kubectl wait --for=condition=ready pod -l app=pet-shelter,component=database -n pet-shelter --timeout=600s

# Show MongoDB logs if still having issues
if [ $? -ne 0 ]; then
    echo "❌ MongoDB failed to become ready. Showing detailed status:"
    kubectl describe pods -l app=pet-shelter,component=database -n pet-shelter
    echo ""
    echo "MongoDB logs:"
    kubectl logs -l app=pet-shelter,component=database -n pet-shelter --tail=100
    exit 1
fi

echo "✅ MongoDB is ready!"

# Deploy Backend
echo "Deploying Backend..."
kubectl apply -f "$BASE_DIR/k8s/backend-deployment.yaml"

# Wait for Backend to be ready
echo "Waiting for Backend to be ready..."
echo "Checking backend pod status..."
kubectl get pods -l app=pet-shelter,component=backend -n pet-shelter -o wide

echo "Waiting for backend pod to be ready (timeout: 10 minutes)..."
kubectl wait --for=condition=ready pod -l app=pet-shelter,component=backend -n pet-shelter --timeout=600s

# Show Backend logs if still having issues
if [ $? -ne 0 ]; then
    echo "❌ Backend failed to become ready. Showing detailed status:"
    kubectl describe pods -l app=pet-shelter,component=backend -n pet-shelter
    echo ""
    echo "Backend logs:"
    kubectl logs -l app=pet-shelter,component=backend -n pet-shelter --tail=100
    exit 1
fi

echo "✅ Backend is ready!"

# Deploy Frontend
echo "Deploying Frontend..."
kubectl apply -f "$BASE_DIR/k8s/frontend-deployment.yaml"

# Wait for Frontend to be ready
echo "Waiting for Frontend to be ready..."
kubectl wait --for=condition=ready pod -l app=pet-shelter,component=frontend -n pet-shelter --timeout=300s

# Apply Ingress
echo "Applying Ingress..."
kubectl apply -f "$BASE_DIR/k8s/ingress.yaml"

echo ""
echo "✅ Deployment completed successfully!"
echo ""
echo "📋 Deployment Summary:"
echo "====================="
kubectl get pods -n pet-shelter
echo ""
kubectl get services -n pet-shelter
echo ""
kubectl get ingress -n pet-shelter

# Get service URLs
echo "🌐 Access URLs:"
echo "==============="

if kubectl config current-context | grep -q minikube; then
    MINIKUBE_IP=$(minikube ip)
    echo "Frontend (NodePort): http://$MINIKUBE_IP:30080"
    echo "Backend API (NodePort): http://$MINIKUBE_IP:30500"
    echo ""
    echo "🔧 Alternative access methods:"
    echo "Ingress (add to /etc/hosts): $MINIKUBE_IP pet-shelter.local"
    echo "Then access: http://pet-shelter.local"
    echo ""
    echo "Port forwarding:"
    echo "kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
    echo "kubectl port-forward service/backend-service 5500:5500 -n pet-shelter"
else
    # Non-minikube cluster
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
fi

echo ""
echo "📚 Educational Notes:"
echo "===================="
echo "• This deployment demonstrates a 3-tier architecture in Kubernetes"
echo "• Each tier (database, backend, frontend) runs in separate pods"
echo "• Configuration is managed through ConfigMaps and Secrets"
echo "• Services provide internal networking between components"
echo "• Health checks ensure pods are ready before routing traffic"
echo "• Ingress provides external access with path-based routing"
echo ""
echo "🔧 Useful Commands:"
echo "==================="
echo "• View logs: kubectl logs -f deployment/backend-deployment -n pet-shelter"
echo "• Scale backend: kubectl scale deployment backend-deployment --replicas=3 -n pet-shelter"
echo "• Port forward: kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
echo "• Delete deployment: kubectl delete namespace pet-shelter"
echo "• Check ingress: kubectl get ingress -n pet-shelter"