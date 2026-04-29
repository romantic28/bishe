<template>
  <div class="course-editor-page">
    <section class="hero-panel">
      <div class="hero-copy">
        <span class="hero-kicker">Teacher Course Studio</span>
        <h1>{{ isEdit ? '编辑课程' : '创建课程' }}</h1>
        <p>{{ isEdit ? '先查看已有课程信息，再调整封面、简介与授课安排。' : '完善课程信息后提交审核，帮助学生快速了解课程内容与上课节奏。' }}</p>
      </div>
      <div class="hero-summary">
        <div class="summary-card"><span>课程类别</span><strong>{{ form.course_category || '待选择' }}</strong></div>
        <div class="summary-card accent"><span>难度级别</span><strong>{{ form.difficulty_level }}</strong></div>
        <div class="summary-card success"><span>上课安排</span><strong>{{ classTimePreview }}</strong></div>
        <div class="summary-card violet"><span>章节数量</span><strong>{{ chapters.length }} 个</strong></div>
      </div>
    </section>

    <section class="editor-card">
      <div class="section-header">
        <div>
          <h3>基础信息</h3>
          <p>课程名称和编号会展示在课程列表中，建议保持规范、清晰。</p>
        </div>
        <el-tag v-if="isEdit" type="warning" effect="dark">编辑模式</el-tag>
      </div>

      <el-form ref="formRef" :model="form" :rules="rules" label-width="104px" class="course-form">
        <div class="form-grid two-column">
          <el-form-item label="课程名称" prop="course_name"><el-input v-model="form.course_name" clearable placeholder="请输入课程名称" /></el-form-item>
          <el-form-item label="课程编号" prop="course_number"><el-input v-model="form.course_number" clearable placeholder="请输入课程编号" /></el-form-item>
          <el-form-item label="课程类别" prop="course_category">
            <el-select v-model="form.course_category" placeholder="请选择课程类别" clearable class="full-width">
              <el-option v-for="cat in categories" :key="cat.course_class_nameification_id" :label="cat.course_category" :value="cat.course_category" />
            </el-select>
          </el-form-item>
          <el-form-item label="难度级别"><el-segmented v-model="form.difficulty_level" :options="difficultyOptions" class="full-width" /></el-form-item>
        </div>

        <el-form-item label="课程简介"><el-input v-model="form.course_introduction" type="textarea" :rows="5" resize="none" maxlength="300" show-word-limit placeholder="简要介绍课程目标、适合人群和学习收获" /></el-form-item>

        <div class="cover-layout">
          <el-form-item label="课程封面" class="cover-form-item">
            <el-upload :before-upload="uploadCover" :show-file-list="false" accept="image/*">
              <div class="cover-uploader">
                <img v-if="form.course_cover" :src="form.course_cover" class="cover-preview" />
                <div v-else class="cover-placeholder">
                  <el-icon><Upload /></el-icon>
                  <span>上传课程封面</span>
                  <small>建议使用横版图片，展示效果更佳</small>
                </div>
              </div>
            </el-upload>
          </el-form-item>
          <div class="cover-tips">
            <div class="mini-tip"><span class="tip-title">展示建议</span><p>封面会用于课程卡片和详情页头图，建议突出课程主题。</p></div>
            <div class="mini-tip"><span class="tip-title">当前安排</span><p>{{ classTimePreview }}</p></div>
          </div>
        </div>

        <div class="section-header compact">
          <div>
            <h3>授课安排</h3>
            <p>按“星期 + 时间段”选择，比手动输入更符合课程管理习惯。</p>
          </div>
        </div>

        <div class="form-grid schedule-grid">
          <el-form-item label="上课星期" prop="class_weekday">
            <el-select v-model="schedule.weekday" placeholder="请选择上课星期" class="full-width">
              <el-option v-for="day in weekOptions" :key="day" :label="day" :value="day" />
            </el-select>
          </el-form-item>
          <el-form-item label="上课时段" prop="class_time_range">
            <el-time-picker v-model="schedule.timeRange" is-range range-separator="至" start-placeholder="开始时间" end-placeholder="结束时间" format="HH:mm" value-format="HH:mm" class="full-width" />
          </el-form-item>
        </div>

        <div class="schedule-preview"><span class="preview-label">预览：</span><strong>{{ classTimePreview }}</strong></div>

        <div class="section-header compact">
          <div>
            <h3>章节管理</h3>
            <p>课程支持多个章节，可在这里直接新增、查看、编辑和删除章节。</p>
          </div>
          <el-button type="primary" plain :disabled="!isEdit" @click="openChapterDialog()">新增章节</el-button>
        </div>

        <div v-if="!isEdit" class="chapter-empty-state">
          <el-empty description="请先创建课程，保存后即可继续管理章节" />
        </div>
        <div v-else class="chapter-board">
          <div class="chapter-board-head">
            <span>共 {{ chapters.length }} 个章节</span>
            <el-button text @click="loadChapters">刷新列表</el-button>
          </div>
          <div v-if="chapters.length" class="chapter-list">
            <div v-for="(chapter, index) in chapters" :key="chapter.chapter_id || index" class="chapter-item-card">
              <div class="chapter-item-main">
                <div class="chapter-order">{{ String(index + 1).padStart(2, '0') }}</div>
                <div class="chapter-meta">
                  <div class="chapter-title-row">
                    <strong>{{ chapter.chapter_name || `第${index + 1}章` }}</strong>
                    <el-tag size="small" effect="plain">排序 {{ chapter.chapter_order ?? index + 1 }}</el-tag>
                  </div>
                  <p>{{ chapter.chapter_number || '未设置章节编号' }}</p>
                  <p class="chapter-desc">{{ chapter.chapter_description || '暂无章节描述' }}</p>
                </div>
              </div>
              <div class="chapter-actions">
                <el-button size="small" @click="viewChapter(chapter)">查看</el-button>
                <el-button size="small" @click="openChapterDialog(chapter)">编辑</el-button>
                <el-popconfirm :title="`确定删除章节「${chapter.chapter_name || `第${index + 1}章`}」吗？`" @confirm="deleteChapter(chapter)">
                  <template #reference>
                    <el-button size="small" type="danger">删除</el-button>
                  </template>
                </el-popconfirm>
              </div>
            </div>
          </div>
          <el-empty v-else description="暂无章节，点击右上角新增章节" />
        </div>

        <div class="action-bar">
          <el-button type="primary" :loading="saving" size="large" @click="save">{{ isEdit ? '保存修改' : '提交审核' }}</el-button>
          <el-button size="large" @click="router.back()">取消</el-button>
        </div>
      </el-form>
    </section>

    <ChapterDialog
      v-model="showChapterDialog"
      :course-id="courseId"
      :edit-data="editingChapter"
      @success="onChapterSaved"
    />
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { ElMessage, ElMessageBox } from 'element-plus'
import { Upload } from '@element-plus/icons-vue'
import { getCourseObj, addCourse, setCourse, getCategoryList } from '@/api/course'
import { getChapterList, delChapter } from '@/api/teachingResource'
import { uploadFile } from '@/api/upload'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'
import ChapterDialog from '@/components/teacher/ChapterDialog.vue'

const route = useRoute()
const router = useRouter()
const userStore = useUserStore()
const isEdit = computed(() => !!route.params.id)
const courseId = computed(() => Number(route.params.id))
const formRef = ref(null)
const saving = ref(false)
const categories = ref([])
const chapters = ref([])
const showChapterDialog = ref(false)
const editingChapter = ref(null)
const teacherUserId = ref(null)
const difficultyOptions = ['入门', '初级', '中级', '高级']
const weekOptions = ['星期一', '星期二', '星期三', '星期四', '星期五', '星期六', '星期日']

const form = reactive({
  course_name: '', course_number: '', course_category: '', difficulty_level: '初级',
  course_introduction: '', course_cover: '', class_name_time: '', examine_state: '未审核',
})
const schedule = reactive({ weekday: '', timeRange: [] })

const rules = {
  course_name: [{ required: true, message: '请输入课程名称', trigger: 'blur' }],
  course_number: [{ required: true, message: '请输入课程编号', trigger: 'blur' }],
  course_category: [{ required: true, message: '请选择课程类别', trigger: 'change' }],
  class_weekday: [{ validator: validateSchedule, trigger: 'change' }],
  class_time_range: [{ validator: validateSchedule, trigger: 'change' }],
}

const classTimePreview = computed(() => {
  if (schedule.weekday && schedule.timeRange.length === 2) return `每周${schedule.weekday.replace('星期', '')} ${schedule.timeRange[0]}-${schedule.timeRange[1]}`
  return form.class_name_time || '暂未设置上课时间'
})

function validateSchedule(_, __, callback) {
  if (!schedule.weekday || schedule.timeRange.length !== 2) return callback(new Error('请选择完整的上课星期和时间段'))
  callback()
}

function applyCourseData(data = {}) {
  Object.assign(form, {
    course_name: data.course_name || '',
    course_number: data.course_number || '',
    course_category: data.course_category || '',
    difficulty_level: data.difficulty_level || '初级',
    course_introduction: data.course_introduction || '',
    course_cover: data.course_cover || '',
    class_name_time: data.class_name_time || '',
    examine_state: data.examine_state || '未审核',
  })
  syncScheduleFromClassTime(form.class_name_time)
}

function syncScheduleFromClassTime(value) {
  const matched = (value || '').match(/(?:每周)?(星期[一二三四五六日])\s*(\d{2}:\d{2})\s*[-~至]\s*(\d{2}:\d{2})/)
  if (!matched) {
    schedule.weekday = ''
    schedule.timeRange = []
    return
  }
  schedule.weekday = matched[1]
  schedule.timeRange = [matched[2], matched[3]]
}

function applyPrefillFromQuery() {
  if (!isEdit.value) return
  const q = route.query || {}
  if (!(q.course_name || q.course_number || q.course_category)) return
  applyCourseData(q)
}

function buildClassTime() {
  if (!schedule.weekday || schedule.timeRange.length !== 2) return ''
  return `每周${schedule.weekday.replace('星期', '')} ${schedule.timeRange[0]}-${schedule.timeRange[1]}`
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

async function loadCategories() {
  const catRes = await getCategoryList({ page: 1, limit: 100 })
  categories.value = catRes.result?.list || []
}

async function loadChapters() {
  if (!isEdit.value || !courseId.value) {
    chapters.value = []
    return
  }
  const res = await getChapterList(courseId.value)
  chapters.value = (res.result?.list || res.data || []).slice().sort((a, b) => Number(a.chapter_order || 0) - Number(b.chapter_order || 0))
}

function openChapterDialog(chapter = null) {
  editingChapter.value = chapter
  showChapterDialog.value = true
}

function viewChapter(chapter) {
  ElMessageBox.alert(
    `章节名称：${chapter.chapter_name || '--'}\n章节编号：${chapter.chapter_number || '--'}\n排序：${chapter.chapter_order ?? '--'}\n章节描述：${chapter.chapter_description || '暂无'}`,
    '章节详情',
    { confirmButtonText: '知道了' }
  )
}

async function deleteChapter(chapter) {
  const id = chapter?.chapter_id
  if (!id) return ElMessage.error('缺少章节主键，无法删除')
  await delChapter(id)
  ElMessage.success('章节删除成功')
  loadChapters()
}

function onChapterSaved() {
  showChapterDialog.value = false
  loadChapters()
}

function getCourseDetailData(res) {
  return res?.result?.obj || res?.result || res?.data?.obj || res?.data || {}
}

async function loadDetail() {
  if (!isEdit.value) return
  const res = await getCourseObj({ course_information_id: courseId.value })
  applyCourseData(getCourseDetailData(res))
}

onMounted(async () => {
  applyPrefillFromQuery()
  await resolveTeacherUserId()
  await loadCategories()
  if (isEdit.value) {
    await loadDetail()
    await loadChapters()
  }
})

async function uploadCover(file) {
  const res = await uploadFile(file)
  form.course_cover = res.result?.url || ''
  return false
}

async function save() {
  form.class_name_time = buildClassTime()
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  saving.value = true
  try {
    const payload = {
      ...form,
      teachers_name: userStore.nickname,
      teacher_user: teacherUserId.value,
      examine_state: isEdit.value ? (form.examine_state || '未审核') : '未审核',
      create_by: userStore.userId,
    }
    if (isEdit.value) {
      await setCourse(courseId.value, payload)
      ElMessage.success('修改成功')
    } else {
      await addCourse(payload)
      ElMessage.success('创建成功，等待管理员审核')
    }
    router.push('/teacher/courses')
  } finally { saving.value = false }
}
</script>

<style lang="scss" scoped>
.course-editor-page{display:flex;flex-direction:column;gap:20px}.hero-panel{display:grid;grid-template-columns:minmax(0,1.5fr) minmax(280px,1fr);gap:18px;padding:28px;border-radius:24px;background:radial-gradient(circle at top left,rgba(255,255,255,.22),transparent 34%),linear-gradient(135deg,#102542 0%,#1f3c88 52%,#0f9b8e 100%);color:#fff;box-shadow:0 18px 40px rgba(16,37,66,.18)}.hero-copy h1{margin:10px 0 12px;font-size:34px;font-weight:800}.hero-copy p{margin:0;max-width:640px;color:rgba(255,255,255,.82);line-height:1.75}.hero-kicker{display:inline-flex;padding:6px 12px;border-radius:999px;background:rgba(255,255,255,.12);font-size:12px;letter-spacing:1.6px;text-transform:uppercase}.hero-summary{display:grid;gap:12px}.summary-card{padding:18px;border:1px solid rgba(255,255,255,.14);border-radius:18px;background:rgba(255,255,255,.1)}.summary-card span{display:block;margin-bottom:10px;font-size:12px;color:rgba(255,255,255,.74)}.summary-card strong{font-size:18px}.summary-card.accent{background:rgba(255,196,0,.14)}.summary-card.success{background:rgba(55,178,77,.14)}.summary-card.violet{background:rgba(167,139,250,.16)}.editor-card{padding:26px;border-radius:24px;background:linear-gradient(180deg,#fff 0%,#f8fbff 100%);border:1px solid rgba(31,60,136,.08);box-shadow:0 14px 30px rgba(31,60,136,.08)}.section-header{display:flex;align-items:flex-start;justify-content:space-between;gap:16px;margin-bottom:22px}.section-header h3{margin:0 0 8px;font-size:22px;color:#102542}.section-header p{margin:0;color:#68809f;line-height:1.7}.section-header.compact{margin:6px 0 18px;padding-top:12px;border-top:1px dashed rgba(16,37,66,.12)}.course-form :deep(.el-form-item){margin-bottom:22px}.form-grid{display:grid;gap:18px}.form-grid.two-column,.schedule-grid{grid-template-columns:repeat(2,minmax(0,1fr))}.full-width{width:100%}.cover-layout{display:grid;grid-template-columns:minmax(320px,420px) minmax(240px,1fr);gap:18px;align-items:stretch;margin-bottom:24px}.cover-form-item{margin-bottom:0}.cover-uploader{width:100%;min-height:220px;border-radius:22px;overflow:hidden;border:1px dashed rgba(31,60,136,.22);background:linear-gradient(135deg,rgba(16,37,66,.04),rgba(15,155,142,.08));cursor:pointer;transition:.25s}.cover-uploader:hover{transform:translateY(-2px);border-color:rgba(31,60,136,.4);box-shadow:0 12px 22px rgba(16,37,66,.08)}.cover-preview{display:block;width:100%;height:220px;object-fit:cover}.cover-placeholder{min-height:220px;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:10px;color:#27548a}.cover-placeholder .el-icon{font-size:28px}.cover-placeholder span{font-size:16px;font-weight:700}.cover-placeholder small,.mini-tip p,.section-header p,.schedule-preview .preview-label,.chapter-meta p,.chapter-desc{color:#68809f}.cover-tips{display:grid;gap:14px}.mini-tip{padding:18px;border-radius:20px;background:#f5f9ff;border:1px solid rgba(39,84,138,.12)}.mini-tip .tip-title{display:inline-flex;margin-bottom:10px;font-size:13px;font-weight:700;color:#1f3c88}.mini-tip p{margin:0;line-height:1.75}.schedule-preview{margin:-4px 0 24px;padding:14px 16px;border-radius:16px;background:linear-gradient(90deg,rgba(16,37,66,.05),rgba(15,155,142,.08));color:#102542}.schedule-preview .preview-label{margin-right:8px}.chapter-empty-state{padding:10px 0 18px}.chapter-board{padding:18px;border-radius:20px;background:#f8fbff;border:1px solid rgba(31,60,136,.1);margin-bottom:24px}.chapter-board-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:14px;color:#102542;font-weight:600}.chapter-list{display:grid;gap:12px}.chapter-item-card{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:16px 18px;border-radius:18px;background:#fff;border:1px solid rgba(31,60,136,.08)}.chapter-item-main{display:flex;align-items:flex-start;gap:14px;min-width:0}.chapter-order{width:42px;height:42px;border-radius:14px;display:flex;align-items:center;justify-content:center;background:linear-gradient(135deg,#1f3c88,#0f9b8e);color:#fff;font-weight:700;flex-shrink:0}.chapter-meta{min-width:0}.chapter-title-row{display:flex;align-items:center;gap:10px;flex-wrap:wrap;margin-bottom:6px}.chapter-meta strong{font-size:16px;color:#102542}.chapter-meta p{margin:0;line-height:1.7}.chapter-desc{margin-top:4px}.chapter-actions{display:flex;gap:8px;flex-wrap:wrap;justify-content:flex-end}.action-bar{display:flex;align-items:center;gap:12px;padding-top:8px}@media (max-width:992px){.hero-panel,.cover-layout,.form-grid.two-column,.schedule-grid,.chapter-item-card{grid-template-columns:1fr}.chapter-item-card{flex-direction:column;align-items:flex-start}.chapter-actions{width:100%;justify-content:flex-start}}@media (max-width:768px){.hero-panel,.editor-card{padding:18px;border-radius:18px}.hero-copy h1{font-size:28px}.action-bar{flex-direction:column;align-items:stretch}}
</style>
