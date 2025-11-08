#!/bin/bash

# Minikube Setup Script for Pet Shelter Application
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

set -e

echo "🐾 Setting up Pet Shelter Application on Minikube"
echo "================================================="

# Check if minikube is installed
if ! command -v minikube &> /dev/null; then
    echo "❌ Minikube is not installed. Please install minikube first."
    exit 1
fi

# Start minikube if not running
if ! minikube status | grep -q "Running"; then
    echo "🚀 Starting Minikube..."
    minikube start --driver=docker --memory=4096 --cpus=2
fi

echo "🔧 Configuring Minikube addons..."

# Enable required addons
minikube addons enable ingress
minikube addons enable ingress-dns

# Wait for ingress controller to be ready
echo "⏳ Waiting for ingress controller to be ready..."
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=300s

echo "✅ Minikube setup completed!"
echo ""
echo "📋 Minikube Status:"
minikube status
echo ""
echo "🌐 Minikube IP: $(minikube ip)"
echo ""
echo "🔧 Next steps:"
echo "1. Run: ./deploy-k8s.sh"
echo "2. Access via: http://$(minikube ip):30080 (Frontend) and http://$(minikube ip):30500 (Backend API)"
echo "3. Or use ingress: Add '$(minikube ip) pet-shelter.local' to /etc/hosts, then visit http://pet-shelter.local"