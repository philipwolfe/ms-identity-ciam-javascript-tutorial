# Cleanup.ps1
#
# This script removes the Azure AD app registration for the Vue SPA sample.
#
# Usage: .\Cleanup.ps1

Write-Host "Vue MSAL Sample - App Registration Cleanup" -ForegroundColor Green
Write-Host ""
Write-Host "This script will clean up your Azure AD app registration." -ForegroundColor Yellow
Write-Host ""

Write-Host "Please manually delete the application registration:" -ForegroundColor Yellow
Write-Host "1. Navigate to https://entra.microsoft.com" -ForegroundColor Yellow
Write-Host "2. Select App Registrations" -ForegroundColor Yellow
Write-Host "3. Find and select 'msal-vue-spa'" -ForegroundColor Yellow
Write-Host "4. Click Delete and confirm" -ForegroundColor Yellow
Write-Host ""
Write-Host "Cleanup complete." -ForegroundColor Green
