<template>
  <div class="page-container">
    <div class="page-header"><h2>课程讨论区</h2></div>
    <CommentSection :source-table="'course_information'" :source-id="courseId" />
  </div>
</template>

<script setup>
import { computed } from 'vue'
import { useRoute } from 'vue-router'
import CommentSection from '@/components/CommentSection.vue'

const route = useRoute()
const courseId = computed(() => Number(route.params.courseId))
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } }
</style>
