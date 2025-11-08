#!/bin/bash

# Test MongoDB Deployment Script
# Educational MERN Stack Project
# Author: Milan Dima <milan.dima@vives.be>

set -e

echo "🧪 Testing MongoDB Deployment"
echo "============================="

# Check if kubectl is available
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed or not in PATH"
    exit 1
fi

# Determine base directory
if [ -d "k8s" ]; then
    BASE_DIR="."
elif [ -d "../k8s" ]; then
    BASE_DIR=".."
else
    echo "❌ Cannot find k8s directory"
    exit 1
fi

echo "📋 Checking if namespace exists..."
kubectl get namespace pet-shelter &>/dev/null || {
    echo "Creating namespace..."
    kubectl apply -f "$BASE_DIR/k8s/namespace.yaml"
}

echo "📋 Checking if secrets and config exist..."
kubectl get secret pet-shelter-secrets -n pet-shelter &>/dev/null || {
    echo "Creating secrets..."
    kubectl apply -f "$BASE_DIR/k8s/secrets.yaml"
}

kubectl get configmap pet-shelter-config -n pet-shelter &>/dev/null || {
    echo "Creating config..."
    kubectl apply -f "$BASE_DIR/k8s/configmap.yaml"
}

echo "🗄️ Deploying MongoDB..."
kubectl apply -f "$BASE_DIR/k8s/mongodb-deployment.yaml"

echo "⏳ Waiting for MongoDB pod to start..."
sleep 10

echo "📊 Current pod status:"
kubectl get pods -l app=pet-shelter,component=database -n pet-shelter

echo "📋 Pod events:"
kubectl get events -n pet-shelter --sort-by='.lastTimestamp' | tail -10

echo "📄 Pod description:"
POD_NAME=$(kubectl get pods -l app=pet-shelter,component=database -n pet-shelter -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || echo "")
if [ -n "$POD_NAME" ]; then
    echo "Pod: $POD_NAME"
    kubectl describe pod "$POD_NAME" -n pet-shelter | tail -20
    
    echo "📋 Recent pod logs:"
    kubectl logs "$POD_NAME" -n pet-shelter --tail=20 || echo "No logs available yet"
else
    echo "❌ No MongoDB pod found"
fi

echo ""
echo "🔍 Troubleshooting commands:"
echo "kubectl get pods -n pet-shelter -w"
echo "kubectl logs -f deployment/mongodb-deployment -n pet-shelter"
echo "kubectl describe pod [POD_NAME] -n pet-shelter"