<template>
  <div class="course-students-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <el-button class="back-btn" @click="router.back()">返回课程列表</el-button>
        <p class="eyebrow">Course Enrollment Board</p>
        <h1>选课学生</h1>
        <p class="hero-desc">查看当前课程的学生选课情况、审核状态与整体人数，快速掌握课程参与规模。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">学生人数</span>
          <strong>{{ students.length }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">已通过</span>
          <strong>{{ approvedCount }}</strong>
        </div>
        <div class="stat-card accent-amber">
          <span class="stat-label">待审核</span>
          <strong>{{ pendingCount }}</strong>
        </div>
        <div class="stat-card accent-rose">
          <span class="stat-label">未通过</span>
          <strong>{{ rejectedCount }}</strong>
        </div>
      </div>
    </div>

    <div class="table-card">
      <div class="table-head">
        <div>
          <h3>{{ courseName || '课程学生列表' }}</h3>
          <p>展示当前课程下的学生名单、选课审核状态以及审核操作。</p>
        </div>
      </div>

      <div class="toolbar">
        <el-switch
          v-model="showPendingOnly"
          inline-prompt
          active-text="只看待审核"
          inactive-text="全部"
          @change="onPendingFilterChange"
        />
        <div class="toolbar-actions">
          <el-button
            type="success"
            :disabled="!selectedPendingCount || batchSubmitting"
            :loading="batchSubmitting && batchSubmittingKind === '已通过'"
            @click="batchReview('已通过')"
          >
            批量通过
            <template v-if="selectedPendingCount">（{{ selectedPendingCount }}）</template>
          </el-button>
          <el-button
            type="danger"
            plain
            :disabled="!selectedPendingCount || batchSubmitting"
            :loading="batchSubmitting && batchSubmittingKind === '未通过'"
            @click="batchReview('未通过')"
          >
            批量拒绝
            <template v-if="selectedPendingCount">（{{ selectedPendingCount }}）</template>
          </el-button>
        </div>
      </div>

      <el-table
        ref="tableRef"
        :data="displayedStudents"
        v-loading="loading"
        stripe
        class="students-table"
        @selection-change="handleSelectionChange"
      >
        <el-table-column type="selection" width="48" :selectable="selectableRow" />
        <el-table-column label="学生" min-width="220">
          <template #default="{ row }">
            <div class="student-cell">
              <div class="student-avatar">{{ (row.student_name || '学').slice(0, 1) }}</div>
              <div>
                <div class="student-name">{{ row.student_name || '未命名学生' }}</div>
                <div class="student-meta">课程：{{ row.course_name || courseName || '--' }}</div>
              </div>
            </div>
          </template>
        </el-table-column>
        <el-table-column prop="course_name" label="课程" min-width="180" />
        <el-table-column prop="number_of_elective_courses" label="选课人数" width="110" align="center" />
        <el-table-column label="状态" width="120" align="center">
          <template #default="{ row }">
            <div class="state-pill" :class="stateClass(normalizeState(row.examine_state))">
              <span class="state-dot" />
              {{ normalizeState(row.examine_state) }}
            </div>
          </template>
        </el-table-column>
        <el-table-column label="操作" width="180" align="center">
          <template #default="{ row }">
            <div class="action-group">
              <el-button
                size="small"
                type="success"
                :loading="actionLoadingId === row.course_selection_information_id && actionLoadingState === '已通过'"
                :disabled="isActionDisabled(row, '已通过')"
                @click="confirmAndReview(row, '已通过')"
              >
                通过
              </el-button>
              <el-button
                size="small"
                type="danger"
                plain
                :loading="actionLoadingId === row.course_selection_information_id && actionLoadingState === '未通过'"
                :disabled="isActionDisabled(row, '未通过')"
                @click="confirmAndReview(row, '未通过')"
              >
                拒绝
              </el-button>
            </div>
          </template>
        </el-table-column>
      </el-table>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { getCourseSelectionList, setCourseSelection } from '@/api/course'

const route = useRoute()
const router = useRouter()
const courseId = computed(() => Number(route.params.id))
const students = ref([])
const loading = ref(false)
const actionLoadingId = ref(null)
const actionLoadingState = ref('')
const tableRef = ref(null)
const showPendingOnly = ref(false)
const selectedRows = ref([])
const batchSubmitting = ref(false)
const batchSubmittingKind = ref('')

const displayedStudents = computed(() => {
  if (!showPendingOnly.value) return students.value
  return students.value.filter(item => normalizeState(item.examine_state) === '待审核')
})

const selectedPendingCount = computed(
  () => selectedRows.value.filter(r => normalizeState(r.examine_state) === '待审核').length,
)

function normalizeState(state) {
  if (state === '已通过') return '已通过'
  if (state === '未通过') return '未通过'
  return '待审核'
}

function stateClass(state) {
  return {
    'is-approved': state === '已通过',
    'is-pending': state === '待审核',
    'is-rejected': state === '未通过',
  }
}

const approvedCount = computed(() => students.value.filter(item => normalizeState(item.examine_state) === '已通过').length)
const pendingCount = computed(() => students.value.filter(item => normalizeState(item.examine_state) === '待审核').length)
const rejectedCount = computed(() => students.value.filter(item => normalizeState(item.examine_state) === '未通过').length)
const courseName = computed(() => students.value[0]?.course_name || '')

async function loadStudents() {
  loading.value = true
  try {
    const res = await getCourseSelectionList({ source_id: courseId.value, page: 1, limit: 100 })
    students.value = res.result?.list || []
  } finally {
    loading.value = false
  }
}

function isActionDisabled(row, targetState) {
  const rowId = row.course_selection_information_id
  return (
    normalizeState(row.examine_state) === targetState ||
    actionLoadingId.value === rowId ||
    batchSubmitting.value
  )
}

function selectableRow(row) {
  return normalizeState(row.examine_state) === '待审核' && !batchSubmitting.value
}

function handleSelectionChange(rows) {
  selectedRows.value = rows
}

function onPendingFilterChange() {
  tableRef.value?.clearSelection()
}

async function confirmAndReview(row, targetState) {
  const rowId = row.course_selection_information_id
  if (!rowId) {
    ElMessage.error('缺少选课记录编号，无法审核')
    return
  }

  const name = row.student_name || '该学生'
  const isPass = targetState === '已通过'
  try {
    await ElMessageBox.confirm(
      isPass ? `确认通过「${name}」的选课申请吗？` : `确认拒绝「${name}」的选课申请吗？`,
      '审核确认',
      {
        type: 'warning',
        confirmButtonText: '确认',
        cancelButtonText: '取消',
      },
    )
  } catch {
    return
  }

  await reviewStudent(row, targetState)
}

async function reviewStudent(row, targetState) {
  const rowId = row.course_selection_information_id
  if (!rowId) {
    ElMessage.error('缺少选课记录编号，无法审核')
    return
  }

  actionLoadingId.value = rowId
  actionLoadingState.value = targetState
  try {
    await setCourseSelection(rowId, { examine_state: targetState })
    row.examine_state = targetState
    ElMessage.success(targetState === '已通过' ? '审核已通过' : '已拒绝该选课申请')
  } finally {
    actionLoadingId.value = null
    actionLoadingState.value = ''
  }
}

async function batchReview(targetState) {
  const pendingSelected = selectedRows.value.filter(r => normalizeState(r.examine_state) === '待审核')
  if (!pendingSelected.length) {
    ElMessage.warning('请先勾选待审核的学生')
    return
  }

  const n = pendingSelected.length
  const isPass = targetState === '已通过'
  try {
    await ElMessageBox.confirm(
      isPass
        ? `确认批量通过已选中的 ${n} 条选课申请吗？`
        : `确认批量拒绝已选中的 ${n} 条选课申请吗？`,
      '批量审核确认',
      {
        type: 'warning',
        confirmButtonText: '确认',
        cancelButtonText: '取消',
      },
    )
  } catch {
    return
  }

  batchSubmitting.value = true
  batchSubmittingKind.value = targetState
  try {
    for (const row of pendingSelected) {
      const id = row.course_selection_information_id
      if (!id) continue
      await setCourseSelection(id, { examine_state: targetState })
      row.examine_state = targetState
    }
    ElMessage.success(isPass ? `已通过 ${n} 条选课申请` : `已拒绝 ${n} 条选课申请`)
    tableRef.value?.clearSelection()
  } finally {
    batchSubmitting.value = false
    batchSubmittingKind.value = ''
  }
}

onMounted(loadStudents)
</script>

<style lang="scss" scoped>
.course-students-page {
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
    radial-gradient(circle at top left, rgba(34, 197, 94, 0.18), transparent 30%),
    linear-gradient(135deg, #111827 0%, #14532d 56%, #16a34a 100%);
  box-shadow: 0 22px 48px rgba(22, 163, 74, 0.16);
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

.accent-rose {
  background: rgba(244, 63, 94, 0.2);
}

.table-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15, 23, 42, 0.06);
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

.toolbar {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 14px;
  margin-bottom: 14px;
  padding: 12px 14px;
  border-radius: 14px;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
}

.toolbar-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
}

.student-cell {
  display: flex;
  align-items: center;
  gap: 12px;
}

.student-avatar {
  width: 42px;
  height: 42px;
  border-radius: 14px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: linear-gradient(135deg, #dcfce7 0%, #bbf7d0 100%);
  color: #15803d;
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

.is-approved {
  color: #15803d;
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
}

.is-pending {
  color: #b45309;
  background: #fffbeb;
  border: 1px solid #fde68a;
}

.is-rejected {
  color: #be123c;
  background: #fff1f2;
  border: 1px solid #fecdd3;
}

.action-group {
  display: flex;
  justify-content: center;
  gap: 8px;
}

.students-table :deep(.el-table__body tr:hover > td) {
  background: #f0fdf4 !important;
}

.students-table :deep(.el-table__row td) {
  padding-top: 14px;
  padding-bottom: 14px;
}

@media (max-width: 900px) {
  .hero-panel {
    flex-direction: column;
  }

  .hero-stats {
    flex-wrap: wrap;
  }
}
</style>
