<template>
    <PageLayout>
        <div v-if="isAuthenticated" class="App">
            <IdTokenData :idTokenClaims="idTokenClaims" />
        </div>
        <div v-else class="App">
            <button class="btn btn-primary signInButton" @click="handleSignIn">Sign up</button>
        </div>
    </PageLayout>
</template>

<script>
import { useMsal } from '@azure/msal-vue'
import { loginRequest } from './authConfig'
import PageLayout from './components/PageLayout.vue'
import IdTokenData from './components/IdTokenData.vue'

export default {
    name: 'App',
    components: {
        PageLayout,
        IdTokenData,
    },
    setup() {
        const { instance, accounts } = useMsal()

        const handleSignIn = () => {
            instance.loginRedirect({
                ...loginRequest,
                prompt: 'create',
            }).catch(error => console.log(error))
        }

        return {
            handleSignIn,
            instance,
            accounts,
        }
    },
    computed: {
        isAuthenticated() {
            return this.$msal.instance.getActiveAccount() !== null
        },
        idTokenClaims() {
            const account = this.$msal.instance.getActiveAccount()
            return account ? account.idTokenClaims : null
        },
    },
}
</script>

<style scoped>
.App {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    min-height: 100vh;
    padding: 20px;
}

.signInButton {
    margin-top: 20px;
}
</style>
