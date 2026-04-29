<template>
  <div class="dashboard">
    <!-- 欢迎卡片 -->
    <div class="welcome-card">
      <div class="welcome-left">
        <el-avatar :size="64" :src="userStore.avatar" :icon="UserFilled" />
        <div>
          <h2>你好，{{ userStore.nickname }} 👋</h2>
          <p>今天也要坚持学习哦！</p>
        </div>
      </div>
      <div class="welcome-stats">
        <div class="stat-item">
          <span class="stat-val">{{ stats.enrolledCourses }}</span>
          <span class="stat-label">已选课程</span>
        </div>
        <div class="stat-item">
          <span class="stat-val">{{ stats.studyDays }}</span>
          <span class="stat-label">学习天数</span>
        </div>
        <div class="stat-item">
          <span class="stat-val">{{ stats.totalMinutes }}</span>
          <span class="stat-label">学习分钟</span>
        </div>
        <div class="stat-item">
          <span class="stat-val">{{ stats.pendingHomework }}</span>
          <span class="stat-label">待提交作业</span>
        </div>
      </div>
    </div>

    <!-- 我的课程 -->
    <div class="section">
      <div class="section-header">
        <h3>我的课程</h3>
        <router-link to="/courses">发现更多 →</router-link>
      </div>
      <div v-loading="loading" class="my-courses">
        <div
          v-for="sel in mySelections"
          :key="sel.course_selection_information_id"
          class="my-course-card"
          @click="router.push(`/student/learn/${sel.source_id}`)"
        >
          <div class="mcc-left">
            <div class="mcc-icon">📚</div>
            <div>
              <p class="mcc-name">{{ sel.course_name }}</p>
              <p class="mcc-teacher">{{ sel.teachers_name }}</p>
            </div>
          </div>
          <el-button size="small" type="primary" plain>继续学习</el-button>
        </div>
        <el-empty v-if="!loading && !mySelections.length" description="还没有选课，去挑一门吧~" />
      </div>
    </div>

    <!-- 推荐课程 -->
    <div class="section">
      <div class="section-header"><h3>为你推荐</h3></div>
      <div class="course-grid">
        <CourseCard
          v-for="c in recCourses"
          :key="c.course_information_id"
          :course="c"
          @click="router.push(`/courses/${c.course_information_id}`)"
        />
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, reactive } from 'vue'
import { useRouter } from 'vue-router'
import { UserFilled } from '@element-plus/icons-vue'
import { useUserStore } from '@/stores/user'
import { getCourseSelectionList, getHitsCourseList } from '@/api/course'
import { getLearningBehaviorList } from '@/api/learn'
import { getCourseWorkList, getStudentHomeworkList } from '@/api/exam'
import CourseCard from '@/components/CourseCard.vue'

const router = useRouter()
const userStore = useUserStore()
const loading = ref(false)
const mySelections = ref([])
const recCourses = ref([])
const stats = reactive({ enrolledCourses: 0, studyDays: 0, totalMinutes: 0, pendingHomework: 0 })

onMounted(async () => {
  loading.value = true
  try {
    const [selRes, recRes, behaviorRes, workRes, homeworkRes] = await Promise.allSettled([
      getCourseSelectionList({ source_user_id: userStore.userId, page: 1, limit: 20 }),
      getHitsCourseList({ user_id: userStore.userId, examine_state: '已通过' }),
      getLearningBehaviorList({ student_users: userStore.userId, page: 1, limit: 100 }),
      getCourseWorkList({ page: 1, limit: 500 }),
      getStudentHomeworkList({ student_users: userStore.studentId ?? userStore.userId, page: 1, limit: 100 }),
    ])
    if (selRes.status === 'fulfilled') {
      mySelections.value = selRes.value.result?.list || []
      stats.enrolledCourses = mySelections.value.length
    }
    if (recRes.status === 'fulfilled') {
      recCourses.value = (recRes.value.result?.list || []).slice(0, 4)
    }
    if (behaviorRes.status === 'fulfilled') {
      const list = behaviorRes.value.result?.list || []
      stats.studyDays = new Set(list.map(b => b.study_date)).size
      stats.totalMinutes = Math.round(list.reduce((s, b) => s + (b.learning_duration || 0), 0))
    }
    if (workRes.status === 'fulfilled' && homeworkRes.status === 'fulfilled') {
      const allWorks = workRes.value.result?.list || []
      const homeworks = homeworkRes.value.result?.list || []
      const submittedWorkIds = new Set(
        homeworks
          .map(item => Number(item.source_id || item.arrangement_no || 0))
          .filter(Boolean),
      )
      stats.pendingHomework = allWorks.filter(work => !submittedWorkIds.has(Number(work.course_work_id || 0))).length
    }
  } finally {
    loading.value = false
  }
})
</script>

<style lang="scss" scoped>
.dashboard { padding: 0; }

.welcome-card {
  background: linear-gradient(135deg, var(--primary) 0%, var(--primary-dark) 100%);
  border-radius: var(--radius-lg);
  padding: 28px 32px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 28px;
  color: #fff;
  .welcome-left {
    display: flex;
    align-items: center;
    gap: 16px;
    h2 { font-size: 22px; font-weight: 700; margin-bottom: 4px; }
    p { font-size: 14px; opacity: 0.8; }
  }
  .welcome-stats {
    display: flex;
    gap: 32px;
    .stat-item {
      text-align: center;
      .stat-val { display: block; font-size: 28px; font-weight: 800; }
      .stat-label { font-size: 12px; opacity: 0.75; }
    }
  }
}

.section {
  margin-bottom: 32px;
  .section-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 16px;
    h3 { font-size: 18px; font-weight: 700; color: var(--text-primary); }
    a { font-size: 13px; color: var(--primary); text-decoration: none; &:hover { text-decoration: underline; } }
  }
}

.my-courses { display: flex; flex-direction: column; gap: 10px; }
.my-course-card {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 14px 18px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border: 1px solid var(--border-color);
  cursor: pointer;
  transition: var(--transition);
  &:hover { box-shadow: var(--shadow-sm); border-color: var(--primary-light); }
  .mcc-left { display: flex; align-items: center; gap: 12px; }
  .mcc-icon { font-size: 28px; }
  .mcc-name { font-size: 15px; font-weight: 600; color: var(--text-primary); }
  .mcc-teacher { font-size: 13px; color: var(--text-muted); margin-top: 2px; }
}

.course-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 16px;
}
</style>
