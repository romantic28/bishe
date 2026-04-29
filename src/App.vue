<template>
  <router-view />
  <AIChatFloat v-if="!hideAIChat" />
</template>

<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import AIChatFloat from './components/AIChatFloat.vue'

const route = useRoute()
const hideAIChat = computed(() => route.name === 'ExamDetail')
</script>

<style lang="scss">
* {
  box-sizing: border-box;
  margin: 0;
  padding: 0;
}

html, body, #app {
  height: 100%;
  font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
}
</style>
