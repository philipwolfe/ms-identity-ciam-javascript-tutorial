<template>
    <div>
        <NavigationBar />
        <main class="container py-5">
            <slot></slot>
        </main>
    </div>
</template>

<script>
import NavigationBar from './NavigationBar.vue'

export default {
    name: 'PageLayout',
    components: {
        NavigationBar,
    },
}
</script>

<style scoped>
main {
    min-height: calc(100vh - 60px);
}
</style>
