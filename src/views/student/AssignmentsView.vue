<template>
  <div class="page-container">
    <div class="page-header"><h2>我的作业</h2></div>
    <el-tabs v-model="activeTab">
      <el-tab-pane label="待提交" name="pending">
        <div v-loading="loading" class="work-list">
          <div v-for="w in pendingWorks" :key="w.course_work_id" class="work-card">
            <div class="work-info">
              <h4>{{ w.job_title }}</h4>
              <p>{{ w.course_name }} · {{ w.teachers_name }}</p>
              <p class="deadline">截止：{{ w.deadline_for_submission }}</p>
              <p v-if="isDeadlinePassed(w.deadline_for_submission)" class="expired">已截止，无法提交</p>
            </div>
            <el-button
              type="primary"
              size="small"
              :disabled="isDeadlinePassed(w.deadline_for_submission)"
              @click="router.push(`/student/assignments/${w.course_work_id}`)"
            >
              去提交
            </el-button>
          </div>
          <el-empty v-if="!loading && !pendingWorks.length" description="暂无待提交作业" />
        </div>
      </el-tab-pane>

      <el-tab-pane label="已提交" name="submitted">
        <div v-loading="loading2" class="work-list">
          <div v-for="h in submittedList" :key="h.student_homework_id" class="work-card submitted">
            <div class="work-info">
              <h4>{{ h.job_title }}</h4>
              <p>{{ h.course_name }} · {{ h.teachers_name }}</p>
              <p>提交时间：{{ h.date_of_submission }}</p>
            </div>
            <div class="work-grade">
              <span v-if="isHomeworkReviewed(h)" class="grade">{{ h.teacher_rating }} 分</span>
              <span v-else class="pending-grade">待批改</span>
              <p v-if="isHomeworkReviewed(h) && h.feedback_comments" class="feedback">{{ h.feedback_comments }}</p>
            </div>
          </div>
          <el-empty v-if="!loading2 && !submittedList.length" description="暂无已提交作业" />
        </div>
      </el-tab-pane>
    </el-tabs>
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import { useRouter } from 'vue-router'
import dayjs from 'dayjs'
import { getCourseWorkList, getStudentHomeworkList } from '@/api/exam'
import { useUserStore } from '@/stores/user'

const router = useRouter()
const userStore = useUserStore()
const activeTab = ref('pending')
const pendingWorks = ref([])
const submittedList = ref([])
const loading = ref(false)
const loading2 = ref(false)
const currentStudentId = userStore.studentId ?? userStore.userId

function isHomeworkReviewed(homework) {
  if (!homework) return false
  const hasFeedback = String(homework.feedback_comments || '').trim().length > 0
  if (hasFeedback) return true
  const rating = homework.teacher_rating
  return rating !== null && rating !== undefined && rating !== '' && Number(rating) !== 0
}

function isDeadlinePassed(deadline) {
  return !!deadline && dayjs().isAfter(dayjs(deadline))
}

onMounted(async () => {
  loading.value = true
  loading2.value = true
  try {
    const [workRes, homeworkRes] = await Promise.allSettled([
      getCourseWorkList({ page: 1, limit: 500 }),
      getStudentHomeworkList({ student_users: currentStudentId, page: 1, limit: 100 }),
    ])

    const allWorks = workRes.status === 'fulfilled' ? (workRes.value.result?.list || []) : []
    const homeworks = homeworkRes.status === 'fulfilled' ? (homeworkRes.value.result?.list || []) : []

    const submittedWorkIds = new Set(
      homeworks
        .map(item => Number(item.source_id || item.arrangement_no || 0))
        .filter(Boolean),
    )

    submittedList.value = homeworks
    pendingWorks.value = allWorks.filter(work => !submittedWorkIds.has(Number(work.course_work_id || 0)))
  } finally {
    loading.value = false
    loading2.value = false
  }
})
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } }
.work-list { display: flex; flex-direction: column; gap: 12px; padding-top: 16px; }
.work-card {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 16px 20px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  border: 1px solid var(--border-color);
  .work-info {
    h4 { font-size: 15px; font-weight: 600; margin-bottom: 4px; }
    p { font-size: 13px; color: var(--text-muted); margin-bottom: 2px; }
    .deadline { color: var(--danger); }
    .expired { color: var(--danger); font-weight: 600; }
  }
  .work-grade {
    text-align: right;
    .grade { font-size: 22px; font-weight: 800; color: var(--success); }
    .pending-grade { font-size: 13px; color: var(--text-muted); }
    .feedback { font-size: 12px; color: var(--text-secondary); margin-top: 4px; max-width: 200px; }
  }
}
</style>
