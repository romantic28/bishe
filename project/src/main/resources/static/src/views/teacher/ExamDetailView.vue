<template>
  <div class="exam-detail-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <el-button class="back-btn" @click="goBack">返回试卷管理</el-button>
        <p class="eyebrow">Exam Detail Workspace</p>
        <h1>{{ exam?.exam_name || '试卷详情' }}</h1>
        <p class="hero-desc">查看试卷基本信息、关联课程、题目构成与分值情况，支持逐题预览题目内容。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">课程</span>
          <strong>{{ exam?.course_name || '--' }}</strong>
        </div>
        <div class="stat-card accent-blue">
          <span class="stat-label">科目</span>
          <strong>{{ exam?.subject_name || '--' }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">时长</span>
          <strong>{{ exam?.exam_duration || 0 }} 分钟</strong>
        </div>
      </div>
    </div>

    <div class="meta-grid">
      <div class="meta-card">
        <span class="meta-label">试卷状态</span>
        <div class="state-pill" :class="exam?.exam_state === 1 ? 'is-enabled' : 'is-disabled'">
          <span class="state-dot" />
          {{ exam?.exam_state === 1 ? '启用' : '禁用' }}
        </div>
      </div>
      <div class="meta-card meta-card-action" v-if="exam?.exam_state !== 1">
        <span class="meta-label">发布试卷</span>
        <el-button type="success" plain @click="handlePublish">立即发布</el-button>
      </div>
      <div class="meta-card">
        <span class="meta-label">试卷总分</span>
        <strong>{{ exam?.exam_total_score || 0 }}</strong>
      </div>
      <div class="meta-card">
        <span class="meta-label">客观题数</span>
        <strong>{{ objectiveCount }}</strong>
      </div>
      <div class="meta-card">
        <span class="meta-label">主观题数</span>
        <strong>{{ subjectiveCount }}</strong>
      </div>
    </div>

    <div class="info-card">
      <div class="table-head">
        <div>
          <h3>基础信息</h3>
          <p>当前仅展示后端已返回的试卷与课程字段。</p>
        </div>
      </div>
      <div class="info-grid">
        <div class="info-item">
          <span class="info-label">所属课程</span>
          <strong>{{ exam?.course_name || '--' }}</strong>
        </div>
        <div class="info-item">
          <span class="info-label">所属科目</span>
          <strong>{{ exam?.subject_name || '--' }}</strong>
        </div>
        <div class="info-item">
          <span class="info-label">开始时间</span>
          <strong>{{ formatExamTime(exam?.open_start) }}</strong>
        </div>
        <div class="info-item">
          <span class="info-label">结束时间</span>
          <strong>{{ formatExamTime(exam?.open_end) }}</strong>
        </div>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>试卷题目</h3>
          <p>可查看题目顺序、题型与分值，并打开题目预览。</p>
        </div>
      </div>

      <el-table :data="examQuestions" stripe v-loading="loading" class="exam-question-table">
        <el-table-column prop="question_order" label="序号" width="90" align="center" />
        <el-table-column label="题目" min-width="360">
          <template #default="{ row }">
            <div class="question-cell">
              <div class="question-badge">{{ getQuestionTypeShort(row.question_type) }}</div>
              <div>
                <div class="question-title">{{ row.question_title }}</div>
                <div class="question-meta">{{ getQuestionTypeName(row.question_type) }} · {{ row.question_score || 0 }} 分</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column label="题型" width="110" align="center">
          <template #default="{ row }">
            <el-tag size="small" effect="light" :type="getQuestionTypeColor(row.question_type)">
              {{ getQuestionTypeName(row.question_type) }}
            </el-tag>
          </template>
        </el-table-column>
        <el-table-column prop="question_score" label="分值" width="90" align="center" />
        <el-table-column label="操作" width="100" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="handlePreview(row)">预览</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <QuestionPreview
      v-model="previewVisible"
      :question="previewQuestion"
    />
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getExamObj, getExamQuestionList, publishExam } from '@/api/question'
import QuestionPreview from '@/components/QuestionPreview.vue'

const router = useRouter()
const route = useRoute()

const examId = route.params.id
const exam = ref(null)
const examQuestions = ref([])
const loading = ref(false)
const previewVisible = ref(false)
const previewQuestion = ref(null)

const questionTypeMap = {
  '1': '单选题',
  '2': '多选题',
  '3': '判断题',
  '4': '简答题',
  '5': '填空题',
}

const questionTypeShortMap = {
  '1': '单',
  '2': '多',
  '3': '判',
  '4': '简',
  '5': '填',
}

const questionTypeColorMap = {
  '1': 'primary',
  '2': 'success',
  '3': 'warning',
  '4': 'danger',
  '5': 'info',
}

const objectiveCount = computed(() => examQuestions.value.filter(item => ['1', '2', '3'].includes(String(item.question_type))).length)
const subjectiveCount = computed(() => examQuestions.value.filter(item => ['4', '5', '主观题'].includes(String(item.question_type))).length)

function getQuestionTypeName(type) {
  if (!type) return '未知'
  if (['单选题', '多选题', '判断题', '简答题', '主观题', '填空题'].includes(type)) return type
  return questionTypeMap[String(type)] || '未知'
}

function getQuestionTypeShort(type) {
  const name = getQuestionTypeName(type)
  return questionTypeShortMap[String(type)] || name.slice(0, 1)
}

function getQuestionTypeColor(type) {
  return questionTypeColorMap[String(type)] || 'info'
}

function formatExamTime(value) {
  if (!value) return '--'
  const date = new Date(value)
  if (Number.isNaN(date.getTime())) return String(value)
  const pad = (num) => String(num).padStart(2, '0')
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(date.getDate())} ${pad(date.getHours())}:${pad(date.getMinutes())}`
}

async function fetchExamDetail() {
  try {
    const res = await getExamObj({ subject_exam_id: examId })
    exam.value = res.data
  } catch (error) {
    console.error('获取试卷详情失败:', error)
  }
}

async function fetchExamQuestions() {
  loading.value = true
  try {
    const res = await getExamQuestionList({
      subject_exam_id: examId,
      limit: 100,
    })
    examQuestions.value = res.data || []
  } catch (error) {
    console.error('获取试卷题目失败:', error)
  } finally {
    loading.value = false
  }
}

function handlePreview(row) {
  previewQuestion.value = row
  previewVisible.value = true
}

async function handlePublish() {
  if (!exam.value?.subject_exam_id) {
    ElMessage.error('缺少试卷主键，无法发布')
    return
  }

  try {
    await ElMessageBox.confirm(
      `确认发布试卷《${exam.value.exam_name || '未命名试卷'}》吗？发布后会自动启用，并向已通过选课的学生发送考试通知。`,
      '发布试卷',
      {
        type: 'warning',
        confirmButtonText: '确认发布',
        cancelButtonText: '取消',
      },
    )

    const res = await publishExam(exam.value.subject_exam_id)
    if (res?.result === 1) {
      ElMessage.success('发布成功，试卷已启用并已发送通知')
      fetchExamDetail()
      return
    }

    ElMessage.error('发布失败')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('发布失败:', error)
    }
  }
}

function goBack() {
  router.push('/teacher/exams')
}

onMounted(() => {
  fetchExamDetail()
  fetchExamQuestions()
})
</script>

<style scoped lang="scss">
.exam-detail-page {
  padding: 0;
}

.hero-panel {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  padding: 26px 28px;
  margin-bottom: 18px;
  border-radius: 22px;
  color: #fff;
  background:
    radial-gradient(circle at top left, rgba(96, 165, 250, 0.18), transparent 30%),
    linear-gradient(135deg, #111827 0%, #1e3a8a 56%, #2563eb 100%);
  box-shadow: 0 22px 48px rgba(37, 99, 235, 0.16);
}

.back-btn {
  margin-bottom: 14px;
}

.hero-copy {
  max-width: 620px;
}

.eyebrow {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.16em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.68);
}

.hero-copy h1 {
  margin: 0;
  font-size: 34px;
  font-weight: 800;
}

.hero-desc {
  margin: 12px 0 0;
  font-size: 14px;
  line-height: 1.8;
  color: rgba(255, 255, 255, 0.84);
}

.hero-stats {
  display: flex;
  gap: 14px;
  align-items: stretch;
}

.stat-card {
  min-width: 116px;
  padding: 16px 18px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(10px);
}

.stat-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.72);
}

.stat-card strong {
  font-size: 26px;
  line-height: 1.2;
}

.accent-blue {
  background: rgba(59, 130, 246, 0.24);
}

.accent-green {
  background: rgba(34, 197, 94, 0.2);
}

.meta-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 14px;
  margin-bottom: 18px;
}

.meta-card,
.info-card,
.table-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.info-card {
  margin-bottom: 18px;
}

.meta-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: #6b7280;
}

.meta-card strong {
  font-size: 22px;
  color: #111827;
}

.state-pill {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  padding: 6px 12px;
  border-radius: 999px;
  font-size: 12px;
  font-weight: 700;
}

.state-dot {
  width: 8px;
  height: 8px;
  border-radius: 50%;
  background: currentColor;
}

.is-enabled {
  color: #15803d;
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
}

.is-disabled {
  color: #64748b;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
}

.table-head {
  margin-bottom: 14px;
}

.table-head h3 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #111827;
}

.table-head p {
  margin: 8px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 14px;
}

.info-item {
  padding: 14px;
  border-radius: 16px;
  background: #f8fafc;
}

.info-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: #64748b;
}

.info-item strong {
  color: #111827;
  font-size: 15px;
  word-break: break-word;
}

.question-cell {
  display: flex;
  align-items: center;
  gap: 14px;
}

.question-badge {
  width: 42px;
  height: 42px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%);
  color: #1d4ed8;
  font-weight: 800;
}

.question-title {
  font-weight: 700;
  color: #111827;
}

.question-meta {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.exam-question-table :deep(.el-table__body tr:hover > td) {
  background: #eff6ff !important;
}

.exam-question-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

@media (max-width: 1024px) {
  .hero-panel {
    flex-direction: column;
  }

  .meta-grid,
  .info-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }

  .hero-stats {
    flex-wrap: wrap;
  }
}

@media (max-width: 768px) {
  .meta-grid,
  .info-grid {
    grid-template-columns: 1fr;
  }
}
</style>
