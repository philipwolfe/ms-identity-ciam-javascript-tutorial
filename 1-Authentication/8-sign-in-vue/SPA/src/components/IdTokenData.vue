<template>
    <div class="data-area-div">
        <p>
            See below the claims in your <strong>ID token</strong>. For more information, visit:
            <span>
                <a href="https://docs.microsoft.com/en-us/azure/active-directory/develop/id-tokens#claims-in-an-id-token">
                    docs.microsoft.com
                </a>
            </span>
        </p>
        <div class="table-responsive">
            <table class="table table-striped table-bordered table-hover">
                <thead>
                    <tr>
                        <th>Claim</th>
                        <th>Value</th>
                        <th>Description</th>
                    </tr>
                </thead>
                <tbody>
                    <tr v-for="(claim, index) in tokenClaims" :key="index">
                        <td>{{ claim[0] }}</td>
                        <td>{{ claim[1] }}</td>
                        <td>{{ claim[2] }}</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</template>

<script>
import { createClaimsTable } from '../utils/claimUtils'

export default {
    name: 'IdTokenData',
    props: {
        idTokenClaims: {
            type: Object,
            required: true,
        },
    },
    computed: {
        tokenClaims() {
            const claims = createClaimsTable(this.idTokenClaims)
            return Object.keys(claims).map(key => claims[key])
        },
    },
}
</script>

<style scoped>
.data-area-div {
    padding: 20px;
    background-color: #f5f5f5;
    border-radius: 4px;
    margin-top: 20px;
}

table {
    background-color: white;
}

a {
    color: #0066cc;
    text-decoration: none;
}

a:hover {
    text-decoration: underline;
}
</style>
