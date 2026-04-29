<template>
  <el-dropdown
    trigger="click"
    placement="bottom-end"
    popper-class="message-dropdown-popper"
    @visible-change="handleVisibleChange"
  >
    <el-badge :value="badgeValue" :hidden="!showBadge" :max="99">
      <el-button
        class="message-entry"
        circle
        :icon="Bell"
      />
    </el-badge>

    <template #dropdown>
      <div class="message-preview-panel" v-loading="loading">
        <div class="panel-head">
          <div>
            <h4>消息通知</h4>
            <p>未读 {{ badgeValue }}</p>
          </div>
          <el-button
            link
            type="primary"
            :disabled="!badgeValue"
            @click="handleReadAll"
          >
            全部已读
          </el-button>
        </div>

        <div v-if="previewList.length" class="preview-list">
          <div
            v-for="item in previewList"
            :key="getMessageItemId(item)"
            class="preview-item"
            :class="{ unread: isUnread(item) }"
            @click="handleOpen(item)"
          >
            <div class="preview-top">
              <el-tag size="small" :type="resolveTagType(item.type)">{{ item.type || '消息通知' }}</el-tag>
              <span class="preview-time">{{ formatTime(item.create_time) }}</span>
            </div>

            <div class="preview-title-row">
              <span class="state-dot" :class="{ unread: isUnread(item) }"></span>
              <h5 class="preview-title">{{ item.title || '未命名消息' }}</h5>
            </div>

            <p class="preview-content">{{ item.content || '暂无内容' }}</p>
          </div>
        </div>

        <el-empty v-else description="暂无消息" :image-size="72" />

        <div class="panel-foot">
          <el-button type="primary" plain @click="goToMessageCenter">查看全部消息</el-button>
        </div>
      </div>
    </template>
  </el-dropdown>
</template>

<script setup>
import { computed, onMounted, ref } from 'vue'
import { ElMessage } from 'element-plus'
import { Bell } from '@element-plus/icons-vue'
import { useRouter } from 'vue-router'
import { getMessageItemId, getMyMessageList, readAllMessages, readMessage } from '@/api/message'
import { useUserStore } from '@/stores/user'
import { useMessageStore } from '@/stores/message'

const router = useRouter()
const userStore = useUserStore()
const messageStore = useMessageStore()

const loading = ref(false)
const previewList = ref([])

const roleMessageCenterMap = {
  '学生': '/student/messages',
  '学生用户': '/student/messages',
  '教师': '/teacher/messages',
  '教师用户': '/teacher/messages',
  '管理员': '/admin/messages',
}

const badgeValue = computed(() => messageStore.unreadCount)
const showBadge = computed(() => badgeValue.value > 0)

function isUnread(item) {
  return item?.state === '未读'
}

function resolveTagType(type) {
  if (type === '审批结果') return 'warning'
  if (type === '作业发布') return 'success'
  if (type === '作业截止') return 'danger'
  return 'info'
}

function formatTime(value) {
  if (!value) return '—'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return value
  const pad = n => String(n).padStart(2, '0')
  return `${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}`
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

async function loadPreviewList() {
  loading.value = true
  try {
    const res = await getMyMessageList({ page: 1, limit: 5 })
    previewList.value = res?.result?.list || []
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

function goToMessageCenter() {
  const target = roleMessageCenterMap[userStore.role]
  if (target) router.push(target)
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
  try {
    await readAllMessages()
    previewList.value = previewList.value.map(item => ({
      ...item,
      state: '已读',
    }))
    messageStore.clearUnread()
    ElMessage.success('已全部标记为已读')
  } catch {
    ElMessage.error('全部已读失败')
  }
}

function handleVisibleChange(visible) {
  if (!visible || !userStore.isLoggedIn) return
  loadPreviewList()
  messageStore.refreshUnreadCount()
}

onMounted(() => {
  if (userStore.isLoggedIn) {
    messageStore.refreshUnreadCount()
    loadPreviewList()
  }
})
</script>

<style lang="scss" scoped>
.message-entry {
  border-color: var(--border-color);
}

.message-preview-panel {
  width: 360px;
  max-width: calc(100vw - 32px);
  padding: 10px;
}

.panel-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  padding: 8px 8px 12px;
  border-bottom: 1px solid var(--border-color);

  h4 {
    margin: 0;
    font-size: 16px;
    font-weight: 700;
    color: var(--text-primary);
  }

  p {
    margin: 4px 0 0;
    font-size: 12px;
    color: var(--text-muted);
  }
}

.preview-list {
  max-height: 420px;
  overflow-y: auto;
  padding: 8px 2px;
}

.preview-item {
  padding: 12px;
  border-radius: 14px;
  cursor: pointer;
  transition: 0.2s ease;

  & + & {
    margin-top: 8px;
  }

  &:hover {
    background: var(--bg-base);
  }

  &.unread {
    background: linear-gradient(135deg, rgba(64, 158, 255, 0.06), rgba(245, 108, 108, 0.04));
  }
}

.preview-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  margin-bottom: 8px;
}

.preview-time {
  font-size: 12px;
  color: var(--text-muted);
  flex-shrink: 0;
}

.preview-title-row {
  display: flex;
  align-items: center;
  gap: 8px;
}

.state-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: #c0c4cc;
  flex-shrink: 0;

  &.unread {
    background: #f56c6c;
    box-shadow: 0 0 0 4px rgba(245, 108, 108, 0.14);
  }
}

.preview-title {
  margin: 0;
  font-size: 14px;
  font-weight: 700;
  color: var(--text-primary);
  line-height: 1.5;
}

.preview-content {
  margin: 8px 0 0 16px;
  font-size: 13px;
  line-height: 1.65;
  color: var(--text-secondary);
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.panel-foot {
  display: flex;
  justify-content: center;
  padding: 12px 8px 4px;
  border-top: 1px solid var(--border-color);
}
</style>
