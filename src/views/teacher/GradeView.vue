<template>
  <div class="grade-page">
    <div class="hero-panel">
      <div class="hero-main">
        <el-button class="back-btn" @click="goBack">返回答卷列表</el-button>
        <p class="eyebrow">Exam Review Workspace</p>
        <h1>答卷批改</h1>
        <p class="hero-desc">集中查看学生作答、客观题结果与主观题评分，完成后可直接保存本次批改结果。</p>
      </div>
      <div class="hero-side">
        <div class="hero-stat">
          <span>学生</span>
          <strong>{{ answer?.user_name || '未命名学生' }}</strong>
        </div>
        <div class="hero-stat">
          <span>客观题得分</span>
          <strong>{{ answer?.objective_score ?? 0 }}</strong>
        </div>
        <div class="hero-stat accent">
          <span>当前总分预估</span>
          <strong>{{ totalPreview }}</strong>
        </div>
      </div>
    </div>

    <div class="meta-grid">
      <div class="meta-card">
        <span class="meta-label">提交时间</span>
        <strong>{{ answer?.create_time || '--' }}</strong>
      </div>
      <div class="meta-card">
        <span class="meta-label">题目总数</span>
        <strong>{{ questions.length }}</strong>
      </div>
      <div class="meta-card">
        <span class="meta-label">主观题数</span>
        <strong>{{ subjectiveQuestions.length }}</strong>
      </div>
      <div class="meta-card">
        <span class="meta-label">评分状态</span>
        <el-tag :type="answer?.score_state === 1 ? 'success' : 'warning'" effect="light">
          {{ answer?.score_state === 1 ? '已评分' : '待批改' }}
        </el-tag>
      </div>
    </div>

    <div class="question-stack">
      <div v-for="(question, index) in questions" :key="index" class="question-card">
        <div class="question-topbar">
          <div class="question-index-wrap">
            <span class="question-index">{{ index + 1 }}</span>
            <div>
              <div class="question-type">{{ getQuestionTypeName(question.question_type) }}</div>
              <div class="question-score">本题 {{ question.question_score }} 分</div>
            </div>
          </div>
          <el-tag
            v-if="['1', '2', '3'].includes(String(question.question_type))"
            :type="isCorrect(question) ? 'success' : 'danger'"
            effect="light"
          >
            {{ isCorrect(question) ? '客观题正确' : '客观题错误' }}
          </el-tag>
          <el-tag v-else type="info" effect="light">主观题待评分</el-tag>
        </div>

        <div class="question-title">{{ question.question_title }}</div>

        <div v-if="['1', '2', '3'].includes(String(question.question_type))" class="options-panel">
          <div v-for="(value, key) in parsedItems(question.question_item)" :key="key" class="option-row">
            <span class="option-key">{{ key }}</span>
            <span class="option-value">{{ value }}</span>
          </div>
        </div>

        <div class="answer-compare">
          <div class="answer-box student-answer">
            <span class="answer-label">学生答案</span>
            <div class="answer-content">{{ getStudentAnswer(question) }}</div>
          </div>
          <div class="answer-box correct-answer">
            <span class="answer-label">正确答案</span>
            <div class="answer-content">{{ question.question_answer || '暂无答案' }}</div>
          </div>
        </div>

        <div v-if="question.question_type === '4'" class="grade-panel">
          <div class="grade-panel-title">主观题评分</div>
          <div class="grade-input-row">
            <el-input-number
              v-model="gradeData[question.exam_question_database_id]"
              :min="0"
              :max="question.question_score"
              :step="0.5"
            />
            <span class="score-hint">满分 {{ question.question_score }} 分</span>
          </div>
        </div>

        <div v-if="question.question_analysis" class="analysis-panel">
          <div class="analysis-title">题目解析</div>
          <div class="analysis-content">{{ question.question_analysis }}</div>
        </div>
      </div>
    </div>

    <div class="comment-card">
      <div class="comment-head">
        <h3>总体评语</h3>
        <p>在保存前给出对本次答卷的整体评价与建议。</p>
      </div>
      <el-input
        v-model="formData.comment_desc"
        type="textarea"
        rows="5"
        placeholder="请输入总体评语"
      />
    </div>

    <div class="action-bar">
      <div class="action-summary">
        <span>客观题 {{ answer?.objective_score ?? 0 }} 分</span>
        <span>主观题 {{ subjectiveScore }} 分</span>
        <strong>总分 {{ totalPreview }} 分</strong>
      </div>
      <div class="action-buttons">
        <el-button @click="goBack">取消</el-button>
        <el-button type="primary" @click="handleSave">保存评分</el-button>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getAnswerObj, setAnswer, getExamQuestionList } from '@/api/question'

const router = useRouter()
const route = useRoute()

const examId = route.params.id
const answerId = route.params.answerId
const answer = ref(null)
const questions = ref([])
const gradeData = reactive({})

const formData = reactive({
  comment_desc: '',
})

const questionTypeMap = {
  '1': '单选题',
  '2': '多选题',
  '3': '判断题',
  '4': '简答题',
  '5': '填空题',
}

const subjectiveQuestions = computed(() => questions.value.filter(q => String(q.question_type) === '4'))
const subjectiveScore = computed(() => subjectiveQuestions.value.reduce((sum, q) => sum + Number(gradeData[q.exam_question_database_id] || 0), 0))
const totalPreview = computed(() => Number(answer.value?.objective_score || 0) + subjectiveScore.value)

function getQuestionTypeName(type) {
  return questionTypeMap[type] || '未知'
}

function parsedItems(itemStr) {
  if (!itemStr) return {}
  try {
    return typeof itemStr === 'string' ? JSON.parse(itemStr) : itemStr
  } catch {
    return {}
  }
}

function getStudentAnswer(question) {
  const userAnswer = answer.value?.user_answer_list?.find(
    (a) => String(a.exam_question_database_id ?? a.exam_question_id) === String(question.exam_question_database_id)
  )

  const rawAnswer = userAnswer?.user_answer ?? userAnswer?.answers
  if (Array.isArray(rawAnswer)) {
    return rawAnswer.join('、') || '未作答'
  }

  return rawAnswer || '未作答'
}

function isCorrect(question) {
  const studentAnswer = getStudentAnswer(question)
  if (studentAnswer === '未作答') return false
  return studentAnswer.toUpperCase() === String(question.question_answer || '').toUpperCase()
}

async function fetchAnswerDetail() {
  try {
    const res = await getAnswerObj({ subject_user_answer_id: answerId })
    answer.value = res.data

    questions.value.forEach((q) => {
      if (String(q.question_type) === '4' && gradeData[q.exam_question_database_id] == null) {
        gradeData[q.exam_question_database_id] = 0
      }
    })

    formData.comment_desc = res.data?.comment_desc || ''
  } catch (error) {
    console.error('获取答卷详情失败:', error)
  }
}

async function fetchExamQuestions() {
  try {
    const res = await getExamQuestionList({
      subject_exam_id: examId,
      limit: 100,
    })
    questions.value = res.data || []
    await fetchAnswerDetail()
  } catch (error) {
    console.error('获取试卷题目失败:', error)
  }
}

async function handleSave() {
  try {
    const data = {
      ...formData,
      subjective_score: subjectiveScore.value,
      score: totalPreview.value,
      score_state: 1,
    }

    await setAnswer(answerId, data)
    ElMessage.success('评分保存成功')
    goBack()
  } catch (error) {
    console.error('保存失败:', error)
  }
}

function goBack() {
  router.push(`/teacher/exams/${examId}/submissions`)
}

onMounted(() => {
  fetchExamQuestions()
})
</script>

<style scoped lang="scss">
.grade-page {
  padding: 0;
}

.hero-panel {
  display: grid;
  grid-template-columns: minmax(0, 1.4fr) minmax(320px, 0.9fr);
  gap: 18px;
  padding: 26px 28px;
  border-radius: 22px;
  background:
    radial-gradient(circle at top left, rgba(56, 189, 248, 0.28), transparent 32%),
    linear-gradient(135deg, #0f172a 0%, #1e3a8a 55%, #2563eb 100%);
  color: #fff;
  box-shadow: 0 22px 50px rgba(15, 23, 42, 0.18);
}

.back-btn {
  margin-bottom: 14px;
}

.eyebrow {
  margin: 0 0 8px;
  font-size: 12px;
  letter-spacing: 0.18em;
  text-transform: uppercase;
  color: rgba(255, 255, 255, 0.68);
}

.hero-main h1 {
  margin: 0;
  font-size: 34px;
  font-weight: 800;
}

.hero-desc {
  max-width: 620px;
  margin: 12px 0 0;
  font-size: 14px;
  line-height: 1.8;
  color: rgba(255, 255, 255, 0.82);
}

.hero-side {
  display: grid;
  gap: 12px;
}

.hero-stat {
  padding: 18px 20px;
  border-radius: 18px;
  background: rgba(255, 255, 255, 0.12);
  backdrop-filter: blur(10px);
}

.hero-stat span {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: rgba(255, 255, 255, 0.72);
}

.hero-stat strong {
  font-size: 24px;
  font-weight: 800;
}

.hero-stat.accent {
  background: rgba(34, 197, 94, 0.18);
}

.meta-grid {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 14px;
  margin: 18px 0;
}

.meta-card {
  padding: 16px 18px;
  border-radius: 18px;
  border: 1px solid #e5e7eb;
  background: #fff;
  box-shadow: 0 10px 26px rgba(15, 23, 42, 0.05);
}

.meta-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  color: #6b7280;
}

.meta-card strong {
  font-size: 18px;
  color: #111827;
}

.question-stack {
  display: grid;
  gap: 18px;
}

.question-card {
  padding: 22px;
  border: 1px solid #e5e7eb;
  border-radius: 22px;
  background: linear-gradient(180deg, #ffffff 0%, #f8fbff 100%);
  box-shadow: 0 18px 40px rgba(15, 23, 42, 0.06);
}

.question-topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  margin-bottom: 16px;
}

.question-index-wrap {
  display: flex;
  align-items: center;
  gap: 14px;
}

.question-index {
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

.question-type {
  font-weight: 700;
  color: #111827;
}

.question-score {
  margin-top: 4px;
  font-size: 12px;
  color: #6b7280;
}

.question-title {
  margin-bottom: 16px;
  font-size: 18px;
  line-height: 1.75;
  color: #111827;
  font-weight: 700;
}

.options-panel {
  display: grid;
  gap: 10px;
  padding: 16px;
  margin-bottom: 16px;
  border-radius: 16px;
  background: #f8fafc;
  border: 1px solid #e5e7eb;
}

.option-row {
  display: flex;
  gap: 12px;
  align-items: flex-start;
}

.option-key {
  min-width: 28px;
  font-weight: 800;
  color: #1d4ed8;
}

.option-value {
  color: #334155;
  line-height: 1.7;
}

.answer-compare {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 14px;
}

.answer-box {
  padding: 16px;
  border-radius: 16px;
  border: 1px solid #e5e7eb;
}

.student-answer {
  background: #fff7ed;
  border-color: #fdba74;
}

.correct-answer {
  background: #f0fdf4;
  border-color: #86efac;
}

.answer-label {
  display: block;
  margin-bottom: 8px;
  font-size: 12px;
  font-weight: 700;
  color: #6b7280;
}

.answer-content {
  color: #111827;
  line-height: 1.75;
  word-break: break-word;
}

.grade-panel,
.analysis-panel,
.comment-card {
  margin-top: 16px;
  padding: 18px;
  border-radius: 18px;
  border: 1px solid #e5e7eb;
  background: #fff;
}

.grade-panel-title,
.analysis-title {
  margin-bottom: 12px;
  font-size: 14px;
  font-weight: 700;
  color: #111827;
}

.grade-input-row {
  display: flex;
  align-items: center;
  gap: 12px;
}

.score-hint {
  color: #6b7280;
  font-size: 13px;
}

.analysis-content {
  line-height: 1.8;
  color: #475569;
}

.comment-card {
  margin-top: 20px;
}

.comment-head h3 {
  margin: 0;
  font-size: 18px;
  color: #111827;
}

.comment-head p {
  margin: 8px 0 14px;
  color: #6b7280;
  font-size: 13px;
}

.action-bar {
  position: sticky;
  bottom: 0;
  z-index: 10;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  margin-top: 22px;
  padding: 16px 20px;
  border: 1px solid #dbeafe;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.92);
  backdrop-filter: blur(12px);
  box-shadow: 0 -8px 30px rgba(37, 99, 235, 0.08);
}

.action-summary {
  display: flex;
  gap: 18px;
  flex-wrap: wrap;
  color: #475569;
}

.action-summary strong {
  color: #1d4ed8;
}

.action-buttons {
  display: flex;
  gap: 10px;
}

@media (max-width: 1024px) {
  .hero-panel,
  .answer-compare,
  .meta-grid {
    grid-template-columns: 1fr;
  }
}

@media (max-width: 768px) {
  .question-topbar,
  .action-bar {
    flex-direction: column;
    align-items: stretch;
  }

  .grade-input-row {
    flex-direction: column;
    align-items: flex-start;
  }
}
</style>
