<template>
  <div class="comment-section">
    <div v-if="userStore.isLoggedIn" class="comment-form">
      <el-input v-model="newComment" type="textarea" :rows="3" placeholder="分享你的学习心得..." maxlength="500" show-word-limit />
      <div style="text-align:right;margin-top:8px">
        <el-button type="primary" :loading="submitting" @click="submitComment">发表评论</el-button>
      </div>
    </div>
    <el-alert v-else type="info" :closable="false" style="margin-bottom:16px">
      <template #default><router-link to="/login">登录</router-link> 后参与讨论</template>
    </el-alert>

    <div v-loading="loading" class="comment-list">
      <div v-for="c in comments" :key="c.comment_id" class="comment-item">
        <el-avatar :size="36" :icon="UserFilled" class="comment-avatar" />
        <div class="comment-body">
          <div class="comment-meta">
            <span class="comment-user">用户{{ c.user_id }}</span>
            <span class="comment-time">{{ formatDateTime(c.create_time) }}</span>
          </div>
          <p class="comment-content">{{ c.content }}</p>
          <div class="comment-actions">
            <span class="action-btn" @click="replyTo = c">回复</span>
            <span v-if="userStore.userId === c.user_id" class="action-btn danger" @click="handleDelete(c)">删除</span>
          </div>
          <div v-if="replyTo?.comment_id === c.comment_id" class="reply-form">
            <el-input v-model="replyContent" :rows="2" type="textarea" placeholder="回复内容..." />
            <div style="margin-top:6px;display:flex;gap:8px;justify-content:flex-end">
              <el-button size="small" @click="replyTo = null">取消</el-button>
              <el-button size="small" type="primary" :loading="submitting" @click="submitReply(c)">回复</el-button>
            </div>
          </div>
        </div>
      </div>
      <el-empty v-if="!loading && !comments.length" description="暂无评论" />
    </div>

    <el-pagination
      v-if="total > pageSize"
      v-model:current-page="page"
      :page-size="pageSize"
      :total="total"
      layout="prev, pager, next"
      background
      style="margin-top:16px;justify-content:center;display:flex"
      @current-change="loadComments"
    />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { ElMessage, ElMessageBox } from 'element-plus'
import { UserFilled } from '@element-plus/icons-vue'
import { getCommentList, addComment, delComment } from '@/api/interact'
import { useUserStore } from '@/stores/user'
import { formatDateTime } from '@/utils/index'

const props = defineProps({
  sourceTable: { type: String, required: true },
  sourceId: { type: Number, required: true },
})

const userStore = useUserStore()
const comments = ref([])
const loading = ref(false)
const submitting = ref(false)
const newComment = ref('')
const replyTo = ref(null)
const replyContent = ref('')
const page = ref(1)
const pageSize = 10
const total = ref(0)

async function loadComments() {
  loading.value = true
  try {
    const res = await getCommentList({
      source_table: props.sourceTable,
      source_id: props.sourceId,
      page: page.value,
      limit: pageSize,
      sort: 'create_time',
      order: 'desc',
    })
    comments.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally {
    loading.value = false
  }
}

async function submitComment() {
  if (!newComment.value.trim()) { ElMessage.warning('请输入评论内容'); return }
  submitting.value = true
  try {
    await addComment({
      user_id: userStore.userId,
      source_table: props.sourceTable,
      source_id: props.sourceId,
      content: newComment.value.trim(),
    })
    newComment.value = ''
    ElMessage.success('评论成功')
    loadComments()
  } finally {
    submitting.value = false
  }
}

async function submitReply(parent) {
  if (!replyContent.value.trim()) { ElMessage.warning('请输入回复内容'); return }
  submitting.value = true
  try {
    await addComment({
      user_id: userStore.userId,
      source_table: props.sourceTable,
      source_id: props.sourceId,
      content: replyContent.value.trim(),
      reply_id: parent.comment_id,
    })
    replyContent.value = ''
    replyTo.value = null
    ElMessage.success('回复成功')
    loadComments()
  } finally {
    submitting.value = false
  }
}

async function handleDelete(c) {
  await ElMessageBox.confirm('确定删除该评论？', '提示', { type: 'warning' })
  const id = c?.comment_id
  if (!id) { ElMessage.error('缺少评论主键，无法删除'); return }
  await delComment({ comment_id: id })
  ElMessage.success('已删除')
  loadComments()
}

onMounted(loadComments)
</script>

<style lang="scss" scoped>
.comment-form { margin-bottom: 24px; }
.comment-list { padding-top: 8px; }
.comment-item {
  display: flex;
  gap: 12px;
  padding: 16px 0;
  border-bottom: 1px solid var(--border-color);
  &:last-child { border-bottom: none; }
}
.comment-avatar { flex-shrink: 0; margin-top: 2px; }
.comment-body { flex: 1; }
.comment-meta {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 6px;
  .comment-user { font-size: 14px; font-weight: 600; color: var(--text-primary); }
  .comment-time { font-size: 12px; color: var(--text-muted); }
}
.comment-content { font-size: 14px; color: var(--text-secondary); line-height: 1.6; margin-bottom: 8px; }
.comment-actions {
  display: flex;
  gap: 12px;
  .action-btn {
    font-size: 12px;
    color: var(--text-muted);
    cursor: pointer;
    &:hover { color: var(--primary); }
    &.danger:hover { color: var(--danger); }
  }
}
.reply-form { margin-top: 10px; background: var(--bg-base); padding: 12px; border-radius: var(--radius-sm); }
</style>
