# Task Chatbot - Deployment Script for Minikube (PowerShell)
# This script builds and deploys the application to Minikube

Write-Host "🚀 Starting Task Chatbot Deployment..." -ForegroundColor Green

# Step 1: Check if Minikube is running
Write-Host "`n📦 Checking Minikube status..." -ForegroundColor Cyan
$minikubeStatus = minikube status 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Minikube is not running. Starting Minikube..." -ForegroundColor Yellow
    minikube start --driver=docker
} else {
    Write-Host "✅ Minikube is already running" -ForegroundColor Green
}

# Step 2: Build Docker images
Write-Host "`n🐳 Building Docker images..." -ForegroundColor Cyan

Write-Host "   Building backend image..." -ForegroundColor Gray
docker build -t backend:latest ./backend
if ($LASTEXITCODE -ne 0) { throw "Backend build failed" }

Write-Host "   Building frontend image..." -ForegroundColor Gray
docker build -t frontend:latest ./frontend
if ($LASTEXITCODE -ne 0) { throw "Frontend build failed" }

# Step 3: Load images into Minikube
Write-Host "`n📥 Loading images into Minikube..." -ForegroundColor Cyan
minikube image load backend:latest
minikube image load frontend:latest

# Step 4: Deploy with Helm
Write-Host "`n☸️  Deploying with Helm..." -ForegroundColor Cyan

$helmRelease = helm list | Select-String "task-chatbot"
if ($helmRelease) {
    Write-Host "   Upgrading existing release..." -ForegroundColor Gray
    helm upgrade task-chatbot ./helm-chart
} else {
    Write-Host "   Installing new release..." -ForegroundColor Gray
    helm install task-chatbot ./helm-chart
}

# Step 5: Wait for deployment
Write-Host "`n⏳ Waiting for pods to be ready..." -ForegroundColor Cyan
Start-Sleep -Seconds 10

# Step 6: Get service URL
Write-Host "`n✅ Deployment complete!" -ForegroundColor Green
Write-Host ""
Write-Host "📱 Access your application:" -ForegroundColor Yellow
minikube service task-chatbot-frontend --url

Write-Host ""
Write-Host "📊 View pods:" -ForegroundColor Yellow
Write-Host "   kubectl get pods"
Write-Host ""
Write-Host "📋 View services:" -ForegroundColor Yellow
Write-Host "   kubectl get services"
Write-Host ""
Write-Host "📝 View logs:" -ForegroundColor Yellow
Write-Host "   kubectl logs -l app.kubernetes.io/component=backend"
Write-Host "   kubectl logs -l app.kubernetes.io/component=frontend"
