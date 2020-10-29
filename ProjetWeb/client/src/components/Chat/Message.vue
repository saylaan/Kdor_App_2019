<template>
    <div>
        <h3> {{ message.username }} </h3>
        <p> {{ message.message }} </p>
        <p> Publié le: {{message.date}} </p>
    </div>
</template>

<script>
export default {
    props: ['message'],
    data() {
        return {
        }
    },
    computed: {
    }
}
</script>