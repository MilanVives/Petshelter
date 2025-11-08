#!/bin/bash

# Minikube Service Access Helper
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

echo "🐾 Pet Shelter - Minikube Access Helper"
echo "======================================="

# Check if minikube is running
if ! minikube status | grep -q "Running"; then
    echo "❌ Minikube is not running. Please start minikube first."
    exit 1
fi

# Check if namespace exists
if ! kubectl get namespace pet-shelter &> /dev/null; then
    echo "❌ Pet shelter namespace not found. Please deploy the application first."
    exit 1
fi

MINIKUBE_IP=$(minikube ip)
echo "🔧 Minikube IP: $MINIKUBE_IP"
echo ""

# Check service status
echo "📋 Service Status:"
echo "=================="
kubectl get services -n pet-shelter

echo ""
echo "🌐 Access URLs:"
echo "==============="
echo "Frontend: http://$MINIKUBE_IP:30080"
echo "Backend API: http://$MINIKUBE_IP:30500"
echo ""

# Test backend health
echo "🔍 Testing Backend Health:"
echo "=========================="
if curl -s "http://$MINIKUBE_IP:30500/health" > /dev/null; then
    echo "✅ Backend is responding"
    curl -s "http://$MINIKUBE_IP:30500/health" | head -c 200
    echo ""
else
    echo "❌ Backend is not responding"
    echo "Check backend logs: kubectl logs -l app=pet-shelter,component=backend -n pet-shelter"
fi

echo ""
echo "🔧 Alternative Access Methods:"
echo "=============================="
echo "Port forwarding (run in separate terminals):"
echo "kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
echo "kubectl port-forward service/backend-service 5500:5500 -n pet-shelter"
echo ""
echo "Ingress (requires adding to /etc/hosts):"
echo "echo '$MINIKUBE_IP pet-shelter.local' | sudo tee -a /etc/hosts"
echo "Then access: http://pet-shelter.local"
echo ""
echo "Minikube service tunnel (opens in browser):"
echo "minikube service frontend-service -n pet-shelter"
echo "minikube service backend-service -n pet-shelter"