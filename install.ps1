# Task Chatbot - Installation Script (PowerShell)
# Run this script as Administrator to install all required tools

Write-Host "🚀 Task Chatbot - Installing Required Tools" -ForegroundColor Green
Write-Host ""

# Check if running as Administrator
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "⚠️  Please run this script as Administrator!" -ForegroundColor Red
    Write-Host "Right-click PowerShell and select 'Run as Administrator'" -ForegroundColor Yellow
    exit 1
}

# Step 1: Install Chocolatey (if not already installed)
Write-Host "📦 Step 1: Checking Chocolatey..." -ForegroundColor Cyan
if (Get-Command choco -ErrorAction SilentlyContinue) {
    Write-Host "✅ Chocolatey is already installed" -ForegroundColor Green
} else {
    Write-Host "   Installing Chocolatey..." -ForegroundColor Gray
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    Write-Host "✅ Chocolatey installed" -ForegroundColor Green
}

# Step 2: Install Docker Desktop
Write-Host "`n🐳 Step 2: Checking Docker Desktop..." -ForegroundColor Cyan
if (Get-Command docker -ErrorAction SilentlyContinue) {
    Write-Host "✅ Docker is already installed" -ForegroundColor Green
    docker --version
} else {
    Write-Host "   Installing Docker Desktop..." -ForegroundColor Gray
    choco install docker-desktop -y
    Write-Host "✅ Docker Desktop installed" -ForegroundColor Green
    Write-Host "⚠️  Please restart your computer after Docker installation" -ForegroundColor Yellow
}

# Step 3: Install kubectl
Write-Host "`n📱 Step 3: Checking kubectl..." -ForegroundColor Cyan
if (Get-Command kubectl -ErrorAction SilentlyContinue) {
    Write-Host "✅ kubectl is already installed" -ForegroundColor Green
    kubectl version --client
} else {
    Write-Host "   Installing kubectl..." -ForegroundColor Gray
    choco install kubernetes-cli -y
    Write-Host "✅ kubectl installed" -ForegroundColor Green
}

# Step 4: Install Minikube
Write-Host "`n⎈ Step 4: Checking Minikube..." -ForegroundColor Cyan
if (Get-Command minikube -ErrorAction SilentlyContinue) {
    Write-Host "✅ Minikube is already installed" -ForegroundColor Green
    minikube version
} else {
    Write-Host "   Installing Minikube..." -ForegroundColor Gray
    choco install minikube -y
    Write-Host "✅ Minikube installed" -ForegroundColor Green
}

# Step 5: Install Helm
Write-Host "`n📦 Step 5: Checking Helm..." -ForegroundColor Cyan
if (Get-Command helm -ErrorAction SilentlyContinue) {
    Write-Host "✅ Helm is already installed" -ForegroundColor Green
    helm version
} else {
    Write-Host "   Installing Helm..." -ForegroundColor Gray
    choco install kubernetes-helm -y
    Write-Host "✅ Helm installed" -ForegroundColor Green
}

# Step 6: Install WSL2 (if not already installed)
Write-Host "`n💻 Step 6: Checking WSL2..." -ForegroundColor Cyan
$wslStatus = wsl --status 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ WSL2 is already installed" -ForegroundColor Green
} else {
    Write-Host "   Installing WSL2..." -ForegroundColor Gray
    wsl --install
    Write-Host "✅ WSL2 installed" -ForegroundColor Green
    Write-Host "⚠️  Please restart your computer to complete WSL2 installation" -ForegroundColor Yellow
}

# Final Summary
Write-Host ""
Write-Host "📝 Next Steps:" -ForegroundColor Yellow
Write-Host "1. Restart your computer (if Docker or WSL2 was just installed)"
Write-Host "2. Start Docker Desktop"
Write-Host "3. Run: .\deploy.ps1 to deploy the application"
Write-Host ""
Write-Host "📚 Documentation: See README.md for detailed instructions" -ForegroundColor Cyan
