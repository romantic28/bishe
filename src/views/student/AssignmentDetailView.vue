<template>
  <div class="page-container">
    <div class="page-header" v-if="work">
      <h2>{{ work.job_title }}</h2>
      <p>{{ work.course_name }} · 截止：{{ work.deadline_for_submission }}</p>
    </div>

    <el-card v-if="work" shadow="never" class="requirement-card">
      <h4>作业要求</h4>
      <p>{{ work.job_requirements || '暂无' }}</p>
      <h4 style="margin-top:12px">评分标准</h4>
      <p>{{ work.scoring_criteria || '暂无' }}</p>
      <div v-if="work.file_url" class="attachment-actions">
        <h4 style="margin-top:12px">作业附件</h4>
        <div class="attachment-links">
          <el-button type="primary" plain tag="a" :href="work.file_url" target="_blank" rel="noopener">查看附件</el-button>
          <el-button type="success" plain tag="a" :href="work.file_url" download>下载附件</el-button>
        </div>
      </div>
    </el-card>

    <div v-if="submitted" class="submitted-tip">
      <el-result icon="success" title="作业已提交" :sub-title="`提交时间：${myHomework?.date_of_submission}`">
        <template #extra>
          <div v-if="myHomework?.teacher_rating != null">
            <p>得分：<strong style="font-size:24px;color:var(--success)">{{ myHomework.teacher_rating }}</strong> 分</p>
            <p style="margin-top:8px">教师评语：{{ myHomework.feedback_comments }}</p>
          </div>
          <p v-else style="color:var(--text-muted)">等待教师批改...</p>
        </template>
      </el-result>
    </div>

    <div v-else class="submit-form">
      <el-alert
        v-if="isDeadlinePassed"
        title="已超过作业截止时间，当前不允许提交作业"
        type="error"
        :closable="false"
        show-icon
        style="margin-bottom: 16px"
      />
      <el-form ref="formRef" :model="form" label-position="top">
        <el-form-item label="上传作业文件">
          <el-upload
            :before-upload="handleUpload"
            :show-file-list="true"
            :limit="1"
            accept=".pdf,.doc,.docx,.zip,.jpg,.png"
          >
            <el-button :icon="Upload" :disabled="isDeadlinePassed">选择文件</el-button>
            <template #tip><span style="font-size:12px;color:var(--text-muted)">支持 PDF/Word/ZIP/图片</span></template>
          </el-upload>
          <p v-if="form.job_file" style="margin-top:8px;color:var(--success);font-size:13px">✓ 文件已上传</p>
        </el-form-item>
        <el-button type="primary" size="large" :loading="submitting" :disabled="isDeadlinePassed" @click="handleSubmit">提交作业</el-button>
      </el-form>
    </div>
  </div>
</template>

<script setup>
import { ref, reactive, onMounted, computed } from 'vue'
import { useRoute } from 'vue-router'
import { ElMessage } from 'element-plus'
import { Upload } from '@element-plus/icons-vue'
import dayjs from 'dayjs'
import { getCourseWorkObj, getStudentHomeworkList, submitStudentHomework } from '@/api/exam'
import { uploadFile } from '@/api/upload'
import { useUserStore } from '@/stores/user'

const route = useRoute()
const userStore = useUserStore()
const workId = computed(() => Number(route.params.id))
const currentStudentId = computed(() => userStore.studentId ?? userStore.userId)

const work = ref(null)
const myHomework = ref(null)
const submitted = ref(false)
const submitting = ref(false)
const form = reactive({ job_file: '' })

const isDeadlinePassed = computed(() => {
  const deadline = work.value?.deadline_for_submission
  if (!deadline) return false
  return dayjs().isAfter(dayjs(deadline))
})

onMounted(async () => {
  const [workRes, hwRes] = await Promise.allSettled([
    getCourseWorkObj({ course_work_id: workId.value }),
    getStudentHomeworkList({ student_users: currentStudentId.value, arrangement_no: String(workId.value), page: 1, limit: 1 }),
  ])

  if (workRes.status === 'fulfilled') {
    work.value = workRes.value.result?.obj || workRes.value.result || null
  }

  if (hwRes.status === 'fulfilled') {
    const list = hwRes.value.result?.list || []
    if (list.length) {
      myHomework.value = list[0]
      submitted.value = true
      form.job_file = list[0].job_file || ''
    }
  }
})

async function handleUpload(file) {
  if (isDeadlinePassed.value) {
    ElMessage.error('已超过作业截止时间，不能上传或提交')
    return false
  }
  try {
    const res = await uploadFile(file, 'student_homework')
    form.job_file = res.result?.url || ''
    ElMessage.success('文件上传成功')
  } catch {
    ElMessage.error('文件上传失败')
  }
  return false
}

async function handleSubmit() {
  if (!form.job_file) { ElMessage.warning('请先上传作业文件'); return }
  if (!work.value) { ElMessage.error('作业信息加载失败'); return }
  if (isDeadlinePassed.value) { ElMessage.error('已超过作业截止时间，无法提交作业'); return }
  submitting.value = true
  try {
    await submitStudentHomework({
      course_number: work.value.course_number,
      course_name: work.value.course_name,
      course_category: work.value.course_category,
      teacher_user: work.value.teacher_user,
      teachers_name: work.value.teachers_name,
      student_users: currentStudentId.value,
      student_name: userStore.nickname,
      arrangement_no: String(workId.value),
      job_title: work.value.job_title,
      date_of_submission: dayjs().format('YYYY-MM-DD HH:mm:ss'),
      job_file: form.job_file,
      source_table: 'course_work',
      source_id: workId.value,
      source_user_id: currentStudentId.value,
      create_by: currentStudentId.value,
    })
    myHomework.value = {
      ...myHomework.value,
      date_of_submission: dayjs().format('YYYY-MM-DD HH:mm:ss'),
      job_file: form.job_file,
      job_title: work.value.job_title,
      course_name: work.value.course_name,
      teachers_name: work.value.teachers_name,
    }
    submitted.value = true
    ElMessage.success('作业提交成功！')
  } finally {
    submitting.value = false
  }
}
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } p { color: var(--text-muted); font-size: 14px; margin-top: 4px; } }
.requirement-card { margin-bottom: 24px; h4 { font-size: 14px; font-weight: 600; margin-bottom: 6px; } p { font-size: 14px; color: var(--text-secondary); } }
.attachment-actions { margin-top: 8px; }
.attachment-links { display: flex; gap: 12px; flex-wrap: wrap; margin-top: 10px; }
.submit-form { background: #fff; border-radius: var(--radius-md); padding: 24px; }
.submitted-tip { background: #fff; border-radius: var(--radius-md); }
</style>
