<template>
    <nav class="navbar navbar-expand-lg navbar-light bg-light">
        <div class="container-fluid">
            <a class="navbar-brand" href="#">MSAL Vue</a>
            <button class="navbar-toggler" type="button" @click="toggleNavbar">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="navbar-collapse" :class="{ show: isNavbarOpen }">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <button
                            v-if="isAuthenticated"
                            class="btn btn-outline-primary"
                            @click="handleSignOut"
                        >
                            Sign Out
                        </button>
                    </li>
                </ul>
            </div>
        </div>
    </nav>
</template>

<script>
import { useMsal } from '@azure/msal-vue'

export default {
    name: 'NavigationBar',
    data() {
        return {
            isNavbarOpen: false,
        }
    },
    setup() {
        const { instance, accounts } = useMsal()

        const handleSignOut = () => {
            instance.logoutRedirect({
                account: instance.getActiveAccount(),
            }).catch(error => console.log(error))
        }

        return {
            instance,
            accounts,
            handleSignOut,
        }
    },
    computed: {
        isAuthenticated() {
            return this.$msal.instance.getActiveAccount() !== null
        },
    },
    methods: {
        toggleNavbar() {
            this.isNavbarOpen = !this.isNavbarOpen
        },
    },
}
</script>

<style scoped>
.navbar {
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.navbar-brand {
    font-weight: 600;
}

.nav-item {
    margin-left: 10px;
}

button {
    cursor: pointer;
}
</style>
