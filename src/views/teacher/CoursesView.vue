<template>
  <div class="page-container">
    <div class="page-header">
      <h2>我的课程</h2>
      <el-button type="primary" :icon="Plus" @click="router.push('/teacher/courses/create')">创建课程</el-button>
    </div>
    <div v-loading="loading" class="course-grid">
      <div v-for="c in courses" :key="c.course_information_id" class="course-manage-card">
        <div class="cmc-cover">
          <img v-if="c.course_cover" :src="c.course_cover" />
          <div v-else class="cmc-cover-placeholder">{{ c.course_name }}</div>
        </div>
        <div class="cmc-body">
          <h4>{{ c.course_name }}</h4>
          <el-tag :type="examineTagType(c.examine_state)" size="small">{{ c.examine_state || '未审核' }}</el-tag>
          <p>{{ c.course_category }} · {{ c.difficulty_level }}</p>
        </div>
        <div class="cmc-actions">
          <el-button size="small" @click="goEditCourse(c)">编辑</el-button>
          <el-button size="small" @click="router.push(`/teacher/courses/${c.course_information_id}/students`)">学生</el-button>
          <el-button size="small" type="danger" @click="deleteCourse(c)">删除</el-button>
        </div>
      </div>
      <el-empty v-if="!loading && !courses.length" description="暂无课程" style="grid-column:1/-1" />
    </div>
    <el-pagination v-model:current-page="page" :page-size="pageSize" :total="total" layout="prev,pager,next" background style="margin-top:20px;justify-content:center;display:flex" @current-change="load" />
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { ElMessageBox, ElMessage } from 'element-plus'
import { Plus } from '@element-plus/icons-vue'
import { getCourseList, delCourse } from '@/api/course'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const courses = ref([])
const loading = ref(false)
const page = ref(1)
const pageSize = 12
const total = ref(0)
// teacher_user 表的主键，不同于 user 表的 userId
const teacherUserId = ref(null)

function examineTagType(state) {
  return { '已通过': 'success', '未通过': 'danger', '未审核': 'warning' }[state] || 'info'
}

function goEditCourse(course) {
  router.push({
    path: `/teacher/courses/${course.course_information_id}/edit`,
    query: {
      course_name: course.course_name || '',
      course_number: course.course_number || '',
      course_category: course.course_category || '',
      difficulty_level: course.difficulty_level || '',
      course_introduction: course.course_introduction || '',
      course_cover: course.course_cover || '',
      class_name_time: course.class_name_time || '',
    },
  })
}

async function resolveTeacherUserId() {
  if (teacherUserId.value) return
  try {
    const res = await getTeacherUserById(userStore.userId)
    // 响应结构: { teacher_user: { teacher_user_id: N, ... }, user: { ... } }
    teacherUserId.value = res?.teacher_user?.teacher_user_id ?? null
  } catch {
    teacherUserId.value = null
  }
}

async function load() {
  loading.value = true
  try {
    // course_information.teacher_user 存的是 teacher_user 表主键
    const res = await getCourseList({
      teacher_user: teacherUserId.value,
      page: page.value,
      limit: pageSize,
    })
    courses.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally { loading.value = false }
}

async function deleteCourse(c) {
  const id = c?.course_information_id
  if (!id) {
    ElMessage.error('缺少课程主键，无法删除')
    return
  }
  await ElMessageBox.confirm(`确定删除课程「${c.course_name}」？`, '警告', { type: 'warning' })
  await delCourse({ course_information_id: id })
  ElMessage.success('已删除')
  load()
}

onMounted(async () => {
  await resolveTeacherUserId()
  load()
})
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } }
.course-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 16px; }
.course-manage-card {
  background: #fff;
  border-radius: var(--radius-md);
  border: 1px solid var(--border-color);
  overflow: hidden;
  transition: var(--transition);
  &:hover { box-shadow: var(--shadow-md); }
  .cmc-cover { height: 140px; overflow: hidden; img { width: 100%; height: 100%; object-fit: cover; } }
  .cmc-cover-placeholder { height: 100%; background: linear-gradient(135deg, #0f3460, #16213e); display: flex; align-items: center; justify-content: center; color: rgba(255,255,255,0.7); font-weight: 600; padding: 12px; text-align: center; }
  .cmc-body { padding: 12px 14px 8px; h4 { font-size: 14px; font-weight: 600; margin-bottom: 6px; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; } p { font-size: 12px; color: var(--text-muted); margin-top: 4px; } }
  .cmc-actions { padding: 8px 12px 12px; display: flex; gap: 8px; }
}
</style>
