# Configure.ps1
#
# This script configures the Azure AD app registration for the Vue SPA sample.
# It requires PowerShell and the Azure CLI to be installed.
#
# Usage: .\Configure.ps1

Write-Host "Vue MSAL Sample - App Registration Configuration" -ForegroundColor Green
Write-Host ""
Write-Host "This script will configure your Azure AD app registration." -ForegroundColor Yellow
Write-Host ""

# Check if Azure CLI is installed
if (!(Get-Command az -ErrorAction SilentlyContinue)) {
    Write-Host "Azure CLI is not installed. Please install it first." -ForegroundColor Red
    Write-Host "Download: https://docs.microsoft.com/cli/azure/install-azure-cli" -ForegroundColor Yellow
    exit 1
}

# Login to Azure
Write-Host "Logging in to Azure..." -ForegroundColor Cyan
az login

# Get subscription
$subscription = az account show --query "id" -o tsv

Write-Host ""
Write-Host "Please complete the manual registration steps in the Azure portal:" -ForegroundColor Yellow
Write-Host "1. Navigate to https://entra.microsoft.com" -ForegroundColor Yellow
Write-Host "2. Select App Registrations -> New registration" -ForegroundColor Yellow
Write-Host "3. Name: msal-vue-spa" -ForegroundColor Yellow
Write-Host "4. Select: Single-page application" -ForegroundColor Yellow
Write-Host "5. Redirect URI: http://localhost:3000/" -ForegroundColor Yellow
Write-Host "6. Click Register" -ForegroundColor Yellow
Write-Host ""
Write-Host "Once registered, copy your Application (client) ID and update:" -ForegroundColor Yellow
Write-Host "- src/authConfig.js" -ForegroundColor Yellow
Write-Host ""
