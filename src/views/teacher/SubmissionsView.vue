<template>
  <div class="submissions-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <el-button class="back-btn" @click="goBack">返回试卷列表</el-button>
        <p class="eyebrow">Submission Review Board</p>
        <h1>答卷列表</h1>
        <p class="hero-desc">查看试卷《{{ examName || '未命名试卷' }}》下所有学生答卷，并按评分状态快速进入批改。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">答卷总数</span>
          <strong>{{ total }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">已评分</span>
          <strong>{{ gradedCount }}</strong>
        </div>
        <div class="stat-card accent-amber">
          <span class="stat-label">待批改</span>
          <strong>{{ pendingCount }}</strong>
        </div>
      </div>
    </div>

    <div class="content-card">
      <div class="toolbar">
        <div>
          <h3>提交记录</h3>
          <p>可按评分状态筛选，并导出当前试卷的答卷数据。</p>
        </div>
        <div class="toolbar-actions">
          <el-select
            v-model="filters.score_state"
            placeholder="选择评分状态"
            clearable
            class="status-filter"
            @change="handleFilterChange"
          >
            <el-option label="已评分" :value="1" />
            <el-option label="待批改" :value="0" />
          </el-select>
          <el-button type="primary" @click="handleExport">导出Excel</el-button>
        </div>
      </div>

      <el-table :data="submissionList" stripe v-loading="loading" class="submissions-table">
        <el-table-column label="学生" min-width="180">
          <template #default="{ row }">
            <div class="student-cell">
              <div class="student-avatar">{{ (row.user_name || '学').slice(0, 1) }}</div>
              <div>
                <div class="student-name">{{ row.user_name || '未命名学生' }}</div>
                <div class="student-meta">答卷编号 {{ row.subject_user_answer_id }}</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="objective_score" label="客观题得分" width="130" align="center" />
        <el-table-column prop="subjective_score" label="主观题得分" width="130" align="center" />
        <el-table-column prop="score" label="总分" width="100" align="center">
          <template #default="{ row }">
            <span class="score-value">{{ row.score ?? 0 }}</span>
          </template>
        </el-table-column>
        <el-table-column label="状态" width="120" align="center">
          <template #default="{ row }">
            <div class="state-pill" :class="row.score_state === 1 ? 'is-scored' : 'is-pending'">
              <span class="state-dot" />
              {{ row.score_state === 1 ? '已评分' : '待批改' }}
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="create_time" label="提交时间" width="180" />
        <el-table-column label="操作" width="140" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="goToGrade(row.subject_user_answer_id)">
              {{ row.score_state === 1 ? '查看答卷' : '进入批改' }}
            </el-button>
          </template>
        </el-table-column>
      </el-table>

      <div class="pagination-wrap">
        <el-pagination
          v-model:current-page="currentPage"
          v-model:page-size="pageSize"
          :page-sizes="[10, 20, 50]"
          :total="total"
          layout="total, sizes, prev, pager, next, jumper"
          @change="fetchSubmissions"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getAnswerList, exportAnswer, getExamObj } from '@/api/question'

const router = useRouter()
const route = useRoute()

const examId = route.params.id
const examName = ref('')
const loading = ref(false)
const submissionList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const filters = reactive({
  score_state: null,
})

const gradedCount = computed(() => submissionList.value.filter(item => item.score_state === 1).length)
const pendingCount = computed(() => submissionList.value.filter(item => item.score_state !== 1).length)

async function fetchExamName() {
  try {
    const res = await getExamObj({ subject_exam_id: examId })
    examName.value = res.data?.exam_name || ''
  } catch (error) {
    console.error('获取试卷信息失败:', error)
  }
}

async function fetchSubmissions() {
  loading.value = true
  try {
    const params = {
      subject_exam_id: examId,
      page: currentPage.value,
      limit: pageSize.value,
      ...filters,
    }
    const res = await getAnswerList(params)
    submissionList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取答卷列表失败:', error)
  } finally {
    loading.value = false
  }
}

function handleFilterChange() {
  currentPage.value = 1
  fetchSubmissions()
}

async function handleExport() {
  try {
    const blob = await exportAnswer({ subject_exam_id: examId })
    const url = window.URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = url
    a.download = `答卷_${examName.value}_${new Date().getTime()}.xlsx`
    a.click()
    window.URL.revokeObjectURL(url)
    ElMessage.success('导出成功')
  } catch (error) {
    console.error('导出失败:', error)
  }
}

function goBack() {
  router.push('/teacher/grading')
}

function goToGrade(answerId) {
  router.push(`/teacher/exams/${examId}/submissions/${answerId}/grade`)
}

onMounted(() => {
  fetchExamName()
  fetchSubmissions()
})
</script>

<style scoped lang="scss">
.submissions-page {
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
    radial-gradient(circle at top left, rgba(167, 139, 250, 0.2), transparent 32%),
    linear-gradient(135deg, #111827 0%, #312e81 58%, #4f46e5 100%);
  box-shadow: 0 22px 48px rgba(79, 70, 229, 0.16);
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
  font-size: 30px;
  line-height: 1;
}

.accent-green {
  background: rgba(34, 197, 94, 0.2);
}

.accent-amber {
  background: rgba(245, 158, 11, 0.22);
}

.content-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.toolbar {
  display: flex;
  justify-content: space-between;
  align-items: flex-end;
  gap: 16px;
  margin-bottom: 14px;
}

.toolbar h3 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #111827;
}

.toolbar p {
  margin: 8px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.toolbar-actions {
  display: flex;
  gap: 10px;
  align-items: center;
}

.status-filter {
  width: 180px;
}

.student-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.student-avatar {
  width: 40px;
  height: 40px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #ede9fe 0%, #ddd6fe 100%);
  color: #5b21b6;
  font-weight: 800;
}

.student-name {
  font-weight: 700;
  color: #111827;
}

.student-meta {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.score-value {
  font-weight: 800;
  color: #1d4ed8;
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

.is-scored {
  color: #15803d;
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
}

.is-pending {
  color: #b45309;
  background: #fffbeb;
  border: 1px solid #fde68a;
}

.submissions-table :deep(.el-table__body tr:hover > td) {
  background: #faf5ff !important;
}

.submissions-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}

@media (max-width: 960px) {
  .hero-panel,
  .toolbar {
    flex-direction: column;
    align-items: stretch;
  }

  .hero-stats {
    flex-wrap: wrap;
  }

  .toolbar-actions,
  .status-filter {
    width: 100%;
  }
}
</style>
