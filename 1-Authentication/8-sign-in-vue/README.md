---
page_type: sample
name: Vue single-page application using MSAL Vue to authenticate users against Microsoft Entra External ID
description: Vue single-page application using MSAL Vue to authenticate users against Microsoft Entra External ID
languages:
 - javascript
products:
 - entra-external-id
 - msal-vue
urlFragment: ms-identity-ciam-javascript-tutorial-8-sign-in-vue
extensions:
    services:
    - ms-identity
    platform:
    - javascript
    endpoint:
    - AAD v2.0
    level:
    - 100
    client:
    - Vue SPA
---

# Vue single-page application using MSAL Vue to authenticate users against Microsoft Entra External ID

* [Overview](#overview)
* [Scenario](#scenario)
* [Contents](#contents)
* [Prerequisites](#prerequisites)
* [Setup the sample](#setup-the-sample)
* [Explore the sample](#explore-the-sample)
* [Troubleshooting](#troubleshooting)
* [About the code](#about-the-code)
* [Contributing](#contributing)
* [Learn More](#learn-more)

## Overview

This sample demonstrates a Vue SPA that authenticates users against [Microsoft Entra External ID](https://learn.microsoft.com/entra/identity-platform/v2-overview), using the [Microsoft Authentication Library for Vue](https://github.com/AzureAD/microsoft-authentication-library-for-js/tree/dev/lib/msal-vue) (MSAL Vue).

MSAL Vue is a wrapper around the [Microsoft Authentication Library for JavaScript](https://github.com/AzureAD/microsoft-authentication-library-for-js/tree/dev/lib/msal-browser) (MSAL.js). As such, it exposes the same public APIs that MSAL.js offers, while adding many new features customized for Vue applications.

Here you'll learn how to [sign-in](https://docs.microsoft.com/azure/active-directory/develop/scenario-spa-sign-in) users and acquire [ID tokens](https://docs.microsoft.com/azure/active-directory/develop/id-tokens).

## Scenario

1. The client Vue SPA uses the MSAL Vue library to sign-in a user and obtain a JWT [ID Token](https://aka.ms/id-tokens) from **Microsoft Entra External ID**.
1. The **ID Token** proves that the user has successfully authenticated against **Microsoft Entra External ID**.

## Contents

| File/folder       | Description                                 |
|-------------------|---------------------------------------------|
| `App.vue`         | Main component of the application           |
| `authConfig.js`   | Contains authentication configuration        |
| `main.js`         | Application entry point                     |
| `components/`     | Vue components for UI                       |
| `utils/`          | Utility functions                           |
| `public/`         | Static assets                               |

## Prerequisites

* [Node.js](https://nodejs.org/en/) must be installed to run this sample.
* A modern web browser. This sample uses **ES6** features and will not run on **Internet Explorer**.
* An **Microsoft Entra External ID** tenant. For more information on how to get an Microsoft Entra External ID tenant, see [how to create an Microsoft Entra External ID tenant](https://docs.microsoft.com/azure/active-directory-b2c/tutorial-create-tenant).

## Setup the sample

### Step 1: Clone or download this repository

```bash
git clone https://github.com/Azure-Samples/ms-identity-ciam-javascript-tutorial.git
cd 1-Authentication/8-sign-in-vue/SPA
```

### Step 2: Install project dependencies

```bash
npm install
```

### Step 3: Register the sample application with your Azure AD B2C tenant

There is one project in this sample. To register it, you can:

- use PowerShell and run the [Configure.ps1](./AppCreationScripts/Configure.ps1) script, provided, step-by-step (Windows only).
- or follow the steps below for manual app registration.

<details>
  <summary>Expand this section if you would like to register your apps manually</summary>

#### Register the client app (msal-vue-spa)

1. Navigate to [Microsoft Entra admin center](https://entra.microsoft.com) and select the **App Registrations** blade on the left, then select **New registration**.
1. In the **Register an application page** that appears, enter your application's registration information:
   - In the **Name** field, enter a meaningful application name that will be displayed to users of the app, for example `msal-vue-spa`.
   - Under **Supported account types**, select **Accounts in this organizational directory only**.
   - In the **Redirect URI (optional)** section, select **Single-page application** in the combo-box on the left. Enter the following redirect URI: `http://localhost:3000/`.
1. Select **Register** to create the application.
1. In the app's registration screen, find and note the **Application (client) ID**. You'll use this value in your app's configuration file(s) later.
1. Select **Save** to save your changes.

</details>

### Step 4: Configure the sample

1. Open the [authConfig.js](./src/authConfig.js) file
1. Find the string `Enter_the_Application_Id_Here` and replace it with your app's **Application (client) ID**.
1. Find the string `Enter_the_Tenant_Subdomain_Here` and replace it with your tenant's subdomain. For example, if your tenant name is `contoso.onmicrosoft.com`, the subdomain is `contoso`.

### Step 5: Running the sample

```bash
npm run dev
```

The application will automatically open in your browser at `http://localhost:3000/`.

## Explore the sample

1. Click the "Sign up" button. The application will redirect to the Microsoft Entra sign-up page.
2. Sign up or sign in with your account.
3. Upon successful authentication, you should see your ID token claims displayed on the page.

## Troubleshooting

### Did you forget to provide an admin consent? This is needed for daemon applications.

If you get an error similar to:

```
Insufficient privileges to complete the operation.
```

This error is expected as you are signing in as a user, not as a service account.

## About the code

### Using MSAL Vue in a Vue application

The MSAL Vue plugin is initialized in [main.js](./src/main.js):

```javascript
const msalInstance = new PublicClientApplication(msalConfig);

const app = createApp(App);

app.use(createMsalPlugin(msalInstance));

app.mount('#app');
```

### Conditional rendering based on authentication

The [App.vue](./src/App.vue) component uses the `useMsal` composable to get the active account:

```javascript
import { useMsal } from '@azure/msal-vue'

setup() {
    const { instance, accounts } = useMsal()
    // ...
}
```

The component conditionally renders different content based on whether a user is authenticated:

```html
<div v-if="isAuthenticated" class="App">
    <IdTokenData :idTokenClaims="idTokenClaims" />
</div>
<div v-else class="App">
    <button class="btn btn-primary signInButton" @click="handleSignIn">Sign up</button>
</div>
```

### Displaying token claims

The [IdTokenData.vue](./src/components/IdTokenData.vue) component displays the claims in the ID token. It uses the utility function `createClaimsTable` from [claimUtils.js](./src/utils/claimUtils.js) to organize and display the claims.

### Sign-in and sign-out

Sign-in is handled by the `handleSignIn` method in [App.vue](./src/App.vue):

```javascript
const handleSignIn = () => {
    instance.loginRedirect({
        ...loginRequest,
        prompt: 'create',
    }).catch(error => console.log(error))
}
```

Sign-out is handled by the `handleSignOut` method in [NavigationBar.vue](./src/components/NavigationBar.vue):

```javascript
const handleSignOut = () => {
    instance.logoutRedirect({
        account: instance.getActiveAccount(),
    }).catch(error => console.log(error))
}
```

## Contributing

If you'd like to contribute to this sample, please feel free to submit a pull request. For bugs, please file an issue.

## Learn More

* [Microsoft Entra External ID Documentation](https://learn.microsoft.com/entra/external-id/)
* [MSAL Vue Documentation](https://github.com/AzureAD/microsoft-authentication-library-for-js/blob/dev/lib/msal-vue/README.md)
* [MSAL.js Browser Documentation](https://github.com/AzureAD/microsoft-authentication-library-for-js/blob/dev/lib/msal-browser/README.md)
* [OAuth 2.0](https://tools.ietf.org/html/rfc6749)
* [OpenID Connect](https://openid.net/connect)
* [ID Tokens](https://docs.microsoft.com/azure/active-directory/develop/id-tokens)
