<template>
  <div class="exams-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <p class="eyebrow">Exam Authoring Hub</p>
        <h1>试卷管理</h1>
        <p class="hero-desc">统一管理试卷创建、编辑、详情查看与答卷入口，并按课程、科目和状态快速筛选。</p>
      </div>
      <div class="hero-actions">
        <div class="stat-card">
          <span class="stat-label">试卷总数</span>
          <strong>{{ total }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">启用中</span>
          <strong>{{ enabledCount }}</strong>
        </div>
        <div class="stat-card accent-sky">
          <span class="stat-label">当前页</span>
          <strong>{{ currentPage }}</strong>
        </div>
        <el-button type="primary" class="create-btn" @click="goToCreate">创建试卷</el-button>
      </div>
    </div>

    <div class="filter-card">
      <div class="filter-head">
        <div>
          <h3>试卷筛选</h3>
          <p>按科目与状态筛选试卷列表，快速进入试卷详情或答卷批改。</p>
        </div>
      </div>

      <div class="filter-grid">
        <el-select
          v-model="filters.subject_id"
          placeholder="选择科目"
          clearable
          class="filter-item"
          @change="handleFilterChange"
        >
          <el-option
            v-for="subject in subjects"
            :key="subject.subject_id"
            :label="subject.subject_name"
            :value="subject.subject_id"
          />
        </el-select>

        <el-select
          v-model="filters.exam_state"
          placeholder="选择状态"
          clearable
          class="filter-item"
          @change="handleFilterChange"
        >
          <el-option label="启用" :value="1" />
          <el-option label="禁用" :value="0" />
        </el-select>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>试卷列表</h3>
          <p>支持查看详情、编辑试卷、发布试卷、查看答卷与删除试卷。</p>
        </div>
      </div>

      <el-table :data="examList" stripe v-loading="loading" class="exams-table">
        <el-table-column label="试卷" min-width="320">
          <template #default="{ row }">
            <div class="exam-cell">
              <div class="exam-badge">{{ row.subject_exam_id }}</div>
              <div>
                <div class="exam-name">{{ row.exam_name }}</div>
                <div class="exam-meta">{{ row.course_name || '未关联课程' }} · {{ row.subject_name || '未分类科目' }}</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="course_name" label="课程" min-width="160" />
        <el-table-column prop="subject_name" label="科目" width="130" />
        <el-table-column prop="exam_duration" label="时长(分)" width="110" align="center" />
        <el-table-column prop="exam_total_score" label="总分" width="100" align="center" />
        <el-table-column label="状态" width="120" align="center">
          <template #default="{ row }">
            <div class="state-pill" :class="row.exam_state === 1 ? 'is-enabled' : 'is-disabled'">
              <span class="state-dot" />
              {{ row.exam_state === 1 ? '启用' : '禁用' }}
            </div>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="320" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="goToDetail(row.subject_exam_id)">详情</el-button>
            <el-button link type="primary" @click="goToEdit(row.subject_exam_id)">编辑</el-button>
            <el-button
              v-if="row.exam_state !== 1"
              link
              type="success"
              @click="handlePublish(row)"
            >
              发布
            </el-button>
            <el-button link type="primary" @click="goToSubmissions(row.subject_exam_id)">答卷</el-button>
            <el-popconfirm
              title="确定删除该试卷吗？"
              confirm-button-text="确定"
              cancel-button-text="取消"
              @confirm="handleDelete(row.subject_exam_id)"
            >
              <template #reference>
                <el-button link type="danger">删除</el-button>
              </template>
            </el-popconfirm>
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
import { ref, reactive, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getExamList, delExam, publishExam } from '@/api/question'
import { getSubjectList } from '@/api/subject'

const router = useRouter()

const loading = ref(false)
const examList = ref([])
const subjects = ref([])
const currentPage = ref(1)
const pageSize = ref(10)
const total = ref(0)

const filters = reactive({
  subject_id: null,
  exam_state: null,
})

const enabledCount = computed(() => examList.value.filter(item => item.exam_state === 1).length)

async function fetchSubjects() {
  try {
    const res = await getSubjectList({ limit: 100 })
    subjects.value = res.data || []
  } catch (error) {
    console.error('获取科目列表失败:', error)
  }
}

async function fetchExams() {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      ...filters,
    }
    const res = await getExamList(params)
    examList.value = res.data || []
    total.value = res.total || 0
  } catch (error) {
    console.error('获取试卷列表失败:', error)
  } finally {
    loading.value = false
  }
}

function handleFilterChange() {
  currentPage.value = 1
  fetchExams()
}

async function handleDelete(id) {
  try {
    if (!id) {
      ElMessage.error('缺少试卷主键，无法删除')
      return
    }
    await delExam({ subject_exam_id: id })
    ElMessage.success('删除成功')
    fetchExams()
  } catch (error) {
    console.error('删除失败:', error)
  }
}

async function handlePublish(row) {
  if (!row?.subject_exam_id) {
    ElMessage.error('缺少试卷主键，无法发布')
    return
  }

  try {
    await ElMessageBox.confirm(
      `确认发布试卷《${row.exam_name || '未命名试卷'}》吗？发布后会自动启用，并向已通过选课的学生发送考试通知。`,
      '发布试卷',
      {
        type: 'warning',
        confirmButtonText: '确认发布',
        cancelButtonText: '取消',
      },
    )

    const res = await publishExam(row.subject_exam_id)
    if (res?.result === 1) {
      ElMessage.success('发布成功，试卷已启用并已发送通知')
      fetchExams()
      return
    }

    ElMessage.error('发布失败')
  } catch (error) {
    if (error !== 'cancel') {
      console.error('发布失败:', error)
    }
  }
}

function goToCreate() {
  router.push('/teacher/exams/create')
}

function goToEdit(id) {
  router.push(`/teacher/exams/${id}/edit`)
}

function goToDetail(id) {
  router.push(`/teacher/exams/${id}`)
}

function goToSubmissions(id) {
  router.push(`/teacher/exams/${id}/submissions`)
}

onMounted(() => {
  fetchSubjects()
  fetchExams()
})
</script>

<style scoped lang="scss">
.exams-page {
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
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.18), transparent 32%),
    linear-gradient(135deg, #111827 0%, #0f172a 40%, #1d4ed8 100%);
  box-shadow: 0 22px 48px rgba(29, 78, 216, 0.16);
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

.hero-actions {
  display: flex;
  align-items: stretch;
  gap: 14px;
  flex-wrap: wrap;
  justify-content: flex-end;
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

.accent-sky {
  background: rgba(56, 189, 248, 0.22);
}

.create-btn {
  align-self: flex-start;
}

.filter-card,
.table-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
}

.filter-card {
  margin-bottom: 18px;
}

.filter-head,
.table-head {
  margin-bottom: 14px;
}

.filter-head h3,
.table-head h3 {
  margin: 0;
  font-size: 20px;
  font-weight: 700;
  color: #111827;
}

.filter-head p,
.table-head p {
  margin: 8px 0 0;
  font-size: 13px;
  color: #6b7280;
}

.filter-grid {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 220px));
  gap: 12px;
}

.filter-item {
  width: 100%;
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

.exams-table :deep(.el-table__body tr:hover > td) {
  background: #eff6ff !important;
}

.exams-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  margin-top: 18px;
}

@media (max-width: 900px) {
  .hero-panel {
    flex-direction: column;
  }

  .hero-actions {
    flex-wrap: wrap;
  }

  .filter-grid {
    grid-template-columns: 1fr;
  }
}
</style>
