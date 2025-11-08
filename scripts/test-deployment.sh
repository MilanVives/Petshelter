#!/bin/bash

# Test Deployment Script for Pet Shelter Application
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

echo "🧪 Testing Pet Shelter Kubernetes Deployment"
echo "============================================"

# Check if deployment exists
if ! kubectl get namespace pet-shelter &> /dev/null; then
    echo "❌ Pet shelter namespace not found. Please deploy first with ./deploy-k8s.sh"
    exit 1
fi

echo "📋 Deployment Status:"
echo "===================="
kubectl get pods -n pet-shelter
echo ""
kubectl get services -n pet-shelter
echo ""
kubectl get ingress -n pet-shelter
echo ""

# Test backend health directly
echo "🔍 Testing Backend Health:"
echo "=========================="
BACKEND_POD=$(kubectl get pods -l app=pet-shelter,component=backend -n pet-shelter -o jsonpath='{.items[0].metadata.name}')
if [ -n "$BACKEND_POD" ]; then
    echo "Testing backend pod directly..."
    kubectl exec -n pet-shelter $BACKEND_POD -- curl -s http://localhost:5500/health | head -c 200
    echo ""
else
    echo "❌ No backend pod found"
fi

# Test MongoDB connectivity
echo ""
echo "🗃️  Testing MongoDB:"
echo "==================="
MONGODB_POD=$(kubectl get pods -l app=pet-shelter,component=database -n pet-shelter -o jsonpath='{.items[0].metadata.name}')
if [ -n "$MONGODB_POD" ]; then
    echo "MongoDB pod status: $(kubectl get pod $MONGODB_POD -n pet-shelter -o jsonpath='{.status.phase}')"
    # Test MongoDB connection
    kubectl exec -n pet-shelter $MONGODB_POD -- mongosh --eval "db.runCommand('ping')" --quiet || echo "MongoDB connection test failed"
else
    echo "❌ No MongoDB pod found"
fi

# Test services via port-forward (non-blocking)
echo ""
echo "🌐 Testing Service Connectivity:"
echo "==============================="

if kubectl config current-context | grep -q minikube; then
    MINIKUBE_IP=$(minikube ip)
    echo "Minikube IP: $MINIKUBE_IP"
    
    # Test NodePort services
    echo ""
    echo "Testing NodePort access..."
    
    # Test backend NodePort
    echo -n "Backend (NodePort :30500): "
    if curl -s --connect-timeout 5 "http://$MINIKUBE_IP:30500/health" > /dev/null; then
        echo "✅ Accessible"
    else
        echo "❌ Not accessible"
    fi
    
    # Test frontend NodePort
    echo -n "Frontend (NodePort :30080): "
    if curl -s --connect-timeout 5 "http://$MINIKUBE_IP:30080" > /dev/null; then
        echo "✅ Accessible"
    else
        echo "❌ Not accessible"
    fi
    
    # Test frontend API proxy
    echo -n "Frontend API Proxy (/api): "
    if curl -s --connect-timeout 5 "http://$MINIKUBE_IP:30080/api/health" > /dev/null; then
        echo "✅ Proxy working"
    else
        echo "❌ Proxy not working"
    fi
    
    echo ""
    echo "🔗 Access URLs:"
    echo "==============="
    echo "Frontend: http://$MINIKUBE_IP:30080"
    echo "Backend API: http://$MINIKUBE_IP:30500"
    echo ""
    echo "📝 Add to /etc/hosts for Ingress:"
    echo "$MINIKUBE_IP pet-shelter.local"
    echo "Then visit: http://pet-shelter.local"
fi

echo ""
echo "🛠️  Troubleshooting Commands:"
echo "============================="
echo "View backend logs: kubectl logs -l app=pet-shelter,component=backend -n pet-shelter --tail=50"
echo "View frontend logs: kubectl logs -l app=pet-shelter,component=frontend -n pet-shelter --tail=50"
echo "View MongoDB logs: kubectl logs -l app=pet-shelter,component=database -n pet-shelter --tail=50"
echo "Port forward frontend: kubectl port-forward service/frontend-service 3000:80 -n pet-shelter"
echo "Port forward backend: kubectl port-forward service/backend-service 5500:5500 -n pet-shelter"