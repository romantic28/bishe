<template>
  <div class="exam-create-page">
    <div class="hero-panel">
      <div class="hero-copy">
        <el-button class="back-btn" @click="goBack">返回试卷管理</el-button>
        <p class="eyebrow">Exam Builder Workspace</p>
        <h1>{{ examId ? '编辑试卷' : '创建试卷' }}</h1>
        <p class="hero-desc">先选择当前授课课程，再填写试卷基础信息，保存后即可继续进入题目编排。</p>
      </div>
      <div class="hero-stats">
        <div class="stat-card">
          <span class="stat-label">时长</span>
          <strong>{{ formData.exam_duration }} 分</strong>
        </div>
        <div class="stat-card accent-blue">
          <span class="stat-label">课程</span>
          <strong>{{ currentCourseName }}</strong>
        </div>
        <div class="stat-card accent-green">
          <span class="stat-label">状态</span>
          <strong>{{ formData.exam_state ? '启用' : '禁用' }}</strong>
        </div>
      </div>
    </div>

    <div class="course-card">
      <div class="section-head">
        <div>
          <h3>发布课程</h3>
          <p>试卷将与所选课程关联，并由教师手动选择课程类别作为所属科目提交。</p>
        </div>
      </div>

      <el-form :model="formData" :rules="rules" label-width="110px">
        <div class="course-grid">
          <el-form-item label="所属课程" prop="course_information_id">
            <el-select
              v-model="formData.course_information_id"
              placeholder="请选择课程"
              class="full-width"
              :disabled="Boolean(examId)"
              @change="handleCourseChange"
            >
              <el-option
                v-for="course in courses"
                :key="course.course_information_id"
                :label="course.course_name"
                :value="course.course_information_id"
              />
            </el-select>
          </el-form-item>

          <el-form-item label="所属类别" prop="subject_name">
            <el-select v-model="formData.subject_name" placeholder="请选择课程类别" class="full-width">
              <el-option
                v-for="category in categories"
                :key="category.course_class_nameification_id"
                :label="category.course_category"
                :value="category.course_category"
              />
            </el-select>
          </el-form-item>
        </div>
      </el-form>

      <div class="course-tip">
        <span class="tip-label">当前课程：</span>
        <span>{{ currentCourseName }}</span>
        <span class="tip-divider">·</span>
        <span class="tip-label">所属类别：</span>
        <span>{{ formData.subject_name || '请选择课程类别' }}</span>
        <span class="tip-divider">·</span>
        <span class="tip-label">预计发布：</span>
        <span>{{ selectionLoading ? '统计中...' : `${publishStudentCount} 人` }}</span>
        <span class="tip-divider">·</span>
        <span class="tip-label">待审核：</span>
        <span>{{ selectionLoading ? '统计中...' : `${pendingStudentCount} 人` }}</span>
      </div>
    </div>

    <div class="form-card">
      <div class="section-head">
        <div>
          <h3>基础设置</h3>
          <p>填写试卷名称、考试时长、开放时间和试卷描述。</p>
        </div>
      </div>

      <el-form ref="formRef" :model="formData" :rules="rules" label-width="110px">
        <div class="form-grid">
          <el-form-item label="试卷名称" prop="exam_name">
            <el-input v-model="formData.exam_name" placeholder="请输入试卷名称" />
          </el-form-item>

          <el-form-item label="时长(分)" prop="exam_duration">
            <el-input-number v-model="formData.exam_duration" :min="1" class="full-width" />
          </el-form-item>

          <el-form-item label="允许重做" prop="reuse_state">
            <el-switch v-model="formData.reuse_state" />
          </el-form-item>

          <el-form-item label="状态" prop="exam_state">
            <el-switch v-model="formData.exam_state" />
          </el-form-item>

          <el-form-item label="开始时间" prop="open_start">
            <el-date-picker v-model="formData.open_start" type="datetime" placeholder="选择开始时间" class="full-width" />
          </el-form-item>

          <el-form-item label="结束时间" prop="open_end">
            <el-date-picker v-model="formData.open_end" type="datetime" placeholder="选择结束时间" class="full-width" />
          </el-form-item>
        </div>

        <el-form-item label="描述" prop="exam_desc">
          <el-input v-model="formData.exam_desc" type="textarea" rows="4" placeholder="请输入试卷描述" />
        </el-form-item>
      </el-form>
    </div>

    <div class="question-card" v-if="examId">
      <div class="section-head section-head-inline">
        <div>
          <h3>试卷题目编排</h3>
          <p>支持教师手动新增题目，也支持从题库中勾选题目加入当前试卷。</p>
        </div>
        <div class="question-actions">
          <el-button plain @click="handleAddCustomQuestion">教师自行添加题目</el-button>
          <el-button type="primary" @click="handleAddFromBank">从题库选择题目</el-button>
        </div>
      </div>

      <div class="question-summary">
        <div class="summary-chip">
          <span>题目总数</span>
          <strong>{{ totalQuestionCount }}</strong>
        </div>
        <div class="summary-chip">
          <span>总分</span>
          <strong>{{ totalQuestionScore }}</strong>
        </div>
        <div class="summary-chip">
          <span>客观题</span>
          <strong>{{ objectiveQuestionCount }}</strong>
        </div>
        <div class="summary-chip">
          <span>主观题</span>
          <strong>{{ subjectiveQuestionCount }}</strong>
        </div>
      </div>

      <el-empty v-if="!questionLoading && !sortedExamQuestions.length" description="当前试卷还没有题目，请先添加题目" />

      <el-table v-else :data="sortedExamQuestions" stripe v-loading="questionLoading || questionSaving" class="question-table">
        <el-table-column prop="question_order" label="序号" width="90" align="center" />
        <el-table-column label="题目" min-width="380">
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
        <el-table-column label="操作" width="140" align="center">
          <template #default="{ row }">
            <el-button link type="primary" @click="handlePreviewQuestion(row)">预览</el-button>
            <el-button link type="danger" @click="handleRemoveQuestion(row)">移除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <QuestionSelector
      v-model="questionSelectorVisible"
      :subjects="subjects"
      :exam-id="examId"
      @add="handleSelectBankQuestions"
    />

    <QuestionDialog
      v-model="questionDialogVisible"
      :question="editingQuestion"
      :subjects="subjects"
      @save="handleSaveCustomQuestion"
    />

    <QuestionPreview
      v-model="previewVisible"
      :question="previewQuestion"
    />

    <div class="action-bar">
      <el-button @click="goBack">取消</el-button>
      <el-button type="primary" @click="handleSave">保存试卷</el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import {
  getExamObj,
  setExam,
  addExam,
  getExamQuestionList,
  addExamQuestion,
  setExamQuestion,
  delExamQuestion,
  addQuestion,
} from '@/api/question'
import { getCourseList, getCategoryList, getCourseSelectionList } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { getSubjectList } from '@/api/subject'
import { useUserStore } from '@/stores/user'
import QuestionSelector from '@/components/QuestionSelector.vue'
import QuestionDialog from '@/components/QuestionDialog.vue'
import QuestionPreview from '@/components/QuestionPreview.vue'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const examId = computed(() => route.params.id)
const formRef = ref(null)
const questionSelectorVisible = ref(false)
const questionDialogVisible = ref(false)
const previewVisible = ref(false)
const previewQuestion = ref(null)
const editingQuestion = ref(null)
const subjects = ref([])
const examQuestions = ref([])
const questionLoading = ref(false)
const questionSaving = ref(false)
const courses = ref([])
const categories = ref([])
const teacherUserId = ref(null)
const publishStudentCount = ref(0)
const pendingStudentCount = ref(0)
const selectionLoading = ref(false)

const formData = reactive({
  course_information_id: null,
  course_name: '',
  subject_id: null,
  subject_name: '',
  exam_name: '',
  exam_duration: 60,
  open_start: null,
  open_end: null,
  reuse_state: false,
  exam_state: true,
  exam_desc: '',
})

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

const rules = {
  course_information_id: [{ required: true, message: '请选择课程', trigger: 'change' }],
  subject_name: [{ required: true, message: '请选择课程类别', trigger: 'change' }],
  exam_name: [{ required: true, message: '请输入试卷名称', trigger: 'blur' }],
  exam_duration: [{ required: true, message: '请输入时长', trigger: 'blur' }],
}

const currentCourse = computed(() =>
  courses.value.find(item => item.course_information_id === formData.course_information_id)
)

const currentCourseName = computed(() => {
  return currentCourse.value?.course_name || formData.course_name || '--'
})

const totalQuestionCount = computed(() => examQuestions.value.length)
const totalQuestionScore = computed(() =>
  examQuestions.value.reduce((sum, item) => sum + Number(item.question_score || 0), 0)
)
const objectiveQuestionCount = computed(() =>
  examQuestions.value.filter(item => ['1', '2', '3'].includes(String(item.question_type))).length
)
const subjectiveQuestionCount = computed(() =>
  examQuestions.value.filter(item => ['4', '5'].includes(String(item.question_type))).length
)
const sortedExamQuestions = computed(() =>
  [...examQuestions.value].sort((a, b) => Number(a.question_order || 0) - Number(b.question_order || 0))
)

async function fetchCourseSelections(courseId) {
  if (!courseId) {
    publishStudentCount.value = 0
    pendingStudentCount.value = 0
    return
  }

  selectionLoading.value = true
  try {
    const res = await getCourseSelectionList({ source_id: courseId, page: 1, limit: 500 })
    const students = res?.data || res?.result?.list || []
    publishStudentCount.value = students.filter(item => item.examine_state === '已通过').length
    pendingStudentCount.value = students.filter(item => item.examine_state !== '已通过').length
  } catch (error) {
    publishStudentCount.value = 0
    pendingStudentCount.value = 0
    console.error('获取课程学生失败:', error)
  } finally {
    selectionLoading.value = false
  }
}

function applyCourse(course) {
  if (!course) return
  formData.course_information_id = course.course_information_id
  formData.course_name = course.course_name || ''
  fetchCourseSelections(course.course_information_id)
}

async function resolveTeacherUserId() {
  if (teacherUserId.value) return
  try {
    const res = await getTeacherUserById(userStore.userId)
    teacherUserId.value = res?.teacher_user?.teacher_user_id ?? null
  } catch (error) {
    console.error('获取教师信息失败:', error)
  }
}

async function fetchCourses() {
  try {
    await resolveTeacherUserId()
    const [courseRes, categoryRes, subjectRes] = await Promise.all([
      getCourseList({
        teacher_user: teacherUserId.value,
        page: 1,
        limit: 100,
      }),
      getCategoryList({ page: 1, limit: 100 }),
      getSubjectList({ page: 1, limit: 200 }),
    ])

    courses.value = courseRes?.data || courseRes?.result?.list || []
    categories.value = categoryRes?.data || categoryRes?.result?.list || []
    subjects.value = subjectRes?.data || []

    if (!examId.value && courses.value.length === 1) {
      applyCourse(courses.value[0])
    }
    if (formData.course_information_id) {
      const matched = courses.value.find(item => item.course_information_id === formData.course_information_id)
      if (matched) applyCourse(matched)
    }
  } catch (error) {
    console.error('获取课程、类别或科目列表失败:', error)
  }
}

function handleCourseChange(value) {
  const course = courses.value.find(item => item.course_information_id === value)
  if (course) applyCourse(course)
}

async function fetchExamDetail() {
  if (!examId.value) return
  try {
    const res = await getExamObj({ subject_exam_id: examId.value })
    const exam = res.data || {}
    formData.course_information_id = exam.course_information_id ?? null
    formData.course_name = exam.course_name || ''
    if (formData.course_information_id) {
      fetchCourseSelections(formData.course_information_id)
    }
    formData.subject_id = exam.subject_id ?? null
    formData.subject_name = exam.subject_name || ''
    formData.exam_name = exam.exam_name || ''
    formData.exam_duration = exam.exam_duration || 60
    formData.open_start = exam.open_start ? new Date(exam.open_start) : null
    formData.open_end = exam.open_end ? new Date(exam.open_end) : null
    formData.reuse_state = exam.reuse_state === 1 || exam.reuse_state === '启用'
    formData.exam_state = exam.exam_state === 1
    formData.exam_desc = exam.exam_desc || ''
  } catch (error) {
    console.error('获取试卷详情失败:', error)
  }
}

async function fetchExamQuestions() {
  if (!examId.value) {
    examQuestions.value = []
    return
  }

  questionLoading.value = true
  try {
    const res = await getExamQuestionList({
      subject_exam_id: examId.value,
      limit: 200,
    })
    examQuestions.value = res?.data || []
  } catch (error) {
    examQuestions.value = []
    console.error('获取试卷题目失败:', error)
  } finally {
    questionLoading.value = false
  }
}

function getQuestionTypeName(type) {
  return questionTypeMap[String(type)] || '未知'
}

function getQuestionTypeShort(type) {
  return questionTypeShortMap[String(type)] || '题'
}

function getQuestionTypeColor(type) {
  return questionTypeColorMap[String(type)] || 'info'
}

function handleAddFromBank() {
  if (!examId.value) {
    ElMessage.warning('请先保存试卷基础信息，再从题库添加题目')
    return
  }
  questionSelectorVisible.value = true
}

function handleAddCustomQuestion() {
  if (!examId.value) {
    ElMessage.warning('请先保存试卷基础信息，再新增题目')
    return
  }
  const matchedSubject = subjects.value.find(item => item.subject_name === formData.subject_name)
  editingQuestion.value = {
    subject_id: formData.subject_id || matchedSubject?.subject_id || null,
    subject_name: formData.subject_name || matchedSubject?.subject_name || '',
    question_type: '1',
    question_title: '',
    question_item: { A: '', B: '', C: '', D: '' },
    question_answer: '',
    question_score: 5,
    question_analysis: '',
  }
  questionDialogVisible.value = true
}

function buildExamQuestionPayload(question, order) {
  return {
    subject_exam_id: examId.value,
    exam_question_id: question.exam_question_database_id ?? question.exam_question_id,
    question_order: order,
    question_title: question.question_title,
    question_type: String(question.question_type),
    question_score: Number(question.question_score || 0),
    question_answer: question.question_answer || '',
    question_analysis: question.question_analysis || '',
    question_item: question.question_item || '',
    subject_id: question.subject_id ?? formData.subject_id ?? null,
    subject_name: question.subject_name || formData.subject_name || '',
  }
}

async function updateExamTotalScore() {
  if (!examId.value) return

  try {
    await setExam(examId.value, {
      course_information_id: formData.course_information_id,
      course_name: formData.course_name,
      subject_name: formData.subject_name,
      exam_name: formData.exam_name,
      exam_duration: formData.exam_duration,
      open_start: formData.open_start,
      open_end: formData.open_end,
      reuse_state: formData.reuse_state ? 1 : 0,
      exam_state: formData.exam_state ? 1 : 0,
      exam_desc: formData.exam_desc,
      exam_total_score: totalQuestionScore.value,
    })
  } catch (error) {
    console.error('更新试卷总分失败:', error)
  }
}

async function handleSelectBankQuestions(selectedQuestions) {
  if (!selectedQuestions?.length || !examId.value) return

  questionSaving.value = true
  try {
    const startOrder = totalQuestionCount.value + 1
    for (const [index, question] of selectedQuestions.entries()) {
      await addExamQuestion(buildExamQuestionPayload(question, startOrder + index))
    }
    ElMessage.success(`已添加 ${selectedQuestions.length} 道题目`)
    await fetchExamQuestions()
    await updateExamTotalScore()
  } catch (error) {
    console.error('从题库添加题目失败:', error)
  } finally {
    questionSaving.value = false
  }
}

async function handleSaveCustomQuestion(data) {
  if (!examId.value) return

  questionSaving.value = true
  try {
    const subject = subjects.value.find(item => item.subject_id === data.subject_id)
    const payload = {
      ...data,
      subject_name: subject?.subject_name || formData.subject_name || '',
    }

    const res = await addQuestion(payload)
    const createdQuestion = res?.data || res?.result?.obj || {}
    const createdQuestionId = createdQuestion.exam_question_database_id ?? createdQuestion.exam_question_id ?? createdQuestion.id

    await addExamQuestion(buildExamQuestionPayload({
      ...payload,
      ...createdQuestion,
      exam_question_database_id: createdQuestionId,
    }, totalQuestionCount.value + 1))

    questionDialogVisible.value = false
    ElMessage.success('题目已新增并加入试卷')
    await fetchExamQuestions()
    await updateExamTotalScore()
  } catch (error) {
    console.error('新增题目失败:', error)
  } finally {
    questionSaving.value = false
  }
}

function handlePreviewQuestion(row) {
  previewQuestion.value = row
  previewVisible.value = true
}

async function handleRemoveQuestion(row) {
  if (!row?.subject_exam_question_id) {
    ElMessage.error('缺少试卷题目主键，无法删除')
    return
  }

  try {
    await ElMessageBox.confirm(`确定从试卷中移除题目“${row.question_title || '未命名题目'}”吗？`, '移除题目', {
      type: 'warning',
      confirmButtonText: '确定移除',
      cancelButtonText: '取消',
    })

    questionSaving.value = true
    await delExamQuestion({ subject_exam_question_id: row.subject_exam_question_id })

    const remainingQuestions = sortedExamQuestions.value.filter(item => item.subject_exam_question_id !== row.subject_exam_question_id)
    for (const [index, item] of remainingQuestions.entries()) {
      const nextOrder = index + 1
      if (Number(item.question_order || 0) !== nextOrder) {
        await setExamQuestion(item.subject_exam_question_id, {
          ...buildExamQuestionPayload(item, nextOrder),
          subject_exam_question_id: item.subject_exam_question_id,
        })
      }
    }

    ElMessage.success('题目已移除')
    await fetchExamQuestions()
    await updateExamTotalScore()
  } catch (error) {
    if (error !== 'cancel') {
      console.error('移除题目失败:', error)
    }
  } finally {
    questionSaving.value = false
  }
}

async function handleSave() {
  if (!formRef.value) return
  await formRef.value.validate()
  try {
    const baseData = {
      course_information_id: formData.course_information_id,
      course_name: formData.course_name,
      subject_name: formData.subject_name,
      exam_name: formData.exam_name,
      exam_duration: formData.exam_duration,
      open_start: formData.open_start,
      open_end: formData.open_end,
      reuse_state: formData.reuse_state ? 1 : 0,
      exam_state: formData.exam_state ? 1 : 0,
      exam_desc: formData.exam_desc,
    }

    if (examId.value) {
      await setExam(examId.value, {
        ...baseData,
        exam_total_score: totalQuestionScore.value,
      })
      ElMessage.success('编辑成功')
      return
    }

    const res = await addExam({
      ...baseData,
      exam_total_score: 0,
    })
    const createdId = res?.data?.subject_exam_id ?? res?.data?.exam_id ?? res?.result?.obj?.subject_exam_id ?? res?.result?.obj?.exam_id
    ElMessage.success(`创建成功，已关联课程《${currentCourseName.value}》`)
    if (createdId) {
      router.push(`/teacher/exams/${createdId}/edit`)
    } else {
      router.push('/teacher/exams')
    }
  } catch (error) {
    console.error('保存失败:', error)
  }
}

function goBack() {
  router.push('/teacher/exams')
}

onMounted(async () => {
  if (examId.value) {
    await fetchExamDetail()
  }
  await fetchCourses()
  await fetchExamQuestions()
})
</script>

<style scoped lang="scss">
.exam-create-page { padding: 0; }

.hero-panel {
  display: flex;
  justify-content: space-between;
  gap: 20px;
  padding: 26px 28px;
  margin-bottom: 18px;
  border-radius: 22px;
  color: #fff;
  background:
    radial-gradient(circle at top left, rgba(45, 212, 191, 0.18), transparent 32%),
    linear-gradient(135deg, #111827 0%, #0f766e 56%, #14b8a6 100%);
  box-shadow: 0 22px 48px rgba(20, 184, 166, 0.16);
}

.back-btn { margin-bottom: 14px; }
.hero-copy { max-width: 620px; }
.eyebrow { margin: 0 0 8px; font-size: 12px; letter-spacing: 0.16em; text-transform: uppercase; color: rgba(255,255,255,.68); }
.hero-copy h1 { margin: 0; font-size: 34px; font-weight: 800; }
.hero-desc { margin: 12px 0 0; font-size: 14px; line-height: 1.8; color: rgba(255,255,255,.84); }
.hero-stats { display: flex; gap: 14px; align-items: stretch; }
.stat-card { min-width: 116px; padding: 16px 18px; border-radius: 18px; background: rgba(255,255,255,.12); backdrop-filter: blur(10px); }
.stat-label { display: block; margin-bottom: 8px; font-size: 12px; color: rgba(255,255,255,.72); }
.stat-card strong { font-size: 26px; line-height: 1.2; }
.accent-blue { background: rgba(59,130,246,.24); }
.accent-green { background: rgba(34,197,94,.2); }

.course-card,
.form-card,
.question-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15,23,42,.06);
}

.course-card { margin-bottom: 18px; }
.form-card { margin-bottom: 18px; }
.question-card { margin-bottom: 18px; }
.section-head { margin-bottom: 14px; }
.section-head-inline {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
}
.section-head h3 { margin: 0; font-size: 20px; font-weight: 700; color: #111827; }
.section-head p { margin: 8px 0 0; font-size: 13px; color: #6b7280; }
.question-actions { display: flex; flex-wrap: wrap; gap: 10px; }
.question-summary {
  display: grid;
  grid-template-columns: repeat(4, minmax(0, 1fr));
  gap: 12px;
  margin-bottom: 16px;
}
.summary-chip {
  padding: 14px 16px;
  border-radius: 16px;
  background: linear-gradient(135deg, #f8fafc 0%, #eef2ff 100%);
  border: 1px solid #e2e8f0;
}
.summary-chip span {
  display: block;
  color: #64748b;
  font-size: 12px;
  margin-bottom: 6px;
}
.summary-chip strong {
  color: #0f172a;
  font-size: 24px;
  line-height: 1;
}
.question-table { margin-top: 8px; }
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
  background: linear-gradient(135deg, #ccfbf1 0%, #99f6e4 100%);
  color: #0f766e;
  font-weight: 700;
}
.question-title { color: #0f172a; font-weight: 600; line-height: 1.7; }
.question-meta { margin-top: 4px; color: #64748b; font-size: 13px; }
.course-grid,
.form-grid { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 4px 18px; }
.full-width { width: 100%; }
.course-tip {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
  margin-top: 8px;
  padding: 12px 14px;
  border-radius: 14px;
  background: #f8fafc;
  color: #334155;
  font-size: 13px;
}
.tip-label { color: #64748b; }
.tip-divider { color: #cbd5e1; }
.action-bar { display: flex; justify-content: center; gap: 12px; margin-top: 20px; }

@media (max-width: 1024px) {
  .hero-panel { flex-direction: column; align-items: stretch; }
  .hero-stats { flex-wrap: wrap; }
}

@media (max-width: 768px) {
  .course-grid,
  .form-grid,
  .question-summary { grid-template-columns: 1fr; }

  .section-head-inline {
    flex-direction: column;
  }
}
</style>











