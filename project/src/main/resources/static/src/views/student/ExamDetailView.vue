<template>
  <div class="exam-detail-root">
    <!-- 加载中 -->
    <div v-if="pageLoading" class="page-loading">
      <el-icon class="loading-spin"><Loading /></el-icon>
      <p>试卷加载中…</p>
    </div>

    <!-- 已提交结果页 -->
    <div v-else-if="submitted" class="result-page">
      <div class="result-card">
        <el-icon class="result-icon"><CircleCheckFilled /></el-icon>
        <h2>提交成功</h2>
        <div class="result-scores">
          <div class="score-item">
            <span class="score-label">客观题得分</span>
            <span class="score-value">{{ submitResult.objective_score }} 分</span>
          </div>
          <div v-if="submitResult.has_subjective" class="score-item">
            <span class="score-label">主观题</span>
            <span class="score-value pending">待教师批改</span>
          </div>
          <div v-else class="score-item">
            <span class="score-label">总分</span>
            <span class="score-value highlight">{{ submitResult.objective_score }} 分</span>
          </div>
        </div>
        <p v-if="submitResult.has_subjective" class="result-tip">
          本试卷含有主观题，教师批改后将显示完整成绩
        </p>
        <div class="result-actions">
          <el-button type="primary" @click="router.push('/student/exams')">返回试卷列表</el-button>
          <el-button @click="router.push('/student/scores')">查看我的成绩</el-button>
        </div>
      </div>
    </div>

    <!-- 答题主界面 -->
    <div v-else class="exam-layout">
      <!-- 顶部工具栏 -->
      <div class="exam-topbar">
        <div class="topbar-left">
          <h2 class="exam-title">{{ exam.name || exam.exam_name }}</h2>
          <el-tag size="small" type="info">{{ exam.subject_name }}</el-tag>
        </div>
        <div class="topbar-center">
          <div class="timer" :class="{ warning: timeLeft <= 300, danger: timeLeft <= 60 }">
            <el-icon><AlarmClock /></el-icon>
            <span>{{ formattedTime }}</span>
          </div>
        </div>
        <div class="topbar-right">
          <span class="progress-text">已答 {{ answeredCount }} / {{ questions.length }}</span>
          <el-button type="danger" plain @click="handleSubmit">提交答卷</el-button>
        </div>
      </div>

      <div class="exam-body">
        <!-- 左侧题目区域 -->
        <div class="question-area" ref="questionAreaRef">
          <div
            v-for="(q, idx) in questions"
            :key="q.subject_exam_question_id"
            :id="`q-${idx}`"
            class="question-block"
          >
            <div class="question-header">
              <span class="q-index">第 {{ idx + 1 }} 题</span>
              <el-tag size="small" :type="typeTagColor(q.type)" class="q-type-tag">
                {{ q.type }}
              </el-tag>
              <span class="q-score">{{ q.score }} 分</span>
            </div>
            <div class="question-stem">{{ q.title }}</div>

            <!-- 单选题 -->
            <el-radio-group
              v-if="q.type === '单选题'"
              v-model="answers[idx]"
              class="options-group"
            >
              <el-radio
                v-for="(opt, oidx) in parseOptions(q.question_item)"
                :key="oidx"
                :label="opt.key"
                class="option-radio"
              >
                {{ opt.label }}
              </el-radio>
            </el-radio-group>

            <!-- 多选题 -->
            <el-checkbox-group
              v-else-if="q.type === '多选题'"
              v-model="answers[idx]"
              class="options-group"
            >
              <el-checkbox
                v-for="(opt, oidx) in parseOptions(q.question_item)"
                :key="oidx"
                :label="opt.key"
                class="option-checkbox"
              >
                {{ opt.label }}
              </el-checkbox>
            </el-checkbox-group>

            <!-- 判断题 -->
            <el-radio-group
              v-else-if="q.type === '判断题'"
              v-model="answers[idx]"
              class="options-group"
            >
              <el-radio label="A" class="option-radio">✓ 是</el-radio>
              <el-radio label="B" class="option-radio">✗ 否</el-radio>
            </el-radio-group>

            <!-- 填空题/主观题 -->
            <el-input
              v-else-if="q.type === '填空题' || q.type === '主观题'"
              v-model="answers[idx]"
              type="textarea"
              :rows="q.type === '主观题' ? 5 : 2"
              placeholder="请输入你的答案…"
              class="subjective-input"
            />
          </div>

          <!-- 最后一题下方的提交按钮 -->
          <div class="bottom-submit">
            <el-button type="danger" size="large" @click="handleSubmit">
              提交答卷（已答 {{ answeredCount }} / {{ questions.length }} 题）
            </el-button>
          </div>
        </div>

        <!-- 右侧导航面板 -->
        <div class="nav-panel">
          <div class="nav-header">题目导航</div>
          <div class="nav-legend">
            <span class="legend-item answered"><i></i>已答</span>
            <span class="legend-item unanswered"><i></i>未答</span>
            <span class="legend-item current"><i></i>当前</span>
          </div>
          <div class="nav-grid">
            <button
              v-for="(q, idx) in questions"
              :key="idx"
              class="nav-btn"
              :class="{ answered: isAnswered(idx), current: currentQuestionIdx === idx }"
              @click="scrollToQuestion(idx)"
            >
              {{ idx + 1 }}
            </button>
          </div>
          <div class="nav-footer">
            <el-progress
              :percentage="questions.length ? Math.round(answeredCount / questions.length * 100) : 0"
              :stroke-width="8"
              :format="() => `${answeredCount}/${questions.length}`"
            />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted, onBeforeUnmount, nextTick } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Loading, CircleCheckFilled, AlarmClock } from '@element-plus/icons-vue'
import { getExamObj, getExamQuestionList, addUserAnswer } from '@/api/question'
import { addWrong } from '@/api/wrong'
import { getStudentUserById, getStudentList } from '@/api/user'
import { useUserStore } from '@/stores/user'
import { getLoginState } from '@/api/auth'
import { getUserInfo } from '@/utils/auth'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const examId = Number(route.params.id)

const pageLoading = ref(true)
const submitted = ref(false)
const exam = ref({})
const questions = ref([])
const answers = ref([])
const timeLeft = ref(0)
const submitResult = ref({ objective_score: 0, has_subjective: false })
const currentQuestionIdx = ref(0)
const questionAreaRef = ref(null)
let timerHandle = null

const formattedTime = computed(() => {
  const h = Math.floor(timeLeft.value / 3600)
  const m = Math.floor((timeLeft.value % 3600) / 60)
  const s = timeLeft.value % 60
  if (h > 0) return String(h).padStart(2,'0')+':'+String(m).padStart(2,'0')+':'+String(s).padStart(2,'0')
  return String(m).padStart(2,'0')+':'+String(s).padStart(2,'0')
})

const answeredCount = computed(() => answers.value.filter((_, i) => isAnswered(i)).length)

onMounted(async () => {
  await loadExam()
  pageLoading.value = false
  startTimer()
  nextTick(() => { questionAreaRef.value?.addEventListener('scroll', onAreaScroll) })
})

onBeforeUnmount(() => {
  clearTimer()
  questionAreaRef.value?.removeEventListener('scroll', onAreaScroll)
})

async function loadExam() {
  try {
    const examRes = await getExamObj({ exam_id: examId })
    exam.value = examRes.data || examRes.result?.obj || examRes.result || examRes
    const qRes = await getExamQuestionList({ exam_id: examId, limit: 200 })
    const rawList = qRes.data || qRes.result?.list || []
    questions.value = rawList.sort((a, b) => (a.question_order || 0) - (b.question_order || 0))
    answers.value = questions.value.map(q => (q.type === '多选题' ? [] : ''))
    // duration 字段（分钟），后端字段名为 duration
    timeLeft.value = (exam.value.duration || exam.value.exam_duration || 60) * 60
  } catch (err) {
    ElMessage.error('试卷加载失败，请返回重试')
    console.error(err)
  }
}

function startTimer() {
  timerHandle = setInterval(() => {
    if (timeLeft.value <= 0) { clearTimer(); ElMessage.warning('考试时间到，系统自动提交'); doSubmit() }
    else { timeLeft.value-- }
  }, 1000)
}

function clearTimer() {
  if (timerHandle) { clearInterval(timerHandle); timerHandle = null }
}

function scrollToQuestion(idx) {
  currentQuestionIdx.value = idx
  document.getElementById('q-' + idx)?.scrollIntoView({ behavior: 'smooth', block: 'start' })
}

function onAreaScroll() {
  const area = questionAreaRef.value
  if (!area) return
  for (let i = questions.value.length - 1; i >= 0; i--) {
    const el = document.getElementById('q-' + i)
    if (el && el.offsetTop - area.scrollTop <= 80) { currentQuestionIdx.value = i; break }
  }
}

function isAnswered(idx) {
  const a = answers.value[idx]
  if (Array.isArray(a)) return a.length > 0
  return a !== '' && a !== null && a !== undefined
}

async function handleSubmit() {
  const unanswered = questions.value.length - answeredCount.value
  const msg = unanswered > 0 ? `还有 ${unanswered} 道题未作答，确认提交？` : '确认提交答卷吗？'
  try {
    await ElMessageBox.confirm(msg, '提交确认', {
      confirmButtonText: '确认提交',
      cancelButtonText: '继续答题',
      type: 'warning',
    })
    clearTimer()
    await doSubmit()
  } catch { /* 用户取消 */ }
}

async function doSubmit() {
  const userInfo = getUserInfo()
  let userId = userInfo?.user_id ?? userInfo?.userId ?? userStore.userId ?? null
  if (!userId) {
    try {
      const stateRes = await getLoginState()
      const stateObj = stateRes?.result?.obj || stateRes?.data || stateRes
      userId = stateObj?.user_id ?? stateObj?.userId ?? null
    } catch (e) {
      console.warn('查询登录态 user_id 失败', e)
    }
  }
  let studentId = userInfo?.student_users_id ?? userInfo?.student_id ?? userInfo?.studentId ?? null
  if (!studentId && userId) {
    try {
      const stuRes = await getStudentUserById(userId)
      const stuObj = stuRes?.student_user || stuRes?.result?.obj || stuRes?.data || stuRes || null
      studentId = stuObj?.student_users_id ?? stuObj?.student_id ?? stuObj?.id ?? null

      if (!studentId) {
        const listRes = await getStudentList({ user_id: userId, page: 1, limit: 1 })
        const first = listRes?.result?.list?.[0] || listRes?.data?.[0] || null
        studentId = first?.student_users_id ?? first?.student_id ?? first?.id ?? null
      }
    } catch (e) {
      console.warn('查询 student_users_id 失败', e)
    }
  }
  let objectiveScore = 0
  let hasSubjective = false
  const answerDetails = []
  const wrongItems = []

  questions.value.forEach((q, idx) => {
    const userAns = answers.value[idx]
    const qType = q.type
    if (qType === '主观题') {
      hasSubjective = true
      answerDetails.push({
        exam_question_id: q.exam_question_id,
        question_type: qType,
        user_answer: userAns || '',
        correct_answer: q.answer || '',
        score: 0, full_score: q.score, is_correct: null,
      })
    } else {
      const correctAns = normalizeAnswer(q.answer, qType)
      let userAnsStr = ''
      let isCorrect = false
      if (qType === '多选题') {
        const userSorted = (Array.isArray(userAns) ? userAns.map(v => normalizeAnswer(v, qType)).filter(Boolean).sort() : []).join('|')
        const correctSorted = correctAns.split('|').map(s => s.trim()).filter(Boolean).sort().join('|')
        userAnsStr = userSorted
        isCorrect = userSorted !== '' && userSorted === correctSorted
      } else {
        userAnsStr = normalizeAnswer(typeof userAns === 'string' ? userAns : '', qType)
        isCorrect = userAnsStr !== '' && userAnsStr === correctAns
      }
      const score = isCorrect ? (q.score || 0) : 0
      objectiveScore += score
      answerDetails.push({
        exam_question_id: q.exam_question_id,
        question_type: qType, user_answer: userAnsStr,
        correct_answer: correctAns, score,
        full_score: q.score, is_correct: isCorrect,
      })
      if (userAnsStr !== '' && !isCorrect) wrongItems.push({ q, userAnsStr, correctAns })
    }
  })

  try {
    await addUserAnswer({
      exam_id: examId, user_id: userId,
      objective_score: objectiveScore, subjective_score: 0,
      score: hasSubjective ? null : objectiveScore,
      score_state: hasSubjective ? 0 : 1,
      answers: JSON.stringify(answers.value),
      score_detail: JSON.stringify(answerDetails),
      nickname: userInfo?.nickname || userInfo?.username || userStore.nickname || '',
    })
  } catch (err) {
    ElMessage.error('提交失败，请重试')
    console.error(err)
    startTimer()
    return
  }

  console.info('[submit] userId =', userId)
  console.info('[submit] studentId =', studentId)
  console.info('[submit] wrongItems.length =', wrongItems.length)

  if (!studentId) {
    console.error('未获取到学生ID，错题记录未保存')
  } else for (const { q, userAnsStr, correctAns } of wrongItems) {
    try {
      await addWrong({
        student_id: studentId, exam_id: examId,
        subject_name: q.subject_name || exam.value?.subject_name || '',
        exam_question_id: q.exam_question_id,
        question_name: q.title, question_type: q.type,
        question_item: q.question_item, question_answer: correctAns,
        answers: userAnsStr, question_score: q.score,
        score_detail: JSON.stringify({
          user_answer: userAnsStr,
          correct_answer: correctAns,
          is_correct: false,
          score: 0,
          full_score: q.score,
        }),
        nickname: userInfo?.nickname || userInfo?.username || userStore.nickname || '',
      })
    } catch (e) { console.warn('错题记录写入失败', e) }
  }

  submitResult.value = { objective_score: objectiveScore, has_subjective: hasSubjective }
  submitted.value = true
}

// question_item 是换行符分隔的选项字符串，如 "A. xxx\nB. xxx"
function parseOptions(raw) {
  if (!raw) return []
  let obj = null
  if (typeof raw === 'object') {
    obj = raw
  } else {
    try {
      obj = JSON.parse(raw)
    } catch {
      obj = null
    }
  }

  if (obj && typeof obj === 'object' && !Array.isArray(obj)) {
    return Object.entries(obj).map(([key, val]) => ({
      key: String(key).trim().toUpperCase(),
      label: `${String(key).trim().toUpperCase()}. ${String(val ?? '').trim()}`,
    }))
  }

  return String(raw)
    .split(/\r?\n|\\n/)
    .map(s => s.trim())
    .filter(Boolean)
    .map((line, idx) => {
      const matched = line.match(/^([A-Za-z])[\.、:]?\s*(.*)$/)
      if (matched) {
        const key = matched[1].toUpperCase()
        const text = matched[2].trim()
        return { key, label: `${key}. ${text}` }
      }
      const key = String.fromCharCode(65 + idx)
      return { key, label: `${key}. ${line}` }
    })
}

function normalizeAnswer(ans, qType) {
  const raw = String(ans ?? '').trim()
  if (!raw) return ''

  if (qType === '单选题' || qType === '判断题') {
    const m = raw.match(/[A-Za-z]/)
    return m ? m[0].toUpperCase() : raw
  }

  if (qType === '多选题') {
    return raw
      .split('|')
      .map(s => s.trim())
      .filter(Boolean)
      .map(s => {
        const m = s.match(/[A-Za-z]/)
        return m ? m[0].toUpperCase() : s
      })
      .join('|')
  }

  return raw
}

function typeLabel(type) {
  return type || '未知'
}

function typeTagColor(type) {
  const map = { '单选题': 'primary', '多选题': 'warning', '判断题': 'success', '填空题': 'info', '主观题': 'info' }
  return map[type] || 'info'
}
</script>

<style scoped lang="scss">
.exam-detail-root {
  height: 100vh;
  display: flex;
  flex-direction: column;
  background: #f0f2f5;
  font-family: 'PingFang SC', 'Microsoft YaHei', sans-serif;
  overflow: hidden;
}

// ── 加载中 ──────────────────────────────────
.page-loading {
  flex: 1;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  gap: 16px;
  color: #666;
  font-size: 15px;
  .loading-spin { font-size: 40px; color: #409eff; animation: spin 1s linear infinite; }
}
@keyframes spin { from { transform: rotate(0deg); } to { transform: rotate(360deg); } }

// ── 结果页 ──────────────────────────────────
.result-page {
  flex: 1;
  display: flex;
  align-items: center;
  justify-content: center;
  .result-card {
    background: #fff;
    border-radius: 16px;
    padding: 48px 64px;
    text-align: center;
    box-shadow: 0 8px 32px rgba(0,0,0,0.10);
    min-width: 380px;
    .result-icon {
      font-size: 64px;
      color: #67c23a;
      margin-bottom: 16px;
    }
    h2 { margin: 0 0 24px; font-size: 24px; color: #222; }
    .result-scores {
      display: flex;
      gap: 32px;
      justify-content: center;
      margin-bottom: 20px;
      .score-item {
        display: flex;
        flex-direction: column;
        align-items: center;
        gap: 6px;
        .score-label { font-size: 13px; color: #999; }
        .score-value { font-size: 28px; font-weight: 700; color: #333; }
        .score-value.pending { font-size: 18px; color: #e6a23c; font-weight: 600; }
        .score-value.highlight { color: #409eff; }
      }
    }
    .result-tip { color: #999; font-size: 13px; margin-bottom: 28px; }
    .result-actions { display: flex; gap: 12px; justify-content: center; }
  }
}

// ── 答题布局 ──────────────────────────────────
.exam-layout {
  flex: 1;
  display: flex;
  flex-direction: column;
  overflow: hidden;
}

.exam-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 0 24px;
  height: 60px;
  background: #fff;
  border-bottom: 1px solid #e8eaed;
  box-shadow: 0 2px 8px rgba(0,0,0,0.06);
  flex-shrink: 0;
  z-index: 10;

  .topbar-left {
    display: flex;
    align-items: center;
    gap: 10px;
    .exam-title { margin: 0; font-size: 17px; font-weight: 600; color: #222; max-width: 340px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
  }

  .topbar-center {
    .timer {
      display: flex;
      align-items: center;
      gap: 6px;
      font-size: 22px;
      font-weight: 700;
      color: #409eff;
      font-variant-numeric: tabular-nums;
      transition: color 0.3s;
      &.warning { color: #e6a23c; }
      &.danger { color: #f56c6c; animation: pulse 0.8s ease-in-out infinite; }
      .el-icon { font-size: 20px; }
    }
  }

  .topbar-right {
    display: flex;
    align-items: center;
    gap: 16px;
    .progress-text { font-size: 14px; color: #666; }
  }
}

@keyframes pulse {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.5; }
}

.exam-body {
  flex: 1;
  display: flex;
  overflow: hidden;
}

// ── 题目区域 ──────────────────────────────────
.question-area {
  flex: 1;
  overflow-y: auto;
  padding: 24px;
  display: flex;
  flex-direction: column;
  gap: 20px;

  .question-block {
    background: #fff;
    border-radius: 10px;
    padding: 24px 28px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.06);
    scroll-margin-top: 20px;

    .question-header {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 14px;
      .q-index { font-size: 13px; font-weight: 600; color: #409eff; }

      .q-score { margin-left: auto; font-size: 13px; color: #999; }
    }

    .question-stem {
      font-size: 15px;
      color: #222;
      line-height: 1.7;
      margin-bottom: 18px;
      font-weight: 500;
    }

    .options-group {
      display: flex;
      flex-direction: column;
      gap: 8px;
      width: 100%;

      :deep(.el-radio),
      :deep(.el-checkbox) {
        width: 100%;
        height: auto;
        margin-right: 0;
        padding: 10px 16px;
        border: 1.5px solid #e4e7ed;
        border-radius: 8px;
        transition: all 0.2s;
        box-sizing: border-box;
        display: flex;
        align-items: flex-start;

        .el-radio__label,
        .el-checkbox__label {
          white-space: normal;
          word-break: break-word;
          line-height: 1.6;
          font-size: 14px;
          color: #333;
        }

        &:hover {
          border-color: #409eff;
          background: #ecf5ff;
        }
      }

      :deep(.el-radio.is-checked),
      :deep(.el-checkbox.is-checked) {
        border-color: #409eff;
        background: #ecf5ff;
      }
    }

    .subjective-input {
      :deep(.el-textarea__inner) {
        border-radius: 8px;
        font-size: 14px;
        line-height: 1.6;
      }
    }
  }
}

.bottom-submit {
  display: flex;
  justify-content: center;
  padding: 32px 0 16px;

  .el-button {
    min-width: 240px;
    font-size: 15px;
    font-weight: 600;
    border-radius: 8px;
  }
}

// ── 导航面板 ──────────────────────────────────
.nav-panel {
  width: 220px;
  flex-shrink: 0;
  background: #fff;
  border-left: 1px solid #e8eaed;
  display: flex;
  flex-direction: column;
  padding: 16px;
  overflow-y: auto;

  .nav-header {
    font-size: 14px;
    font-weight: 600;
    color: #333;
    margin-bottom: 12px;
    padding-bottom: 10px;
    border-bottom: 1px solid #f0f2f5;
  }

  .nav-legend {
    display: flex;
    gap: 10px;
    margin-bottom: 14px;
    .legend-item {
      display: flex;
      align-items: center;
      gap: 4px;
      font-size: 11px;
      color: #888;
      i {
        display: inline-block;
        width: 12px; height: 12px;
        border-radius: 3px;
        background: #e4e7ed;
        border: 1px solid #ddd;
      }
      &.answered i { background: #67c23a; border-color: #67c23a; }
      &.current i { background: #409eff; border-color: #409eff; }
    }
  }

  .nav-grid {
    display: grid;
    grid-template-columns: repeat(5, 1fr);
    gap: 6px;
    margin-bottom: 16px;

    .nav-btn {
      width: 100%;
      aspect-ratio: 1;
      border: 1px solid #dcdfe6;
      border-radius: 6px;
      background: #f5f7fa;
      color: #666;
      font-size: 12px;
      font-weight: 500;
      cursor: pointer;
      transition: all 0.2s;
      &:hover { border-color: #409eff; color: #409eff; background: #ecf5ff; }
      &.answered { background: #67c23a; border-color: #67c23a; color: #fff; }
      &.current { background: #409eff; border-color: #409eff; color: #fff; box-shadow: 0 2px 6px rgba(64,158,255,0.4); }
    }
  }

  .nav-footer {
    margin-top: auto;
    padding-top: 12px;
    border-top: 1px solid #f0f2f5;
  }
}
</style>
