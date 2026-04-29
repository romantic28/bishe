<template>
  <div class="page-container assignments-page">
    <div class="page-header">
      <div>
        <h2>作业管理</h2>
        <p class="page-subtitle">先选择课程，再查看和管理该课程下的全部作业。</p>
      </div>
      <el-button type="primary" :icon="Plus" @click="showCreate = true">布置作业</el-button>
    </div>

    <div class="filter-panel">
      <div class="filter-copy">
        <span class="filter-label">当前课程</span>
        <strong>{{ activeCourseName || '尚未选择课程' }}</strong>
      </div>
      <el-select
        v-model="activeCourseName"
        placeholder="请选择课程"
        clearable
        filterable
        class="course-filter"
        @change="load"
      >
        <el-option
          v-for="c in myCourses"
          :key="c.course_information_id"
          :label="c.course_name"
          :value="c.course_name"
        />
      </el-select>
    </div>

    <div class="content-panel">
      <el-empty
        v-if="!activeCourseName"
        class="assignments-empty"
        description="请先选择课程，再查看该课程下的作业"
      />

      <el-table v-else :data="works" v-loading="loading" stripe>
        <el-table-column prop="job_title" label="作业标题" />
        <el-table-column prop="course_name" label="课程" width="180" />
        <el-table-column label="附件" width="120" align="center">
          <template #default="{ row }">
            <a v-if="row.file_url" :href="row.file_url" target="_blank" rel="noopener" class="attachment-link">已上传</a>
            <span v-else class="attachment-empty">无附件</span>
          </template>
        </el-table-column>
        <el-table-column prop="deadline_for_submission" label="截止时间" width="160" />
        <el-table-column label="操作" width="220">
          <template #default="{ row }">
            <el-button size="small" @click="openEdit(row)">编辑</el-button>
            <el-button size="small" type="primary" @click="router.push(`/teacher/grade-assignment/${row.course_work_id}`)">批改</el-button>
            <el-button size="small" type="danger" @click="deleteWork(row)">删除</el-button>
          </template>
        </el-table-column>
      </el-table>
    </div>

    <el-dialog v-model="showCreate" :title="isEdit ? '编辑作业' : '布置作业'" width="560px" @closed="resetWorkForm">
      <el-form ref="wFormRef" :model="wForm" :rules="wRules" label-width="90px">
        <el-form-item label="课程" prop="course_name">
          <el-select v-model="selectedCourseId" placeholder="选择课程" style="width:100%" @change="onCourseChange" :disabled="isEdit">
            <el-option v-for="c in myCourses" :key="c.course_information_id" :label="c.course_name" :value="c.course_information_id" />
          </el-select>
        </el-form-item>
        <el-form-item label="作业标题" prop="job_title">
          <el-input v-model="wForm.job_title" clearable />
        </el-form-item>
        <el-form-item label="作业要求">
          <el-input v-model="wForm.job_requirements" type="textarea" :rows="3" />
        </el-form-item>
        <el-form-item label="截止时间" prop="deadline_for_submission">
          <el-date-picker v-model="wForm.deadline_for_submission" type="datetime" format="YYYY-MM-DD HH:mm:ss" value-format="YYYY-MM-DD HH:mm:ss" style="width:100%" />
        </el-form-item>
        <el-form-item label="评分标准">
          <el-input v-model="wForm.scoring_criteria" type="textarea" :rows="2" />
        </el-form-item>
        <el-form-item label="作业附件">
          <el-upload
            :before-upload="handleAttachmentUpload"
            :show-file-list="Boolean(wForm.file_url)"
            :limit="1"
          >
            <el-button :loading="uploadingAttachment">上传附件</el-button>
            <template #tip>
              <div class="upload-tip">
                <span>上传成功后会随作业一起发布给学生</span>
                <a v-if="wForm.file_url" :href="wForm.file_url" target="_blank" rel="noopener">查看当前附件</a>
              </div>
            </template>
          </el-upload>
        </el-form-item>
      </el-form>
      <template #footer>
        <el-button @click="handleCancelCreate">取消</el-button>
        <el-button type="primary" :loading="creating" @click="createWork">{{ isEdit ? '保存修改' : '确认布置' }}</el-button>
      </template>
    </el-dialog>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { getCourseWorkList, addCourseWork, setCourseWork, delCourseWork } from '@/api/exam'
import { uploadFile } from '@/api/upload'
import { getCourseList } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const works = ref([])
const myCourses = ref([])
const loading = ref(false)
const showCreate = ref(false)
const isEdit = ref(false)
const editingWorkId = ref(null)
const creating = ref(false)
const uploadingAttachment = ref(false)
const wFormRef = ref(null)
const selectedCourseId = ref(null)
const activeCourseName = ref('')
const teacherUserId = ref(null)

const wForm = reactive({
  course_information_id: null,
  course_name: '', course_number: '', course_category: '',
  job_title: '', job_requirements: '', deadline_for_submission: '', scoring_criteria: '', file_url: '',
})

const wRules = {
  job_title: [{ required: true, message: '请输入作业标题', trigger: 'blur' }],
  deadline_for_submission: [{ required: true, message: '请选择截止时间', trigger: 'change' }],
}

function onCourseChange(courseId) {
  const course = myCourses.value.find(item => item.course_information_id === courseId)
  if (!course) return
  wForm.course_information_id = course.course_information_id
  wForm.course_name = course.course_name
  wForm.course_number = course.course_number
  wForm.course_category = course.course_category
}

function resetWorkForm() {
  isEdit.value = false
  editingWorkId.value = null
  selectedCourseId.value = null
  wForm.course_information_id = null
  wForm.course_name = ''
  wForm.course_number = ''
  wForm.course_category = ''
  wForm.job_title = ''
  wForm.job_requirements = ''
  wForm.deadline_for_submission = ''
  wForm.scoring_criteria = ''
  wForm.file_url = ''
  wFormRef.value?.clearValidate()
}

async function handleAttachmentUpload(file) {
  uploadingAttachment.value = true
  try {
    const res = await uploadFile(file, 'course_work')
    wForm.file_url = res.result?.url || ''
    ElMessage.success('附件上传成功')
  } catch {
    ElMessage.error('附件上传失败')
  } finally {
    uploadingAttachment.value = false
  }
  return false
}

function handleCancelCreate() {
  resetWorkForm()
  showCreate.value = false
}

function openEdit(row) {
  isEdit.value = true
  editingWorkId.value = row.course_work_id
  selectedCourseId.value = row.course_information_id
  wForm.course_information_id = row.course_information_id ?? null
  wForm.course_name = row.course_name || ''
  wForm.course_number = row.course_number || ''
  wForm.course_category = row.course_category || ''
  wForm.job_title = row.job_title || ''
  wForm.job_requirements = row.job_requirements || ''
  wForm.deadline_for_submission = row.deadline_for_submission || ''
  wForm.scoring_criteria = row.scoring_criteria || ''
  wForm.file_url = row.file_url || ''
  showCreate.value = true
}

async function resolveTeacherUserId() {
  if (teacherUserId.value) return
  try {
    const res = await getTeacherUserById(userStore.userId)
    teacherUserId.value = res?.teacher_user?.teacher_user_id ?? null
  } catch {
    teacherUserId.value = null
  }
}

async function load() {
  if (!activeCourseName.value) {
    works.value = []
    return
  }

  loading.value = true
  try {
    const res = await getCourseWorkList({
      teacher_user: teacherUserId.value,
      course_name: activeCourseName.value,
      page: 1,
      limit: 100,
    })
    works.value = res.result?.list || []
  } finally { loading.value = false }
}

async function createWork() {
  const valid = await wFormRef.value?.validate().catch(() => false)
  if (!valid) return
  if (!wForm.course_information_id) {
    ElMessage.warning('请选择课程')
    return
  }
  creating.value = true
  try {
    const payload = {
      ...wForm,
      teacher_user: teacherUserId.value,
      teachers_name: userStore.nickname,
      create_by: userStore.userId,
    }
    if (isEdit.value && editingWorkId.value) {
      await setCourseWork(editingWorkId.value, payload)
      ElMessage.success('作业修改成功')
    } else {
      await addCourseWork(payload)
      ElMessage.success('作业布置成功')
    }
    resetWorkForm()
    showCreate.value = false
    load()
  } finally { creating.value = false }
}

async function deleteWork(row) {
  const id = row?.course_work_id
  if (!id) {
    ElMessage.error('缺少作业主键，无法删除')
    return
  }
  await ElMessageBox.confirm(`删除作业「${row.job_title}」？`, '警告', { type: 'warning' })
  await delCourseWork({ course_work_id: id })
  ElMessage.success('已删除')
  load()
}

onMounted(async () => {
  await resolveTeacherUserId()
  const res = await getCourseList({ teacher_user: teacherUserId.value, page: 1, limit: 100 })
  myCourses.value = res.result?.list || []
  works.value = []
})
</script>

<style lang="scss" scoped>
.assignments-page {
  padding: 0;
}

.page-header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: 16px;
  margin-bottom: 18px;

  h2 {
    font-size: 22px;
    font-weight: 700;
    margin: 0;
  }
}

.page-subtitle {
  margin: 6px 0 0;
  color: var(--text-muted);
  font-size: 13px;
}

.filter-panel {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 16px;
  padding: 16px 18px;
  margin-bottom: 16px;
  background: linear-gradient(135deg, #f8fbff 0%, #eef5ff 100%);
  border: 1px solid #dbe8ff;
  border-radius: 14px;
}

.filter-copy {
  display: flex;
  flex-direction: column;
  gap: 4px;

  strong {
    font-size: 16px;
    color: #1d4ed8;
  }
}

.filter-label {
  font-size: 12px;
  color: #6b7280;
}

.course-filter {
  width: 320px;
  flex-shrink: 0;
}

.content-panel {
  min-height: 460px;
  padding: 12px;
  border: 1px solid var(--border-color);
  border-radius: 16px;
  background: #fff;
}

.assignments-empty {
  min-height: 420px;
}

@media (max-width: 768px) {
  .page-header,
  .filter-panel {
    flex-direction: column;
    align-items: stretch;
  }

  .course-filter {
    width: 100%;
  }
}

.attachment-link {
  color: #2563eb;
  text-decoration: none;
  font-weight: 600;
}

.attachment-link:hover {
  text-decoration: underline;
}

.attachment-empty {
  color: #9ca3af;
  font-size: 12px;
}

.upload-tip {
  display: flex;
  flex-direction: column;
  gap: 6px;
  font-size: 12px;
  color: var(--text-muted);
}

.upload-tip a {
  color: #2563eb;
  text-decoration: none;
}

.upload-tip a:hover {
  text-decoration: underline;
}
</style>
