#!/bin/bash

# Task Chatbot - Deployment Script for Minikube
# This script builds and deploys the application to Minikube

set -e

echo "🚀 Starting Task Chatbot Deployment..."

# Step 1: Check if Minikube is running
echo "📦 Checking Minikube status..."
if ! minikube status > /dev/null 2>&1; then
    echo "⚠️  Minikube is not running. Starting Minikube..."
    minikube start --driver=docker
else
    echo "✅ Minikube is already running"
fi

# Step 2: Build Docker images
echo "🐳 Building Docker images..."

echo "   Building backend image..."
docker build -t backend:latest ./backend

echo "   Building frontend image..."
docker build -t frontend:latest ./frontend

# Step 3: Load images into Minikube
echo "📥 Loading images into Minikube..."
minikube image load backend:latest
minikube image load frontend:latest

# Step 4: Deploy with Helm
echo "☸️  Deploying with Helm..."

# Check if release already exists
if helm list | grep -q task-chatbot; then
    echo "   Upgrading existing release..."
    helm upgrade task-chatbot ./helm-chart
else
    echo "   Installing new release..."
    helm install task-chatbot ./helm-chart
fi

# Step 5: Wait for deployment
echo "⏳ Waiting for pods to be ready..."
kubectl wait --for=condition=ready pod -l app.kubernetes.io/name=hackerone-phase4 --timeout=120s

# Step 6: Get service URL
echo "✅ Deployment complete!"
echo ""
echo "📱 Access your application:"
minikube service task-chatbot-frontend --url

echo ""
echo "📊 View pods:"
echo "   kubectl get pods"
echo ""
echo "📋 View services:"
echo "   kubectl get services"
echo ""
echo "📝 View logs:"
echo "   kubectl logs -l app.kubernetes.io/component=backend"
echo "   kubectl logs -l app.kubernetes.io/component=frontend"
