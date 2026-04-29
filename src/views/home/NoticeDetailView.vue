<template>
  <div class="notice-detail-page" v-loading="loading">
    <div v-if="notice" class="notice-shell">
      <div class="notice-head">
        <el-tag type="info" effect="dark">系统公告</el-tag>
        <h1>{{ notice.title }}</h1>
        <p class="notice-time">发布时间：{{ formatTime(notice.create_time) }}</p>
      </div>

      <div class="notice-content">
        {{ notice.content || '暂无公告内容' }}
      </div>

      <div class="notice-actions">
        <el-button @click="router.back()">返回</el-button>
      </div>
    </div>

    <el-empty v-else-if="!loading" description="公告不存在或已删除" />
  </div>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { getNoticeObj } from '@/api/notice'

const route = useRoute()
const router = useRouter()
const loading = ref(false)
const notice = ref(null)

function formatTime(value) {
  if (!value) return '—'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return value
  const pad = n => String(n).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}:${pad(date.getSeconds())}`
}

async function loadNotice() {
  loading.value = true
  try {
    const noticeId = route.params.id
    const res = await getNoticeObj({ notice_id: noticeId })
    notice.value = res?.result?.obj || res?.result || null
  } finally {
    loading.value = false
  }
}

onMounted(loadNotice)
</script>

<style lang="scss" scoped>
.notice-detail-page {
  max-width: 920px;
  margin: 0 auto;
  padding: 40px 24px 56px;
}

.notice-shell {
  background: #fff;
  border-radius: 24px;
  padding: 32px;
  border: 1px solid var(--border-color);
  box-shadow: var(--shadow-md);
}

.notice-head {
  margin-bottom: 24px;

  h1 {
    margin: 18px 0 10px;
    font-size: 34px;
    line-height: 1.35;
    color: var(--text-primary);
  }
}

.notice-time {
  margin: 0;
  color: var(--text-muted);
  font-size: 13px;
}

.notice-content {
  min-height: 220px;
  line-height: 1.95;
  white-space: pre-wrap;
  color: var(--text-secondary);
  font-size: 15px;
}

.notice-actions {
  margin-top: 28px;
}
</style>
