<template>
  <div class="page-container">
    <!-- 页头 -->
    <div class="page-header">
      <div>
        <h2>我的错题本</h2>
        <p class="sub">共 <b>{{ totalCount }}</b> 道错题，认真复习，查漏补缺</p>
      </div>
      <el-button :icon="Download" @click="handleExport">导出 Excel</el-button>
    </div>

    <!-- 统计卡片 -->
    <div class="stat-row">
      <div class="stat-card">
        <div class="stat-num">{{ totalCount }}</div>
        <div class="stat-label">总错题数</div>
      </div>
      <div
        v-for="item in groupList"
        :key="item.subject_name"
        class="stat-card clickable"
        :class="{ active: filters.subject_name === item.subject_name }"
        @click="toggleSubject(item.subject_name)"
      >
        <div class="stat-num">{{ item.count }}</div>
        <div class="stat-label">{{ item.subject_name }}</div>
      </div>
    </div>

    <!-- 筛选栏 -->
    <div class="filter-bar">
      <el-select
        v-model="filters.subject_name"
        placeholder="全部科目"
        clearable
        style="width: 140px"
        @change="onFilterChange"
      >
        <el-option
          v-for="item in subjectFilterOptions"
          :key="item.value"
          :label="item.label"
          :value="item.value"
        />
      </el-select>

      <el-select
        v-model="filters.type"
        placeholder="全部题型"
        clearable
        style="width: 130px"
        @change="onFilterChange"
      >
        <el-option label="单选题" value="单选题" />
        <el-option label="多选题" value="多选题" />
        <el-option label="判断题" value="判断题" />
        <el-option label="简答题" value="简答题" />
      </el-select>

      <el-input
        v-model="filters.exam_id"
        placeholder="试卷 ID 筛选"
        clearable
        style="width: 160px"
        @change="onFilterChange"
      />

      <el-button @click="resetFilters">重置</el-button>
    </div>

    <!-- 列表 -->
    <div v-loading="loading" class="list-wrap">
      <el-empty v-if="!loading && list.length === 0" description="暂无错题记录" />

      <div v-for="item in list" :key="item.user_answer_id" class="wrong-card">
        <div class="card-left">
          <div class="card-tags">
            <el-tag size="small" type="info" effect="plain">{{ item.subject_name || '未知科目' }}</el-tag>
            <el-tag size="small" :type="typeTagMap[item.type] || 'default'" effect="plain">
              {{ item.type || '未知题型' }}
            </el-tag>
            <el-tag size="small" :type="reviewedTagType(item)" effect="plain">
              {{ reviewedLabel(item) }}
            </el-tag>
            <el-tag
              v-if="item.score_state === 0"
              size="small"
              type="warning"
              effect="plain"
            >待批改</el-tag>
            <el-tag
              v-else
              size="small"
              type="success"
              effect="plain"
            >已批改</el-tag>
          </div>
          <p class="card-title">{{ item.title }}</p>
          <div class="card-answers">
            <span class="ans wrong">你的答案：{{ item.answers || '（未作答）' }}</span>
            <el-icon class="arr"><ArrowRight /></el-icon>
            <span class="ans correct">正确答案：{{ item.answer }}</span>
          </div>
        </div>
        <div class="card-right">
          <div class="card-meta">{{ formatTime(item.create_time) }}</div>
          <div class="card-meta muted">试卷 #{{ item.exam_id }}</div>
          <div class="card-actions">
            <el-button
              type="primary"
              link
              size="small"
              @click="router.push(`/student/wrong-book/${item.user_answer_id}`)"
            >查看详情</el-button>
            <el-button
              type="success"
              link
              size="small"
              :disabled="normalizeReviewedState(item)"
              @click="markReviewed(item)"
            >{{ normalizeReviewedState(item) ? '已回顾' : '标记已回顾' }}</el-button>
            <el-popconfirm
              title="确定将这道错题移出错题本？"
              confirm-button-text="移出"
              cancel-button-text="取消"
              @confirm="handleDel(item.user_answer_id)"
            >
              <template #reference>
                <el-button type="danger" link size="small">移出错题本</el-button>
              </template>
            </el-popconfirm>
          </div>
        </div>
      </div>
    </div>

    <!-- 分页 -->
    <el-pagination
      v-if="total > 0"
      v-model:current-page="page"
      v-model:page-size="pageSize"
      :total="total"
      :page-sizes="[10, 20, 50]"
      layout="total, sizes, prev, pager, next"
      background
      class="pagination"
      @current-change="loadList"
      @size-change="onSizeChange"
    />
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage } from 'element-plus'
import { ArrowRight, Download } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { getWrongList, delWrong, countWrong, groupWrong, exportWrong } from '@/api/wrong'
import { getSubjectList } from '@/api/subject'
import { getStudentUserById, getStudentList } from '@/api/user'
import { getLoginState } from '@/api/auth'
import { getUserInfo } from '@/utils/auth'

const router = useRouter()
const userStore = useUserStore()

const list = ref([])
const total = ref(0)
const totalCount = ref(0)
const groupList = ref([])
/** 全量科目（接口规范化后的 data） */
const baseSubjectOptions = ref([])
/** 下拉：全量科目 + 分组/列表里出现但未在科目表中的名称 */
const subjectFilterOptions = ref([])
const loading = ref(false)
const page = ref(1)
const pageSize = ref(10)
const reviewedIds = ref([])

const filters = reactive({
  subject_name: '',
  type: '',
  exam_id: '',
})

const typeTagMap = {
  单选题: 'primary',
  多选题: 'success',
  判断题: 'warning',
  简答题: 'danger',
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

function pickStudentId(source) {
  return source?.student_users_id ?? source?.student_id ?? source?.studentId ?? source?.id ?? null
}

function pickUserId(source) {
  return source?.user_id ?? source?.userId ?? null
}

async function resolveStudentId() {
  let studentId = pickStudentId(userStore.userInfo) || pickStudentId(getUserInfo())
  if (studentId) return studentId

  let userId = pickUserId(userStore.userInfo) || pickUserId(getUserInfo()) || userStore.userId
  if (!userId) {
    try {
      const stateRes = await getLoginState()
      const stateObj = stateRes?.result?.obj || stateRes?.data || stateRes || null
      userId = pickUserId(stateObj)
      studentId = pickStudentId(stateObj)
      if (studentId) return studentId
    } catch (e) {
      console.warn('查询登录态失败', e)
    }
  }

  if (!userId) return null

  try {
    const stuRes = await getStudentUserById(userId)
    const stuObj = stuRes?.student_user || stuRes?.result?.obj || stuRes?.data || stuRes || null
    studentId = pickStudentId(stuObj)
    if (studentId) return studentId
  } catch (e) {
    console.warn('通过 get_user_by_id 查询 student_id 失败', e)
  }

  try {
    const listRes = await getStudentList({ user_id: userId, page: 1, limit: 1 })
    const first = listRes?.result?.list?.[0] || listRes?.data?.[0] || listRes?.list?.[0] || null
    studentId = pickStudentId(first)
    if (studentId) return studentId
  } catch (e) {
    console.warn('通过 get_list 查询 student_id 失败', e)
  }

  return null
}

function reviewStorageKey(studentId) {
  return `wrong-book-reviewed:${studentId}`
}

function readReviewedIds(studentId) {
  if (!studentId) return []
  try {
    const raw = localStorage.getItem(reviewStorageKey(studentId))
    const parsed = raw ? JSON.parse(raw) : []
    return Array.isArray(parsed) ? parsed.map(id => Number(id)).filter(Boolean) : []
  } catch {
    return []
  }
}

function writeReviewedIds(studentId, ids) {
  if (!studentId) return
  localStorage.setItem(reviewStorageKey(studentId), JSON.stringify(ids))
}

function normalizeReviewedState(item) {
  return reviewedIds.value.includes(item?.user_answer_id)
    || item?.is_reviewed === 1
    || item?.is_reviewed === '1'
    || item?.reviewed === 1
    || item?.reviewed === '1'
    || item?.review_state === 1
    || item?.review_state === '1'
    || item?.review_status === 1
    || item?.review_status === '1'
    || item?.is_review === 1
    || item?.is_review === '1'
    || item?.review_flag === 1
    || item?.review_flag === '1'
}

function reviewedLabel(item) {
  return normalizeReviewedState(item) ? '已回顾' : '待回顾'
}

function reviewedTagType(item) {
  return normalizeReviewedState(item) ? 'success' : 'warning'
}

async function markReviewed(row) {
  const id = row?.user_answer_id
  if (!id) {
    ElMessage.error('缺少错题主键，无法标记')
    return
  }
  if (normalizeReviewedState(row)) {
    ElMessage.info('该错题已标记为已回顾')
    return
  }

  const sid = await resolveStudentId()
  reviewedIds.value = [...reviewedIds.value, id]
  writeReviewedIds(sid, reviewedIds.value)
  ElMessage.success('已标记为已回顾')
}

function normalizeWrongListResponse(res) {
  const result = res?.result ?? res?.data ?? res ?? {}
  const list = result?.list ?? res?.list ?? []
  const count = result?.count ?? res?.count ?? list.length ?? 0
  return {
    list: Array.isArray(list) ? list : [],
    count: Number(count) || 0,
  }
}

function normalizeWrongGroupResponse(res) {
  const result = res?.result ?? res?.data ?? res ?? {}
  const list = result?.list ?? res?.list ?? []
  return Array.isArray(list) ? list : []
}

async function loadSubjectFilterOptions() {
  try {
    const res = await getSubjectList({ limit: 500 })
    baseSubjectOptions.value = (res.data || [])
      .map((s) => {
        const name = String(s.subject_name ?? s.name ?? '').trim()
        if (!name) return null
        return { label: name, value: name }
      })
      .filter(Boolean)
  } catch (e) {
    console.error('获取科目列表失败:', e)
    baseSubjectOptions.value = []
  }
}

function refreshMergedSubjectOptions() {
  const map = new Map()
  for (const o of baseSubjectOptions.value) {
    map.set(o.value, { label: o.label, value: o.value })
  }
  for (const g of groupList.value) {
    const name = String(g.subject_name ?? g.name ?? g.groupby_value ?? '').trim()
    if (name) map.set(name, { label: name, value: name })
  }
  for (const row of list.value) {
    const name = String(row.subject_name ?? '').trim()
    if (name && name !== '未知科目') map.set(name, { label: name, value: name })
  }
  subjectFilterOptions.value = Array.from(map.values()).sort((a, b) =>
    a.label.localeCompare(b.label, 'zh-CN'),
  )
}

async function loadStats() {
  const sid = await resolveStudentId()
  if (!sid) return
  const [cntRes, grpRes] = await Promise.allSettled([
    countWrong({ student_id: sid }),
    groupWrong({ student_id: sid, groupby: 'subject_name' }),
  ])
  if (cntRes.status === 'fulfilled') {
    totalCount.value = Number(cntRes.value?.result ?? cntRes.value?.data ?? cntRes.value ?? 0) || 0
  }
  if (grpRes.status === 'fulfilled') groupList.value = normalizeWrongGroupResponse(grpRes.value)
  refreshMergedSubjectOptions()
}

async function loadList() {
  const sid = await resolveStudentId()
  if (!sid) return
  reviewedIds.value = readReviewedIds(sid)
  loading.value = true
  try {
    const params = {
      student_id: sid,
      page: page.value,
      limit: pageSize.value,
      sort: 'create_time',
      order: 'desc',
    }
    if (filters.subject_name) params.subject_name = filters.subject_name
    if (filters.type) params.type = filters.type
    if (filters.exam_id) params.exam_id = Number(filters.exam_id)
    const res = await getWrongList(params)
    const normalized = normalizeWrongListResponse(res)
    list.value = normalized.list
    total.value = normalized.count
    refreshMergedSubjectOptions()
  } finally {
    loading.value = false
  }
}

function onFilterChange() {
  page.value = 1
  loadList()
}

function onSizeChange() {
  page.value = 1
  loadList()
}

function resetFilters() {
  filters.subject_name = ''
  filters.type = ''
  filters.exam_id = ''
  page.value = 1
  loadList()
}

function toggleSubject(name) {
  filters.subject_name = filters.subject_name === name ? '' : name
  page.value = 1
  loadList()
}

async function handleDel(id) {
  if (!id) { ElMessage.error('缺少错题主键，无法移出'); return }
  const sid = await resolveStudentId()
  await delWrong({ user_answer_id: id })
  reviewedIds.value = reviewedIds.value.filter(itemId => itemId !== id)
  writeReviewedIds(sid, reviewedIds.value)
  ElMessage.success('已移出错题本')
  loadStats()
  loadList()
}

async function handleExport() {
  const sid = await resolveStudentId()
  if (!sid) return
  const params = { student_id: sid }
  if (filters.subject_name) params.subject_name = filters.subject_name
  if (filters.type) params.type = filters.type
  if (filters.exam_id) params.exam_id = Number(filters.exam_id)
  try {
    const blob = await exportWrong(params)
    const url = URL.createObjectURL(blob)
    const a = document.createElement('a')
    a.href = url
    a.download = '错题记录.xlsx'
    a.click()
    URL.revokeObjectURL(url)
  } catch {
    ElMessage.error('导出失败')
  }
}

onMounted(async () => {
  await loadSubjectFilterOptions()
  await loadStats()
  await loadList()
})
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }

.page-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  margin-bottom: 20px;
  h2 { font-size: 22px; font-weight: 700; margin-bottom: 4px; }
  .sub { font-size: 13px; color: var(--text-muted); b { color: var(--danger); } }
}

.stat-row {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 20px;
}

.stat-card {
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 14px 20px;
  min-width: 100px;
  text-align: center;
  transition: var(--transition);

  .stat-num {
    font-size: 26px;
    font-weight: 800;
    color: var(--primary);
    line-height: 1.2;
  }
  .stat-label {
    font-size: 12px;
    color: var(--text-muted);
    margin-top: 4px;
  }

  &.clickable {
    cursor: pointer;
    &:hover { border-color: var(--primary); box-shadow: var(--shadow-sm); }
  }
  &.active {
    border-color: var(--primary);
    background: #eef2ff;
    .stat-num { color: var(--primary-dark); }
  }
}

.filter-bar {
  display: flex;
  align-items: center;
  gap: 10px;
  flex-wrap: wrap;
  margin-bottom: 16px;
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 14px 16px;
}

.list-wrap {
  display: flex;
  flex-direction: column;
  gap: 10px;
  min-height: 120px;
}

.wrong-card {
  background: #fff;
  border: 1px solid var(--border-color);
  border-radius: var(--radius-md);
  padding: 16px 20px;
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  transition: var(--transition);

  &:hover {
    border-color: var(--primary-light);
    box-shadow: var(--shadow-sm);
  }

  .card-left { flex: 1; min-width: 0; }

  .card-tags {
    display: flex;
    gap: 6px;
    flex-wrap: wrap;
    margin-bottom: 8px;
  }

  .card-title {
    font-size: 14px;
    font-weight: 600;
    line-height: 1.5;
    color: var(--text-primary);
    overflow: hidden;
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    margin-bottom: 10px;
  }

  .card-answers {
    display: flex;
    align-items: center;
    gap: 8px;
    font-size: 13px;
    flex-wrap: wrap;

    .ans { padding: 3px 10px; border-radius: 20px; font-weight: 500; }
    .wrong  { background: #fff0f0; color: var(--danger); }
    .correct { background: #f0fff4; color: var(--success); }
    .arr { color: var(--text-muted); font-size: 12px; }
  }

  .card-right {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 4px;
    flex-shrink: 0;
  }

  .card-meta {
    font-size: 12px;
    color: var(--text-secondary);
    &.muted { color: var(--text-muted); }
  }

  .card-actions {
    display: flex;
    gap: 4px;
    margin-top: 6px;
  }
}

.pagination {
  margin-top: 20px;
  justify-content: flex-end;
}
</style>
