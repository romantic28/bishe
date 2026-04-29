<template>
  <div class="grading-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <p class="eyebrow">Exam Review Center</p>
        <h1>答卷批改</h1>
        <p class="hero-desc">先选择试卷，再进入该试卷的答卷列表进行批改、查看评分状态与提交规模。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">试卷数量</span>
          <strong>{{ total }}</strong>
        </div>
        <div class="stat-card accent-blue">
          <span class="stat-label">启用中</span>
          <strong>{{ enabledCount }}</strong>
        </div>
        <div class="stat-card accent-emerald">
          <span class="stat-label">当前页</span>
          <strong>{{ currentPage }}</strong>
        </div>
      </div>
    </div>

    <div class="table-shell">
      <div class="table-head">
        <div>
          <h3>试卷列表</h3>
          <p>点击“进入批改”即可查看该试卷下所有学生答卷。</p>
        </div>
        <div class="filter-bar">
          <span class="filter-title">类别筛选</span>
          <el-select
            v-model="subjectFilter"
            clearable
            filterable
            placeholder="按类别筛选试卷"
            class="subject-filter"
            @change="handleSubjectChange"
          >
            <el-option
              v-for="category in subjectOptions"
              :key="category"
              :label="category"
              :value="category"
            />
          </el-select>
        </div>
      </div>

      <el-table :data="examList" stripe v-loading="loading" class="grading-table">
        <el-table-column label="试卷" min-width="320">
          <template #default="{ row }">
            <div class="exam-cell">
              <div class="exam-badge">{{ row.subject_exam_id }}</div>
              <div>
                <div class="exam-name">{{ row.exam_name }}</div>
                <div class="exam-meta">{{ row.subject_name || '未分类类别' }}</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="subject_name" label="类别" width="150" />
        <el-table-column prop="exam_duration" label="时长(分)" width="120" align="center" />
        <el-table-column prop="exam_total_score" label="总分" width="100" align="center" />
        <el-table-column label="状态" width="130" align="center">
          <template #default="{ row }">
            <div class="state-pill" :class="row.exam_state === 1 ? 'is-enabled' : 'is-disabled'">
              <span class="state-dot" />
              {{ row.exam_state === 1 ? '启用' : '禁用' }}
            </div>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="140" align="center">
          <template #default="{ row }">
            <el-button type="primary" link @click="goToSubmissions(row.subject_exam_id)">进入批改</el-button>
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
          @change="fetchExams"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { getExamList } from '@/api/question'
import { getCategoryList } from '@/api/course'

const router = useRouter()
const loading = ref(false)
const examList = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)
const subjectFilter = ref('')
const subjectOptions = ref([])

const enabledCount = computed(() => examList.value.filter(item => item.exam_state === 1).length)

async function fetchCategoryOptions() {
  try {
    const res = await getCategoryList({ page: 1, limit: 100 })
    const list = res?.data || res?.result?.list || []
    subjectOptions.value = list
      .map(item => item.course_category)
      .filter(Boolean)
  } catch (error) {
    console.error('获取课程类别失败:', error)
  }
}

async function fetchExams() {
  loading.value = true
  try {
    const res = await getExamList({
      page: currentPage.value,
      limit: pageSize.value,
      ...(subjectFilter.value ? { subject_name: subjectFilter.value } : {}),
    })
    examList.value = res.data || []
    total.value = res.total || 0
  } finally {
    loading.value = false
  }
}

function handleSubjectChange() {
  currentPage.value = 1
  fetchExams()
}

function goToSubmissions(examId) {
  router.push(`/teacher/exams/${examId}/submissions`)
}

onMounted(async () => {
  await fetchCategoryOptions()
  fetchExams()
})
</script>

<style scoped lang="scss">
.grading-page {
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
    radial-gradient(circle at top left, rgba(34, 211, 238, 0.18), transparent 30%),
    linear-gradient(135deg, #111827 0%, #1d4ed8 55%, #2563eb 100%);
  box-shadow: 0 22px 48px rgba(37, 99, 235, 0.18);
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
  color: rgba(255, 255, 255, 0.82);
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

.accent-blue {
  background: rgba(59, 130, 246, 0.28);
}

.accent-emerald {
  background: rgba(16, 185, 129, 0.24);
}

.table-shell {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.table-head {
  display: flex;
  justify-content: space-between;
  gap: 16px;
  align-items: flex-end;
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

.filter-bar {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.filter-title {
  font-size: 12px;
  font-weight: 700;
  color: #6b7280;
}

.subject-filter {
  width: 240px;
}

.exam-cell {
  display: flex;
  align-items: center;
  gap: 14px;
}

.exam-badge {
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

.exam-name {
  font-weight: 700;
  color: #111827;
}

.exam-meta {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.grading-table :deep(.el-table__body tr) {
  transition: transform 0.18s ease, box-shadow 0.18s ease, background-color 0.18s ease;
}

.grading-table :deep(.el-table__body tr:hover > td) {
  background: #f8fbff !important;
}

.grading-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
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

.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}

@media (max-width: 900px) {
  .hero-panel,
  .table-head {
    flex-direction: column;
    align-items: stretch;
  }

  .hero-stats {
    flex-wrap: wrap;
  }

  .subject-filter {
    width: 100%;
  }
}
</style>
