<template>
  <div class="course-card" @click="$emit('click')">
    <div class="card-cover">
      <img
        v-if="course.course_cover"
        :src="course.course_cover"
        :alt="course.course_name"
        class="cover-img"
      />
      <div v-else class="cover-placeholder">
        <span>{{ course.course_category || '课程' }}</span>
      </div>
      <div class="card-tag" v-if="course.difficulty_level">
        {{ course.difficulty_level }}
      </div>
    </div>
    <div class="card-body">
      <h3 class="card-title">{{ course.course_name }}</h3>
      <p class="card-teacher">{{ course.teachers_name || '未知教师' }}</p>
      <p class="card-intro">{{ course.course_introduction || '暂无简介' }}</p>
      <div class="card-meta">
        <span class="meta-item">
          <el-icon><View /></el-icon> {{ course.hits || 0 }}
        </span>
        <span class="meta-item">
          <el-icon><Star /></el-icon> {{ course.collect_len || 0 }}
        </span>
        <span class="meta-item">
          <el-icon><ChatDotRound /></el-icon> {{ course.comment_len || 0 }}
        </span>
      </div>
    </div>
  </div>
</template>

<script setup>
import { View, Star, ChatDotRound } from '@element-plus/icons-vue'
defineProps({ course: { type: Object, required: true } })
defineEmits(['click'])
</script>

<style lang="scss" scoped>
.course-card {
  background: #fff;
  border-radius: var(--radius-md);
  overflow: hidden;
  border: 1px solid var(--border-color);
  cursor: pointer;
  transition: var(--transition);
  &:hover {
    box-shadow: var(--shadow-md);
    transform: translateY(-3px);
    border-color: var(--primary-light);
  }
}

.card-cover {
  position: relative;
  width: 100%;
  height: 160px;
  overflow: hidden;
  .cover-img {
    width: 100%;
    height: 100%;
    object-fit: cover;
    transition: transform 0.4s ease;
  }
  &:hover .cover-img { transform: scale(1.05); }
  .cover-placeholder {
    width: 100%;
    height: 100%;
    background: linear-gradient(135deg, var(--primary) 0%, var(--primary-light) 100%);
    display: flex;
    align-items: center;
    justify-content: center;
    span {
      font-size: 18px;
      font-weight: 700;
      color: rgba(255,255,255,0.8);
      letter-spacing: 2px;
    }
  }
  .card-tag {
    position: absolute;
    top: 10px;
    right: 10px;
    background: rgba(0,0,0,0.55);
    color: #fff;
    font-size: 11px;
    padding: 2px 8px;
    border-radius: 20px;
    backdrop-filter: blur(4px);
  }
}

.card-body {
  padding: 14px 16px 16px;
  .card-title {
    font-size: 15px;
    font-weight: 600;
    color: var(--text-primary);
    margin-bottom: 4px;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
  }
  .card-teacher {
    font-size: 13px;
    color: var(--primary);
    margin-bottom: 6px;
  }
  .card-intro {
    font-size: 13px;
    color: var(--text-muted);
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
    line-height: 1.5;
    margin-bottom: 10px;
    min-height: 39px;
  }
  .card-meta {
    display: flex;
    gap: 14px;
    .meta-item {
      display: flex;
      align-items: center;
      gap: 4px;
      font-size: 12px;
      color: var(--text-muted);
    }
  }
}
</style>
