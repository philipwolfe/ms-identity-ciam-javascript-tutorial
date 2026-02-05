/*
 * Copyright (c) Microsoft Corporation. All rights reserved.
 * Licensed under the MIT License.
 */

import { createApp } from 'vue'
import { PublicClientApplication } from '@azure/msal-browser'
import { createMsalPlugin } from '@azure/msal-vue'
import App from './App.vue'
import { msalConfig } from './authConfig'

const msalInstance = new PublicClientApplication(msalConfig);

const app = createApp(App);

app.use(createMsalPlugin(msalInstance));

app.mount('#app');
