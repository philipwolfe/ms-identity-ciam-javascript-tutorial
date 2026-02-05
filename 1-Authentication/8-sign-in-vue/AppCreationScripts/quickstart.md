# Quickstart

## Step 1: Register your application

Create a new application registration in the Azure portal:

1. Navigate to [Microsoft Entra admin center](https://entra.microsoft.com)
2. Select **App Registrations** → **New registration**
3. Register your application with the following settings:
   - **Name**: msal-vue-spa
   - **Supported account types**: Accounts in this organizational directory only
   - **Redirect URI**: Single-page application
   - **Redirect URI value**: http://localhost:3000/

4. Copy the **Application (client) ID** from the Overview page

## Step 2: Configure the sample

1. Update [src/authConfig.js](../SPA/src/authConfig.js):
   - Replace `Enter_the_Application_Id_Here` with your Application (client) ID
   - Replace `Enter_the_Tenant_Subdomain_Here` with your tenant's subdomain

## Step 3: Install dependencies and run the sample

```bash
cd SPA
npm install
npm run dev
```

The application will open at http://localhost:3000/

## Step 4: Test the sample

1. Click the "Sign up" button
2. Go through the sign-up/sign-in flow
3. View your ID token claims

That's it! Your Vue.js authentication sample is now running.
