<template>
  <div class="page-container">
    <div class="page-header">
      <h2>学习打卡</h2>
      <p>记录每日学习，养成好习惯</p>
    </div>

    <div class="stats-row">
      <div class="stat-card" v-for="s in statCards" :key="s.label">
        <span class="sval">{{ s.val }}</span>
        <span class="slabel">{{ s.label }}</span>
      </div>
    </div>

    <el-card class="checkin-card" shadow="never">
      <div class="checkin-inner">
        <div class="checkin-date">{{ today }}</div>
        <div class="checkin-status">
          <span v-if="todayChecked" class="checked">✅ 今日已打卡</span>
          <span v-else class="not-checked">⏰ 今日尚未打卡</span>
        </div>
        <el-button v-if="!todayChecked" type="primary" size="large" :loading="checkinLoading" @click="handleCheckin">
          立即打卡
        </el-button>
      </div>
    </el-card>

    <div class="section">
      <h3>打卡历史</h3>
      <el-table :data="behaviorList" v-loading="loading" stripe>
        <el-table-column prop="study_date" label="日期" width="130" />
        <el-table-column prop="course_name" label="课程" />
        <el-table-column prop="learning_duration" label="学习时长(分)" width="130" />
        <el-table-column prop="learning_period" label="学习时段" width="100" />
        <el-table-column prop="watch_progress" label="观看进度" width="100" />
        <el-table-column label="打卡" width="80">
          <template #default="{ row }">
            <el-tag :type="row.learn_to_punch_in === '已打卡' ? 'success' : 'info'" size="small">
              {{ row.learn_to_punch_in || '-' }}
            </el-tag>
          </template>
        </el-table-column>
      </el-table>
      <el-pagination
        v-model:current-page="page"
        :page-size="pageSize"
        :total="total"
        layout="prev, pager, next"
        background
        style="margin-top:16px;justify-content:center;display:flex"
        @current-change="loadBehavior"
      />
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue'
import { ElMessage } from 'element-plus'
import dayjs from 'dayjs'
import { getLearningBehaviorList, addLearningBehavior } from '@/api/learn'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const behaviorList = ref([])
const statsBehaviorList = ref([])
const loading = ref(false)
const checkinLoading = ref(false)
const todayChecked = ref(false)
const page = ref(1)
const pageSize = 10
const total = ref(0)

const today = dayjs().format('YYYY年MM月DD日')
const todayStr = dayjs().format('YYYY-MM-DD')

const totalDays = computed(() => new Set(statsBehaviorList.value.map(b => b.study_date)).size)
const totalMinutes = computed(() => Math.round(statsBehaviorList.value.reduce((s, b) => s + (Number(b.learning_duration) || 0), 0)))
const continuousDays = computed(() => {
  const dates = [...new Set(statsBehaviorList.value.map(b => b.study_date))].sort().reverse()
  let cnt = 0
  for (let i = 0; i < dates.length; i++) {
    if (dates[i] === dayjs().subtract(i, 'day').format('YYYY-MM-DD')) cnt++
    else break
  }
  return cnt
})

const statCards = computed(() => [
  { val: totalDays.value, label: '累计打卡天数' },
  { val: continuousDays.value, label: '连续打卡天数' },
  { val: totalMinutes.value, label: '总学习分钟' },
])

async function loadTodayCheckinStatus() {
  try {
    const res = await getLearningBehaviorList({
      student_users: userStore.userId,
      study_date: todayStr,
      learn_to_punch_in: '已打卡',
      page: 1,
      limit: 1,
    })
    const list = res.result?.list || []
    todayChecked.value = list.some(item => item.study_date === todayStr && item.learn_to_punch_in === '已打卡')
  } catch {
    todayChecked.value = false
  }
}

async function loadBehavior() {
  loading.value = true
  try {
    const res = await getLearningBehaviorList({
      student_users: userStore.userId,
      page: page.value,
      limit: pageSize,
      sort: 'study_date',
      order: 'desc',
    })
    behaviorList.value = res.result?.list || []
    total.value = res.result?.count || 0
  } finally {
    loading.value = false
  }
}

async function loadStatsBehavior() {
  const res = await getLearningBehaviorList({
    student_users: userStore.userId,
    page: 1,
    limit: 1000,
    sort: 'study_date',
    order: 'desc',
  })
  statsBehaviorList.value = res.result?.list || []
}

async function handleCheckin() {
  checkinLoading.value = true
  try {
    await addLearningBehavior({
      student_users: userStore.userId,
      student_name: userStore.nickname,
      study_date: todayStr,
      learning_duration: 0,
      learning_period: (() => {
        const h = new Date().getHours()
        if (h < 12) return '上午'
        if (h < 18) return '下午'
        return '晚上'
      })(),
      learn_to_punch_in: '已打卡',
      create_by: userStore.userId,
    })
    todayChecked.value = true
    ElMessage.success('打卡成功！🎉')
    await Promise.all([loadBehavior(), loadStatsBehavior(), loadTodayCheckinStatus()])
  } finally {
    checkinLoading.value = false
  }
}

onMounted(async () => {
  await Promise.all([loadBehavior(), loadStatsBehavior(), loadTodayCheckinStatus()])
})
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 24px; h2 { font-size: 22px; font-weight: 700; } p { color: var(--text-muted); font-size: 14px; } }

.stats-row {
  display: grid;
  grid-template-columns: repeat(3, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}
.stat-card {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 20px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 6px;
  border: 1px solid var(--border-color);
  .sval { font-size: 32px; font-weight: 800; color: var(--primary); }
  .slabel { font-size: 13px; color: var(--text-muted); }
}

.checkin-card {
  margin-bottom: 28px;
  border-radius: var(--radius-lg) !important;
  .checkin-inner {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 8px 0;
    .checkin-date { font-size: 18px; font-weight: 600; color: var(--text-primary); }
    .checked { font-size: 16px; color: var(--success); font-weight: 600; }
    .not-checked { font-size: 15px; color: var(--text-muted); }
  }
}

.section {
  background: #fff;
  border-radius: var(--radius-md);
  padding: 20px;
  h3 { font-size: 16px; font-weight: 700; margin-bottom: 16px; }
}
</style>
