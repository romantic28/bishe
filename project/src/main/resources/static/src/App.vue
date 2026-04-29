<template>
  <router-view />
  <AIChatFloat />
</template>

<script setup>
import AIChatFloat from './components/AIChatFloat.vue'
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
