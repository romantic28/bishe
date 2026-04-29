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

    <div class="action-bar">
      <el-button @click="goBack">取消</el-button>
      <el-button type="primary" @click="handleSave">保存试卷</el-button>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { getExamObj, setExam, addExam } from '@/api/question'
import { getCourseList, getCategoryList, getCourseSelectionList } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const route = useRoute()
const userStore = useUserStore()

const examId = computed(() => route.params.id)
const formRef = ref(null)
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
    const [courseRes, categoryRes] = await Promise.all([
      getCourseList({
        teacher_user: teacherUserId.value,
        page: 1,
        limit: 100,
      }),
      getCategoryList({ page: 1, limit: 100 }),
    ])

    courses.value = courseRes?.data || courseRes?.result?.list || []
    categories.value = categoryRes?.data || categoryRes?.result?.list || []

    if (!examId.value && courses.value.length === 1) {
      applyCourse(courses.value[0])
    }
    if (formData.course_information_id) {
      const matched = courses.value.find(item => item.course_information_id === formData.course_information_id)
      if (matched) applyCourse(matched)
    }
  } catch (error) {
    console.error('获取课程或类别列表失败:', error)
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

async function handleSave() {
  if (!formRef.value) return
  await formRef.value.validate()
  try {
    const data = {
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
      exam_total_score: 0,
    }

    if (examId.value) {
      await setExam(examId.value, data)
      ElMessage.success('编辑成功')
      return
    }

    const res = await addExam(data)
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
.form-card {
  padding: 18px;
  border-radius: 20px;
  background: #fff;
  border: 1px solid #e5e7eb;
  box-shadow: 0 16px 36px rgba(15,23,42,.06);
}

.course-card { margin-bottom: 18px; }
.form-card { margin-bottom: 18px; }
.section-head { margin-bottom: 14px; }
.section-head h3 { margin: 0; font-size: 20px; font-weight: 700; color: #111827; }
.section-head p { margin: 8px 0 0; font-size: 13px; color: #6b7280; }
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
  .form-grid { grid-template-columns: 1fr; }
}
</style>


