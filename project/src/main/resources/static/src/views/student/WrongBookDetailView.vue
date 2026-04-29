<template>
  <div class="detail-page">
    <!-- 返回 -->
    <div class="back-bar">
      <el-button :icon="ArrowLeft" link @click="router.back()">返回错题本</el-button>
    </div>

    <div v-if="loading" class="loading-wrap">
      <el-skeleton :rows="8" animated />
    </div>

    <template v-else-if="item">
      <!-- 题目卡片 -->
      <div class="question-card">
        <!-- 标签行 -->
        <div class="tag-row">
          <el-tag type="info" effect="plain">{{ item.subject_name || '未知科目' }}</el-tag>
          <el-tag :type="typeTagMap[item.type] || 'default'" effect="plain">{{ item.type || '未知题型' }}</el-tag>
          <el-tag v-if="item.score_state === 0" type="warning" effect="plain">待批改</el-tag>
          <el-tag v-else type="success" effect="plain">已批改</el-tag>
          <span class="meta">试卷 #{{ item.exam_id }}</span>
          <span class="meta">{{ formatTime(item.create_time) }}</span>
        </div>

        <!-- 题目内容 -->
        <h3 class="q-title">{{ item.title || item.question_name || '未命名题目' }}</h3>

        <!-- 选项列表（客观题才显示） -->
        <ul v-if="optionList.length" class="option-list">
          <li
            v-for="opt in optionList"
            :key="opt.key"
            class="option-item"
            :class="optionClass(opt.key)"
          >
            <span class="opt-key">{{ opt.key }}</span>
            <span class="opt-val">{{ opt.val }}</span>
            <el-icon v-if="isCorrect(opt.key)" class="opt-icon correct"><CircleCheck /></el-icon>
            <el-icon v-else-if="isWrong(opt.key)" class="opt-icon wrong"><CircleClose /></el-icon>
          </li>
        </ul>
      </div>

      <!-- 答案对比卡片 -->
      <div class="answer-compare">
        <div class="ans-box wrong-box">
          <div class="ans-label">你的答案</div>
          <div class="ans-value">{{ item.answers || item.user_answer || '（未作答）' }}</div>
        </div>
        <el-icon class="compare-arrow"><ArrowRight /></el-icon>
        <div class="ans-box correct-box">
          <div class="ans-label">正确答案</div>
          <div class="ans-value">{{ item.answer || item.correct_answer || '—' }}</div>
        </div>
      </div>

      <!-- 分值 & 评语 -->
      <div class="info-card">
        <div class="info-row">
          <span class="info-key">该题分值</span>
          <span class="info-val">{{ item.score ?? '—' }} 分</span>
        </div>
        <div v-if="displayScoreDetail" class="info-row">
          <span class="info-key">评分详情</span>
          <span class="info-val">{{ displayScoreDetail }}</span>
        </div>
        <div v-if="item.comment_desc" class="info-row">
          <span class="info-key">教师评语</span>
          <span class="info-val highlight">{{ item.comment_desc }}</span>
        </div>
      </div>
    </template>

    <el-empty v-else description="未找到该错题记录" />
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ArrowLeft, ArrowRight, CircleCheck, CircleClose } from '@element-plus/icons-vue'
import { getWrongObj } from '@/api/wrong'

const route = useRoute()
const router = useRouter()

const item = ref(null)
const loading = ref(false)

const typeTagMap = {
  单选题: 'primary',
  多选题: 'success',
  判断题: 'warning',
  简答题: 'danger',
}

function safeParseJSON(str) {
  if (!str) return null
  try { return typeof str === 'string' ? JSON.parse(str) : str } catch { return null }
}

function normalizeWrongDetailResponse(res) {
  return res?.result?.obj ?? res?.data?.obj ?? res?.result ?? res?.data ?? res ?? null
}

// 将 question_item JSON 解析为 [{key, val}] 数组
const optionList = computed(() => {
  const obj = safeParseJSON(item.value?.question_item)
  if (!obj || typeof obj !== 'object') return []
  return Object.entries(obj).map(([key, val]) => ({ key, val }))
})

// 正确答案（可能是 "C" 也可能是 "C. 内容"，统一取首字母）
const correctKey = computed(() => {
  const rawValue = item.value?.answer ?? item.value?.correct_answer ?? ''
  const raw = String(rawValue).trim()
  const m = raw.match(/^([A-Za-z])/)
  return m ? m[1].toUpperCase() : raw
})

// 学生错误答案（多选用逗号分隔）
const wrongKeys = computed(() => {
  const rawValue = item.value?.answers ?? item.value?.user_answer ?? ''
  const raw = String(rawValue).trim()
  return raw.split(',').map(s => s.trim().toUpperCase()).filter(Boolean)
})

const displayScoreDetail = computed(() => {
  const raw = item.value?.score_detail
  if (!raw) return ''

  const parsed = safeParseJSON(raw)
  if (!parsed || typeof parsed !== 'object' || Array.isArray(parsed)) {
    return String(raw)
  }

  const parts = []
  if (parsed.user_answer !== undefined) parts.push(`你的答案：${parsed.user_answer || '未作答'}`)
  if (parsed.correct_answer !== undefined) parts.push(`正确答案：${parsed.correct_answer || '—'}`)
  if (parsed.score !== undefined && parsed.full_score !== undefined) {
    parts.push(`得分：${parsed.score}/${parsed.full_score}`)
  } else if (parsed.score !== undefined) {
    parts.push(`得分：${parsed.score}`)
  }
  if (parsed.is_correct !== undefined) parts.push(parsed.is_correct ? '回答正确' : '回答错误')

  return parts.join('，') || '已完成评分'
})

function isCorrect(key) {
  return key.toUpperCase() === correctKey.value
}

function isWrong(key) {
  return wrongKeys.value.includes(key.toUpperCase()) && !isCorrect(key)
}

function optionClass(key) {
  if (isCorrect(key)) return 'opt-correct'
  if (isWrong(key)) return 'opt-wrong'
  return ''
}

function formatTime(value) {
  if (value === null || value === undefined || value === '') return '—'
  if (typeof value === 'number') {
    const ms = String(value).length === 10 ? value * 1000 : value
    const date = new Date(ms)
    if (Number.isNaN(date.getTime())) return String(value)
    const pad = (n) => String(n).padStart(2, '0')
    return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}`
  }
  return String(value).slice(0, 16).replace('T', ' ')
}

onMounted(async () => {
  const id = Number(route.params.id)
  if (!id) return
  loading.value = true
  try {
    const res = await getWrongObj({ user_answer_id: id })
    item.value = normalizeWrongDetailResponse(res)
  } finally {
    loading.value = false
  }
})
</script>

<style lang="scss" scoped>
.detail-page {
  max-width: 760px;
  margin: 0 auto;
  padding: 0;
}

.back-bar {
  margin-bottom: 16px;
}

.loading-wrap {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 24px;
}

.question-card {
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 24px;
  margin-bottom: 16px;

  .tag-row {
    display: flex;
    align-items: center;
    gap: 8px;
    flex-wrap: wrap;
    margin-bottom: 16px;
    .meta {
      font-size: 12px;
      color: var(--text-muted);
      margin-left: 4px;
    }
  }

  .q-title {
    font-size: 17px;
    font-weight: 700;
    line-height: 1.6;
    color: var(--text-primary);
    margin-bottom: 20px;
  }
}

.option-list {
  list-style: none;
  padding: 0;
  margin: 0;
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.option-item {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 10px 14px;
  border-radius: var(--radius-sm);
  border: 1px solid var(--border-color);
  font-size: 14px;
  transition: var(--transition);

  .opt-key {
    font-weight: 700;
    min-width: 20px;
  }
  .opt-val { flex: 1; }
  .opt-icon { font-size: 17px; flex-shrink: 0; }
  .correct { color: var(--success); }
  .wrong   { color: var(--danger); }

  &.opt-correct {
    background: #f0fff4;
    border-color: var(--success);
    color: var(--success);
    .opt-key { color: var(--success); }
  }
  &.opt-wrong {
    background: #fff0f0;
    border-color: var(--danger);
    color: var(--danger);
    .opt-key { color: var(--danger); }
  }
}

.answer-compare {
  display: flex;
  align-items: center;
  gap: 16px;
  margin-bottom: 16px;
  flex-wrap: wrap;

  .compare-arrow {
    font-size: 20px;
    color: var(--text-muted);
    flex-shrink: 0;
  }
}

.ans-box {
  flex: 1;
  min-width: 160px;
  border-radius: var(--radius-md);
  padding: 16px 20px;
  text-align: center;

  .ans-label {
    font-size: 12px;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.05em;
    margin-bottom: 8px;
  }
  .ans-value {
    font-size: 22px;
    font-weight: 800;
    letter-spacing: 0.05em;
  }

  &.wrong-box {
    background: #fff0f0;
    border: 1px solid #ffc9c9;
    .ans-label { color: #c92a2a; }
    .ans-value { color: var(--danger); }
  }
  &.correct-box {
    background: #f0fff4;
    border: 1px solid #8ce99a;
    .ans-label { color: #2f9e44; }
    .ans-value { color: var(--success); }
  }
}

.info-card {
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 16px 20px;
  display: flex;
  flex-direction: column;
  gap: 12px;

  .info-row {
    display: flex;
    gap: 16px;
    font-size: 14px;
    align-items: flex-start;
  }
  .info-key {
    color: var(--text-muted);
    width: 70px;
    flex-shrink: 0;
  }
  .info-val {
    color: var(--text-primary);
    font-weight: 500;
    &.highlight {
      background: #fff9db;
      padding: 4px 10px;
      border-radius: var(--radius-sm);
      color: #7c5c00;
    }
  }
}
</style>
