<template>
  <div class="page-container">
    <div class="page-header"><h2>编辑课程</h2></div>
    <!-- 复用 CourseCreateView 的表单逻辑，这里直接引用 -->
    <CourseCreateView />
  </div>
</template>

<script setup>
import CourseCreateView from './CourseCreateView.vue'
</script>
