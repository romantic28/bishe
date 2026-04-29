<template>
  <el-dialog
    v-model="visible"
    :title="isEdit ? '编辑资源' : '上传资源'"
    width="580px"
    destroy-on-close
    @close="handleClose"
  >
    <el-form ref="formRef" :model="form" :rules="rules" label-width="90px">
      <!-- 文件上传区 -->
      <el-form-item label="资源文件" :required="!isEdit">
        <el-upload
          drag
          :before-upload="handleBeforeUpload"
          :show-file-list="false"
          accept=".mp4,.avi,.mov,.pdf,.doc,.docx,.jpg,.jpeg,.png,.gif,.mp3,.wav,.m4a"
          style="width:100%"
        >
          <template v-if="uploading">
            <el-icon class="el-icon--upload"><Loading /></el-icon>
            <div class="el-upload__text">上传中... <em>{{ uploadProgress }}%</em></div>
            <el-progress :percentage="uploadProgress" style="width:80%;margin:0 auto 8px" />
          </template>
          <template v-else-if="form.resource_file">
            <el-icon class="el-icon--upload" style="color:var(--el-color-success)"><CircleCheckFilled /></el-icon>
            <div class="el-upload__text" style="color:var(--el-color-success)">{{ uploadedFileName }}</div>
            <div class="el-upload__tip">点击或拖拽可重新上传</div>
          </template>
          <template v-else>
            <el-icon class="el-icon--upload"><UploadFilled /></el-icon>
            <div class="el-upload__text">拖拽文件到此，或 <em>点击上传</em></div>
            <div class="el-upload__tip">支持 mp4/avi/mov/pdf/doc/docx/jpg/png/gif/mp3/wav，最大 500MB</div>
          </template>
        </el-upload>
      </el-form-item>

      <el-form-item label="资源标题" prop="resource_title">
        <el-input v-model="form.resource_title" placeholder="请输入资源标题" />
      </el-form-item>

      <el-form-item label="所属课程" prop="course_information_id">
        <el-select
          v-model="form.course_information_id"
          placeholder="请选择课程"
          style="width:100%"
          :disabled="isEdit"
        >
          <el-option
            v-for="course in courseOptions"
            :key="course.course_information_id"
            :label="course.course_name"
            :value="course.course_information_id"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="所属章节" prop="chapter_id">
        <el-select
          v-model="form.chapter_id"
          placeholder="请先选择课程，再选择章节"
          style="width:100%"
          :loading="chaptersLoading"
          :disabled="!form.course_information_id"
        >
          <el-option
            v-for="ch in currentChapters"
            :key="ch.chapter_id"
            :label="ch.chapter_name"
            :value="ch.chapter_id"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="资源类型" prop="resource_type">
        <el-select v-model="form.resource_type" style="width:100%">
          <el-option label="视频 (video)" value="video" />
          <el-option label="文档 (document)" value="document" />
          <el-option label="图片 (image)" value="image" />
          <el-option label="音频 (audio)" value="audio" />
        </el-select>
      </el-form-item>

      <el-form-item label="资源排序">
        <el-input-number v-model="form.resource_order" :min="0" :max="999" style="width:100%" />
      </el-form-item>

      <el-form-item label="时长(秒)" v-if="form.resource_type === 'video' || form.resource_type === 'audio'">
        <el-input-number v-model="form.duration" :min="0" placeholder="单位：秒" style="width:100%" />
      </el-form-item>

      <el-form-item label="描述">
        <el-input
          v-model="form.resource_description"
          type="textarea"
          :rows="3"
          placeholder="资源描述（可选）"
        />
      </el-form-item>
    </el-form>

    <template #footer>
      <el-button @click="visible = false">取消</el-button>
      <el-button type="primary" :loading="saving" :disabled="uploading" @click="submit">
        {{ isEdit ? '保存修改' : '保存草稿' }}
      </el-button>
    </template>
  </el-dialog>
</template>

<script setup>
import { ref, reactive, watch, computed } from 'vue'
import { ElMessage } from 'element-plus'
import { UploadFilled, Loading, CircleCheckFilled } from '@element-plus/icons-vue'
import { uploadResourceFile, addResource, setResource, getChapterList } from '@/api/teachingResource'
import { getCourseList } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'

const props = defineProps({
  modelValue: Boolean,
  editData: { type: Object, default: null },
  // 可选：外部传入课程列表（避免重复请求）
  courses: { type: Array, default: () => [] },
})
const emit = defineEmits(['update:modelValue', 'success'])

const userStore = useUserStore()
const visible = ref(false)
const saving = ref(false)
const uploading = ref(false)
const uploadProgress = ref(0)
const uploadedFileName = ref('')
const formRef = ref(null)
const isEdit = ref(false)
const chaptersLoading = ref(false)
const chaptersMap = ref({})

const courseOptions = computed(() => props.courses?.length ? props.courses : [])
const currentChapters = computed(() => chaptersMap.value[form.course_information_id] || [])

const form = reactive({
  resource_title: '',
  chapter_id: null,
  course_information_id: null,
  resource_type: 'video',
  resource_file: '',
  resource_description: '',
  resource_order: 0,
  duration: 0,
  file_size: 0,
})

const rules = {
  resource_title: [{ required: true, message: '请输入资源标题', trigger: 'blur' }],
  course_information_id: [{ required: true, message: '请选择所属课程', trigger: 'change' }],
  chapter_id: [{ required: true, message: '请选择所属章节', trigger: 'change' }],
  resource_type: [{ required: true, message: '请选择资源类型', trigger: 'change' }],
}

watch(
  () => form.course_information_id,
  async (courseId, prevCourseId) => {
    if (!courseId) {
      form.chapter_id = null
      return
    }
    if (courseId !== prevCourseId) {
      form.chapter_id = null
    }
    await loadChaptersByCourse(courseId)
  }
)

watch(
  () => props.modelValue,
  async (val) => {
    visible.value = val
    if (val) {
      await loadCoursesAndChapters()
      if (props.editData) {
        isEdit.value = true
        Object.assign(form, {
          resource_title: props.editData.resource_title || '',
          chapter_id: props.editData.chapter_id || null,
          course_information_id: props.editData.course_information_id || null,
          resource_type: props.editData.resource_type || 'video',
          resource_file: props.editData.resource_file || '',
          resource_description: props.editData.resource_description || '',
          resource_order: props.editData.resource_order ?? 0,
          duration: props.editData.duration ?? 0,
          file_size: props.editData.file_size ?? 0,
        })
        if (form.course_information_id) {
          await loadChaptersByCourse(form.course_information_id)
        }
        if (form.resource_file) {
          uploadedFileName.value = form.resource_file.split('/').pop()
        }
      } else {
        isEdit.value = false
        Object.assign(form, {
          resource_title: '',
          chapter_id: null,
          course_information_id: null,
          resource_type: 'video',
          resource_file: '',
          resource_description: '',
          resource_order: 0,
          duration: 0,
          file_size: 0,
        })
        uploadedFileName.value = ''
      }
    }
  }
)

watch(visible, (val) => emit('update:modelValue', val))

function handleClose() {
  formRef.value?.resetFields()
  uploadedFileName.value = ''
  uploadProgress.value = 0
}

async function loadCoursesAndChapters() {
  if (props.courses?.length) return
  let teacherUserId = userStore.userId
  try {
    const teacherRes = await getTeacherUserById(userStore.userId)
    teacherUserId = teacherRes?.teacher_user?.teacher_user_id ?? userStore.userId
  } catch {}
  const courseRes = await getCourseList({ teacher_user: teacherUserId, page: 1, limit: 100 })
  const myCourses = courseRes.result?.list || []
  props.courses.splice?.(0, props.courses.length, ...myCourses)
}

async function loadChaptersByCourse(courseId) {
  if (!courseId) return
  if (chaptersMap.value[courseId]) return
  chaptersLoading.value = true
  try {
    const res = await getChapterList(courseId)
    chaptersMap.value = {
      ...chaptersMap.value,
      [courseId]: res.result?.list || res.data || [],
    }
  } finally {
    chaptersLoading.value = false
  }
}

async function handleBeforeUpload(file) {
  uploading.value = true
  uploadProgress.value = 0
  // 模拟进度（真实进度需 axios onUploadProgress）
  const timer = setInterval(() => {
    if (uploadProgress.value < 90) uploadProgress.value += 10
  }, 200)
  try {
    const res = await uploadResourceFile(file)
    form.resource_file = res.result?.url || ''
    form.file_size = res.result?.file_size || 0
    uploadedFileName.value = res.result?.file_name || file.name
    uploadProgress.value = 100
    ElMessage.success('文件上传成功')
  } catch {
    ElMessage.error('文件上传失败')
  } finally {
    clearInterval(timer)
    uploading.value = false
  }
  return false // 阻止 el-upload 默认行为
}

async function submit() {
  const valid = await formRef.value?.validate().catch(() => false)
  if (!valid) return
  if (!isEdit.value && !form.resource_file) {
    ElMessage.warning('请先上传资源文件')
    return
  }
  saving.value = true
  try {
    if (isEdit.value) {
      await setResource(props.editData.teaching_resources_id, { ...form })
      ElMessage.success('资源修改成功')
    } else {
      await addResource({ ...form })
      ElMessage.success('资源已保存为草稿')
    }
    visible.value = false
    emit('success')
  } finally {
    saving.value = false
  }
}
</script>
