<template>
  <div class="dashboard">
    <div class="welcome-card">
      <div class="welcome-left">
        <el-avatar :size="64" :src="userStore.avatar" :icon="UserFilled" />
        <div>
          <h2>欢迎回来，{{ userStore.nickname }} 老师 👋</h2>
          <p>今天也要加油授课！</p>
        </div>
      </div>
      <div class="welcome-stats">
        <div class="stat-item" v-for="s in statCards" :key="s.label">
          <span class="stat-val">{{ s.val }}</span>
          <span class="stat-label">{{ s.label }}</span>
        </div>
      </div>
    </div>

    <div class="quick-actions">
      <div class="qa-card" @click="router.push('/teacher/courses/create')">
        <el-icon size="28"><Plus /></el-icon><span>创建新课程</span>
      </div>
      <div class="qa-card" @click="router.push('/teacher/assignments')">
        <el-icon size="28"><Document /></el-icon><span>作业管理</span>
      </div>
      <div class="qa-card" @click="router.push('/teacher/analytics')">
        <el-icon size="28"><DataAnalysis /></el-icon><span>教学分析</span>
      </div>
    </div>

    <div class="section">
      <div class="section-header"><h3>我的课程</h3><a @click="router.push('/teacher/courses')">查看全部 →</a></div>
      <div v-loading="loading" class="course-grid">
        <CourseCard
          v-for="c in myCourses"
          :key="c.course_information_id"
          :course="c"
          @click="router.push(`/teacher/courses/${c.course_information_id}/edit`)"
        />
        <el-empty v-if="!loading && !myCourses.length" description="还没有课程，快去创建吧" style="grid-column:1/-1" />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { UserFilled, Plus, Document, DataAnalysis } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { getCourseList, getCourseSelectionList } from '@/api/course'
import { getStudentHomeworkList } from '@/api/exam'
import { getTeacherUserById } from '@/api/user'
import CourseCard from '@/components/CourseCard.vue'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const myCourses = ref([])
const courseCount = ref(0)
const studentCount = ref(0)
const pendingHomework = ref(0)
const teacherUserId = ref(null)

const statCards = computed(() => [
  { val: courseCount.value, label: '我的课程' },
  { val: studentCount.value, label: '选课学生' },
  { val: pendingHomework.value, label: '待批改作业' },
])

async function resolveTeacherUserId() {
  if (teacherUserId.value) return
  try {
    const res = await getTeacherUserById(userStore.userId)
    teacherUserId.value = res?.teacher_user?.teacher_user_id ?? null
  } catch {
    teacherUserId.value = null
  }
}

onMounted(async () => {
  loading.value = true
  try {
    await resolveTeacherUserId()
    const res = await getCourseList({ teacher_user: teacherUserId.value, page: 1, limit: 8 })
    myCourses.value = res.result?.list || []
    courseCount.value = res.result?.count || 0

    const [selRes, hwRes] = await Promise.allSettled([
      getCourseSelectionList({ teacher_user: teacherUserId.value, page: 1, limit: 1 }),
      getStudentHomeworkList({ teacher_user: teacherUserId.value, page: 1, limit: 1 }),
    ])
    if (selRes.status === 'fulfilled') studentCount.value = selRes.value.result?.count || 0
    if (hwRes.status === 'fulfilled') pendingHomework.value = hwRes.value.result?.count || 0
  } finally {
    loading.value = false
  }
})
</script>

<style lang="scss" scoped>
.dashboard { padding: 0; }
.welcome-card {
  background: linear-gradient(135deg, #0f3460 0%, #16213e 100%);
  border-radius: var(--radius-lg);
  padding: 28px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24px;
  color: #fff;
  .welcome-left { display: flex; align-items: center; gap: 16px; h2 { font-size: 20px; font-weight: 700; margin-bottom: 4px; } p { font-size: 13px; opacity: 0.75; } }
  .welcome-stats { display: flex; gap: 32px; .stat-item { text-align: center; .stat-val { display: block; font-size: 28px; font-weight: 800; } .stat-label { font-size: 12px; opacity: 0.75; } } }
}
.quick-actions {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 28px;
  .qa-card {
    background: #fff;
    border-radius: var(--radius-md);
    padding: 20px;
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 8px;
    cursor: pointer;
    border: 1px solid var(--border-color);
    transition: var(--transition);
    color: var(--primary);
    span { font-size: 14px; font-weight: 500; color: var(--text-primary); }
    &:hover { box-shadow: var(--shadow-md); transform: translateY(-2px); border-color: var(--primary-light); }
  }
}
.section {
  .section-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; h3 { font-size: 18px; font-weight: 700; } a { font-size: 13px; color: var(--primary); cursor: pointer; } }
}
.course-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); gap: 16px; }
</style>
