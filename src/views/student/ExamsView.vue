<template>
  <div class="exams-page">
    <!-- 页头 -->
    <div class="page-hero">
      <div class="hero-content">
        <h1 class="hero-title">在线测试</h1>
        <p class="hero-sub">完成测试，检验你的学习成果</p>
      </div>
      <div class="hero-stat">
        <div class="stat-item">
          <span class="stat-num">{{ exams.length }}</span>
          <span class="stat-label">场测试</span>
        </div>
        <div class="stat-divider" />
        <div class="stat-item">
          <span class="stat-num">{{ doneCount }}</span>
          <span class="stat-label">已完成</span>
        </div>
      </div>
    </div>

    <!-- 筛选栏 -->
    <div class="filter-bar">
      <el-select
        v-model="filters.subject_id"
        placeholder="全部科目"
        clearable
        @change="fetchExams"
        class="filter-select"
      >
        <el-option
          v-for="subject in subjects"
          :key="subject.subject_id"
          :label="subject.subject_name"
          :value="subject.subject_id"
        />
      </el-select>

      <div class="status-tabs">
        <button
          v-for="tab in statusTabs"
          :key="tab.value"
          class="tab-btn"
          :class="{ active: activeTab === tab.value }"
          @click="activeTab = tab.value"
        >
          {{ tab.label }}
        </button>
      </div>
    </div>

    <!-- 试卷列表 -->
    <div v-loading="loading" class="exam-grid">
      <template v-if="filteredExams.length">
        <div
          v-for="exam in filteredExams"
          :key="exam.exam_id"
          class="exam-card"
          :class="getExamStatus(exam)"
        >
          <!-- 顶部色条 -->
          <div class="card-stripe" />

          <!-- 状态徽标 -->
          <div class="card-badge">
            <el-tag :type="getStatusType(exam)" size="small" effect="dark">
              {{ getStatusText(exam) }}
            </el-tag>
            <el-tag
              v-if="getParticipationStatus(exam)"
              type="success"
              size="small"
              effect="plain"
            >
              已作答
            </el-tag>
          </div>

          <!-- 主体 -->
          <div class="card-body">
            <div class="card-subject">{{ exam.subject_name }}</div>
            <h3 class="card-title">{{ exam.name }}</h3>

            <div class="card-meta">
              <span class="meta-pill">
                <el-icon><Clock /></el-icon>
                {{ exam.duration }} 分钟
              </span>
              <span class="meta-pill">
                <el-icon><DocumentCopy /></el-icon>
                {{ exam.score }} 分
              </span>
            </div>

            <div class="card-time">
              <div v-if="exam.open_start" class="time-row">
                <span class="time-label">开始</span>
                <span class="time-val">{{ formatExamTime(exam.open_start) }}</span>
              </div>
              <div v-if="exam.open_end" class="time-row">
                <span class="time-label">截止</span>
                <span class="time-val">{{ formatExamTime(exam.open_end) }}</span>
              </div>
            </div>

            <!-- 成绩展示 -->
            <div v-if="getParticipationStatus(exam)" class="card-score" :class="{ pending: isPendingGrading(exam) }">
              <template v-if="isPendingGrading(exam)">
                <span class="score-label">批改状态</span>
                <span class="score-val pending-text">待批改</span>
                <el-tag type="warning" size="small" effect="plain">待教师批改</el-tag>
              </template>
              <template v-else>
                <span class="score-label">我的成绩</span>
                <span class="score-val">
                  {{ getParticipationStatus(exam).score ?? getParticipationStatus(exam).objective_score }}
                  <small>/ {{ exam.score }} 分</small>
                </span>
              </template>
            </div>
          </div>

          <!-- 底部操作 -->
          <div class="card-footer">
            <el-button
              v-if="canTakeExam(exam)"
              type="primary"
              class="action-btn"
              @click="goToExam(exam.exam_id)"
            >
              开始答题 →
            </el-button>
            <el-button
              v-else-if="canRetakeExam(exam)"
              type="warning"
              class="action-btn"
              @click="goToExam(exam.exam_id)"
            >
              重新答题 →
            </el-button>
            <el-button v-else class="action-btn disabled-btn" disabled>
              {{ getButtonText(exam) }}
            </el-button>
          </div>
        </div>
      </template>

      <div v-else-if="!loading" class="empty-wrap">
        <el-empty description="暂无符合条件的测试" />
      </div>
    </div>

    <!-- 分页 -->
    <div v-if="total > pageSize" class="pagination-wrap">
      <el-pagination
        v-model:current-page="currentPage"
        v-model:page-size="pageSize"
        :page-sizes="[10, 20, 50]"
        :total="total"
        layout="total, sizes, prev, pager, next"
        background
        @change="fetchExams"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { Clock, DocumentCopy } from '@element-plus/icons-vue'
import { getExamList, getAnswerList } from '@/api/question'
import { getSubjectList } from '@/api/subject'
import { formatDateTime } from '@/utils'
import { getUserInfo } from '@/utils/auth'

const router = useRouter()
const userInfo = getUserInfo()

const loading = ref(false)
const exams = ref([])
const subjects = ref([])
const currentPage = ref(1)
const pageSize = ref(12)
const total = ref(0)
const participationMap = ref({})
const activeTab = ref('all')

const statusTabs = [
  { label: '全部', value: 'all' },
  { label: '进行中', value: 'ongoing' },
  { label: '未开放', value: 'not_started' },
  { label: '已结束', value: 'ended' },
]

const filters = reactive({ subject_id: null })

const doneCount = computed(() =>
  exams.value.filter(e => getParticipationStatus(e)).length
)

const filteredExams = computed(() => {
  if (activeTab.value === 'all') return exams.value
  return exams.value.filter(e => getExamStatus(e) === activeTab.value)
})

function subjectKey(id) {
  return id == null || id === '' ? '' : String(id)
}

function normalizeSubjectOption(row) {
  if (!row) return null
  const id = row.subject_id ?? row.id
  if (id == null || id === '') return null
  const name = String(row.subject_name ?? row.name ?? '').trim()
  return {
    subject_id: id,
    subject_name: name || `科目 #${id}`,
  }
}

/** 用试卷列表里带的 subject_name 补全下拉项（接口原始 list 常无名称，仅 id） */
function enrichSubjectsFromExams() {
  const map = new Map(subjects.value.map(s => [subjectKey(s.subject_id), { ...s }]))
  const needsRealName = (label, id) => {
    const n = String(label ?? '').trim()
    const k = subjectKey(id)
    return !n || n === k || n === `科目 #${k}`
  }
  for (const ex of exams.value) {
    const sid = ex.subject_id
    if (sid == null || sid === '') continue
    const k = subjectKey(sid)
    const name = String(ex.subject_name ?? '').trim()
    const cur = map.get(k)
    if (cur) {
      if (name && needsRealName(cur.subject_name, sid)) {
        map.set(k, { ...cur, subject_name: name })
      }
    } else if (name) {
      map.set(k, { subject_id: sid, subject_name: name })
    }
  }
  subjects.value = Array.from(map.values()).sort((a, b) =>
    String(a.subject_name).localeCompare(String(b.subject_name), 'zh-CN')
  )
}

async function fetchSubjects() {
  try {
    const res = await getSubjectList({ limit: 500 })
    subjects.value = (res.data || []).map(normalizeSubjectOption).filter(Boolean)
  } catch (e) {
    console.error('获取科目列表失败:', e)
  }
}

async function fetchExams() {
  loading.value = true
  try {
    const params = {
      page: currentPage.value,
      limit: pageSize.value,
      status: '启用',
      ...filters,
    }
    const res = await getExamList(params)
    exams.value = res.data || res.result?.list || []
    total.value = res.total || res.result?.count || 0

    enrichSubjectsFromExams()

    if (userInfo?.user_id && exams.value.length) {
      try {
        const answerRes = await getAnswerList({ user_id: userInfo.user_id, limit: 500 })
        const answerList = answerRes.data || answerRes.result?.list || []
        const map = {}
        answerList.forEach(a => {
          const key = a.exam_id
          if (!map[key] || a.subject_user_answer_id > map[key].subject_user_answer_id) map[key] = a
        })
        participationMap.value = map
      } catch (e) {
        console.warn('获取答卷记录失败', e)
      }
    }
  } catch (e) {
    console.error('获取试卷列表失败:', e)
  } finally {
    loading.value = false
  }
}

function parseExamTime(value) {
  if (!value && value !== 0) return null

  if (value instanceof Date) {
    return Number.isNaN(value.getTime()) ? null : value
  }

  if (typeof value === 'number') {
    const time = String(Math.trunc(value)).length === 10 ? value * 1000 : value
    const date = new Date(time)
    return Number.isNaN(date.getTime()) ? null : date
  }

  const raw = String(value).trim()
  if (!raw) return null

  if (/^\d+$/.test(raw)) {
    const num = Number(raw)
    const time = raw.length === 10 ? num * 1000 : num
    const date = new Date(time)
    return Number.isNaN(date.getTime()) ? null : date
  }

  const normalized = raw.includes('T') ? raw : raw.replace(/-/g, '/')
  const date = new Date(normalized)
  return Number.isNaN(date.getTime()) ? null : date
}

function formatExamTime(value) {
  const date = parseExamTime(value)
  return date ? formatDateTime(date) : '-'
}

function getExamStatus(exam) {
  const now = new Date()
  const s = parseExamTime(exam.open_start)
  const e = parseExamTime(exam.open_end)
  if (!s || !e) return 'unknown'
  if (now < s) return 'not_started'
  if (now > e) return 'ended'
  return 'ongoing'
}

function getStatusType(exam) {
  return { not_started: 'info', ongoing: 'success', ended: 'warning', unknown: 'info' }[getExamStatus(exam)] || 'info'
}

function getStatusText(exam) {
  return { not_started: '未开放', ongoing: '进行中', ended: '已结束', unknown: '未知' }[getExamStatus(exam)] || '未知'
}

function getParticipationStatus(exam) {
  return participationMap.value[exam.exam_id] || null
}

function isPendingGrading(exam) {
  const participation = getParticipationStatus(exam)
  return !!participation && Number(participation.score_state) === 0
}

function canTakeExam(exam) {
  return getExamStatus(exam) === 'ongoing' && !getParticipationStatus(exam)
}

function canRetakeExam(exam) {
  return getExamStatus(exam) === 'ongoing' && getParticipationStatus(exam) && !isPendingGrading(exam) && exam.reuse_state === '启用'
}

function getButtonText(exam) {
  const s = getExamStatus(exam)
  if (s === 'not_started') return '未开放'
  if (s === 'ended') return '已结束'
  if (isPendingGrading(exam)) return '待教师批改'
  if (getParticipationStatus(exam) && exam.reuse_state !== '启用') return '已参加'
  return '无法答题'
}

function goToExam(examId) {
  router.push(`/student/exam/${examId}`)
}

onMounted(async () => {
  await fetchSubjects()
  await fetchExams()
})
</script>

<style scoped lang="scss">
.exams-page {
  padding: 0 0 40px;
  min-height: 100%;
  background: #f4f6fb;
}

// ── 页头 Hero ──
.page-hero {
  background: linear-gradient(135deg, #0f3460 0%, #16213e 60%, #1a1a2e 100%);
  padding: 36px 32px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 28px;

  .hero-content {
    .hero-title {
      margin: 0 0 6px;
      font-size: 28px;
      font-weight: 800;
      color: #fff;
      letter-spacing: 1px;
    }
    .hero-sub {
      margin: 0;
      font-size: 14px;
      color: rgba(255,255,255,0.55);
    }
  }

  .hero-stat {
    display: flex;
    align-items: center;
    gap: 24px;
    background: rgba(255,255,255,0.08);
    border: 1px solid rgba(255,255,255,0.12);
    border-radius: 12px;
    padding: 16px 28px;

    .stat-item {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 2px;
      .stat-num {
        font-size: 28px;
        font-weight: 800;
        color: #fff;
        line-height: 1;
      }
      .stat-label {
        font-size: 12px;
        color: rgba(255,255,255,0.5);
      }
    }

    .stat-divider {
      width: 1px;
      height: 36px;
      background: rgba(255,255,255,0.15);
    }
  }
}

// ── 筛选栏 ──
.filter-bar {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 0 32px 20px;
  flex-wrap: wrap;

  .filter-select {
    width: 160px;
  }

  .status-tabs {
    display: flex;
    gap: 6px;
    background: #fff;
    border-radius: 8px;
    padding: 4px;
    border: 1px solid #e4e7ed;

    .tab-btn {
      padding: 5px 16px;
      border-radius: 6px;
      border: none;
      background: transparent;
      font-size: 13px;
      color: #666;
      cursor: pointer;
      transition: all 0.2s;
      font-weight: 500;

      &:hover { color: #409eff; background: #ecf5ff; }
      &.active {
        background: #409eff;
        color: #fff;
        box-shadow: 0 2px 8px rgba(64,158,255,0.35);
      }
    }
  }
}

// ── 试卷网格 ──
.exam-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
  gap: 20px;
  padding: 0 32px;
}

// ── 试卷卡片 ──
.exam-card {
  background: #fff;
  border-radius: 14px;
  overflow: hidden;
  display: flex;
  flex-direction: column;
  box-shadow: 0 2px 12px rgba(0,0,0,0.06);
  border: 1px solid #eef0f5;
  transition: transform 0.22s ease, box-shadow 0.22s ease;

  &:hover {
    transform: translateY(-4px);
    box-shadow: 0 8px 28px rgba(0,0,0,0.12);
  }

  // 顶部色条根据状态变色
  .card-stripe {
    height: 4px;
    background: #dde0e8;
  }
  &.ongoing .card-stripe { background: linear-gradient(90deg, #67c23a, #95d475); }
  &.not_started .card-stripe { background: linear-gradient(90deg, #909399, #b1b3b8); }
  &.ended .card-stripe { background: linear-gradient(90deg, #e6a23c, #f0c070); }

  .card-badge {
    display: flex;
    gap: 6px;
    padding: 12px 16px 0;
  }

  .card-body {
    flex: 1;
    padding: 12px 16px 16px;

    .card-subject {
      font-size: 12px;
      color: #909399;
      margin-bottom: 4px;
      font-weight: 500;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .card-title {
      margin: 0 0 14px;
      font-size: 17px;
      font-weight: 700;
      color: #1a1a2e;
      line-height: 1.4;
      word-break: break-word;
    }

    .card-meta {
      display: flex;
      gap: 10px;
      margin-bottom: 14px;
      flex-wrap: wrap;

      .meta-pill {
        display: inline-flex;
        align-items: center;
        gap: 4px;
        background: #f4f6fb;
        border-radius: 20px;
        padding: 4px 12px;
        font-size: 12px;
        color: #555;
        font-weight: 500;

        :deep(.el-icon) { font-size: 13px; color: #409eff; }
      }
    }

    .card-time {
      display: flex;
      flex-direction: column;
      gap: 4px;
      margin-bottom: 12px;

      .time-row {
        display: flex;
        gap: 8px;
        align-items: center;
        font-size: 12px;

        .time-label {
          color: #909399;
          min-width: 28px;
          font-weight: 500;
        }
        .time-val {
          color: #555;
        }
      }
    }

    .card-score {
      display: flex;
      align-items: center;
      gap: 10px;
      background: linear-gradient(90deg, #f0fdf4, #dcfce7);
      border-radius: 8px;
      padding: 8px 14px;
      margin-top: 4px;

      &.pending {
        background: linear-gradient(90deg, #fff7ed, #ffedd5);
      }

      .score-label {
        font-size: 12px;
        color: #16a34a;
        font-weight: 500;
      }
      .score-val {
        font-size: 20px;
        font-weight: 800;
        color: #15803d;
        margin-left: auto;
        small {
          font-size: 12px;
          font-weight: 400;
          color: #6b7280;
          margin-left: 2px;
        }

        &.pending-text {
          font-size: 16px;
          color: #d97706;
        }
      }
    }
  }

  .card-footer {
    padding: 12px 16px;
    border-top: 1px solid #f0f2f7;
    background: #fafbfd;

    .action-btn {
      width: 100%;
      font-weight: 600;
      letter-spacing: 0.5px;
      border-radius: 8px;
    }
    .disabled-btn {
      width: 100%;
      border-radius: 8px;
    }
  }
}

// ── 空状态 ──
.empty-wrap {
  grid-column: 1 / -1;
  padding: 60px 0;
}

// ── 分页 ──
.pagination-wrap {
  display: flex;
  justify-content: flex-end;
  padding: 24px 32px 0;
}
</style>