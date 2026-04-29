<template>
  <div class="message-center-page">
    <div class="page-header">
      <div>
        <h2>消息中心</h2>
        <p>统一查看系统公告、审批结果与作业通知</p>
      </div>
      <div class="header-actions">
        <el-button @click="loadMessages" :loading="loading">刷新</el-button>
        <el-button type="primary" plain @click="handleReadAll" :loading="readAllLoading" :disabled="!unreadCount">
          全部已读
        </el-button>
      </div>
    </div>

    <div class="filter-bar">
      <el-radio-group v-model="activeFilter" size="large">
        <el-radio-button label="all">全部</el-radio-button>
        <el-radio-button label="unread">未读</el-radio-button>
        <el-radio-button label="系统公告">系统公告</el-radio-button>
        <el-radio-button label="审批结果">审批结果</el-radio-button>
        <el-radio-button label="作业发布">作业发布</el-radio-button>
        <el-radio-button label="作业截止">作业截止</el-radio-button>
      </el-radio-group>
      <el-tag type="danger" effect="dark">未读 {{ unreadCount }}</el-tag>
    </div>

    <div v-loading="loading" class="message-list">
      <div
        v-for="item in filteredMessages"
        :key="getMessageItemId(item)"
        class="message-card"
        :class="[
          `type-${resolveTypeClass(item.type)}`,
          { unread: isUnread(item), important: item.priority === '重要' },
        ]"
      >
        <div class="message-main" @click="handleOpen(item)">
          <div class="message-meta-row">
            <div class="meta-left">
              <el-tag size="small" :type="resolveTagType(item.type)">{{ item.type || '消息通知' }}</el-tag>
              <el-tag v-if="item.priority === '重要'" size="small" effect="plain" type="danger">重要</el-tag>
              <span class="state-dot" :class="{ unread: isUnread(item) }"></span>
              <span class="state-text">{{ isUnread(item) ? '未读' : '已读' }}</span>
            </div>
            <span class="message-time">{{ formatTime(item.create_time) }}</span>
          </div>

          <h3 class="message-title">{{ item.title || '未命名消息' }}</h3>
          <p class="message-content">{{ item.content || '暂无内容' }}</p>

          <div class="message-footer">
            <span v-if="item.source_type" class="source-text">来源：{{ item.source_type }}</span>
            <span v-if="item.read_time && !isUnread(item)" class="read-time">已读于 {{ formatTime(item.read_time) }}</span>
          </div>
        </div>

        <div class="message-actions">
          <el-button v-if="isUnread(item)" link type="primary" @click.stop="markReadOnly(item)">标为已读</el-button>
          <el-button link type="danger" @click.stop="handleDelete(item)">删除</el-button>
        </div>
      </div>

      <el-empty v-if="!loading && !filteredMessages.length" description="暂无消息" />
    </div>
  </div>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { useRouter } from 'vue-router'
import { deleteMessage, getMessageItemId, getMyMessageList, readAllMessages, readMessage } from '@/api/message'
import { useMessageStore } from '@/stores/message'

const router = useRouter()
const messageStore = useMessageStore()

const loading = ref(false)
const readAllLoading = ref(false)
const activeFilter = ref('all')
const messages = ref([])

const unreadCount = computed(() => messageStore.unreadCount)

const filteredMessages = computed(() => {
  if (activeFilter.value === 'all') return messages.value
  if (activeFilter.value === 'unread') return messages.value.filter(item => isUnread(item))
  return messages.value.filter(item => item.type === activeFilter.value)
})

function isUnread(item) {
  return item?.state === '未读'
}

function resolveTagType(type) {
  if (type === '审批结果') return 'warning'
  if (type === '作业发布') return 'success'
  if (type === '作业截止') return 'danger'
  return 'info'
}

function resolveTypeClass(type) {
  if (type === '审批结果') return 'approval'
  if (type === '作业发布') return 'assignment'
  if (type === '作业截止') return 'deadline'
  return 'notice'
}

function formatTime(value) {
  if (!value) return '—'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return value
  const pad = n => String(n).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}`
}

function resolveMessageTarget(item) {
  if (item?.jump_path) return item.jump_path

  if (item?.type === '系统公告') {
    return item?.source_id ? `/notice/detail/${item.source_id}` : '/'
  }

  if (item?.type === '审批结果') {
    return '/teacher/profile'
  }

  if (item?.type === '作业发布' || item?.type === '作业截止') {
    return item?.source_id ? `/student/assignments/${item.source_id}` : '/student/assignments'
  }

  return ''
}

async function loadMessages() {
  loading.value = true
  try {
    const res = await getMyMessageList({ page: 1, limit: 200 })
    messages.value = res?.result?.list || []
    await messageStore.refreshUnreadCount()
  } finally {
    loading.value = false
  }
}

async function markRead(item) {
  if (!getMessageItemId(item) || !isUnread(item)) return false
  await readMessage(item)
  item.state = '已读'
  messageStore.decreaseUnread()
  return true
}

async function markReadOnly(item) {
  try {
    await markRead(item)
    ElMessage.success('已标记为已读')
  } catch {
    ElMessage.error('标记已读失败')
  }
}

async function handleOpen(item) {
  try {
    await markRead(item)
  } catch {
    ElMessage.error('消息状态更新失败')
  }

  const target = resolveMessageTarget(item)
  if (target) {
    router.push(target)
  }
}

async function handleReadAll() {
  readAllLoading.value = true
  try {
    await readAllMessages()
    messages.value = messages.value.map(item => ({
      ...item,
      state: '已读',
    }))
    messageStore.clearUnread()
    ElMessage.success('已全部标记为已读')
  } finally {
    readAllLoading.value = false
  }
}

async function handleDelete(item) {
  await ElMessageBox.confirm(`删除消息「${item.title || '未命名消息'}」？`, '提示', { type: 'warning' })
  await deleteMessage(item)
  if (isUnread(item)) {
    messageStore.decreaseUnread()
  }
  const currentId = getMessageItemId(item)
  messages.value = messages.value.filter(msg => getMessageItemId(msg) !== currentId)
  ElMessage.success('消息已删除')
}

onMounted(loadMessages)
</script>

<style lang="scss" scoped>
.message-center-page {
  padding: 0;
}

.page-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 20px;

  h2 {
    margin: 0;
    font-size: 24px;
    font-weight: 800;
    color: var(--text-primary);
  }

  p {
    margin: 6px 0 0;
    color: var(--text-muted);
    font-size: 14px;
  }
}

.header-actions {
  display: flex;
  gap: 12px;
}

.filter-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  padding: 16px 18px;
  margin-bottom: 18px;
  border-radius: 18px;
  background: #fff;
  border: 1px solid var(--border-color);
}

.message-list {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.message-card {
  display: flex;
  justify-content: space-between;
  gap: 16px;
  padding: 20px 22px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid var(--border-color);
  transition: 0.2s ease;

  &.unread {
    box-shadow: 0 14px 32px rgba(15, 52, 96, 0.08);
  }

  &.important {
    border-color: rgba(245, 108, 108, 0.35);
  }

  &.type-approval {
    border-left: 5px solid #e6a23c;
  }

  &.type-assignment {
    border-left: 5px solid #67c23a;
  }

  &.type-deadline {
    border-left: 5px solid #f56c6c;
    background: linear-gradient(135deg, #fff 0%, #fff7f5 100%);
  }

  &.type-notice {
    border-left: 5px solid #909399;
  }
}

.message-main {
  flex: 1;
  cursor: pointer;
}

.message-meta-row {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 12px;
}

.meta-left {
  display: flex;
  align-items: center;
  gap: 8px;
  flex-wrap: wrap;
}

.state-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #c0c4cc;

  &.unread {
    background: #f56c6c;
    box-shadow: 0 0 0 4px rgba(245, 108, 108, 0.14);
  }
}

.state-text,
.message-time,
.source-text,
.read-time {
  font-size: 12px;
  color: var(--text-muted);
}

.message-title {
  margin: 0 0 10px;
  font-size: 18px;
  font-weight: 700;
  color: var(--text-primary);
}

.message-content {
  margin: 0;
  font-size: 14px;
  line-height: 1.8;
  color: var(--text-secondary);
}

.message-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-top: 14px;
}

.message-actions {
  display: flex;
  flex-direction: column;
  align-items: flex-end;
  justify-content: center;
  min-width: 88px;
}

@media (max-width: 768px) {
  .page-header,
  .filter-bar,
  .message-card,
  .message-footer {
    flex-direction: column;
    align-items: stretch;
  }

  .message-actions {
    flex-direction: row;
    justify-content: flex-start;
    min-width: 0;
  }
}
</style>
