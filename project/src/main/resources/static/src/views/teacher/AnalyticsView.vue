<template>
  <div class="page-container">
    <div class="page-header"><h2>教学数据分析</h2></div>
    <div class="charts-grid">
      <el-card shadow="never">
        <template #header>视频完成率趋势</template>
        <div ref="lineChartEl" class="chart-box"></div>
      </el-card>
      <el-card shadow="never">
        <template #header>学习时段分布</template>
        <div ref="pieChartEl" class="chart-box"></div>
      </el-card>
    </div>
    <el-card shadow="never" style="margin-top:20px">
      <template #header>学生学习行为明细</template>
      <el-table :data="behaviors" v-loading="loading" stripe>
        <el-table-column prop="student_name" label="学生" width="100" />
        <el-table-column prop="course_name" label="课程" />
        <el-table-column prop="study_date" label="日期" width="120" />
        <el-table-column prop="learning_duration" label="时长(分)" width="100" />
        <el-table-column prop="learning_period" label="时段" width="80" />
        <el-table-column prop="watch_progress" label="进度" width="80" />
      </el-table>
    </el-card>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from 'vue'
import * as echarts from 'echarts'
import { getLearningBehaviorList } from '@/api/learn'
import { getTeacherUserById } from '@/api/user'
import { useUserStore } from '@/stores/user'

const userStore = useUserStore()
const behaviors = ref([])
const loading = ref(false)
const lineChartEl = ref(null)
const pieChartEl = ref(null)
const teacherUserId = ref(null)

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
    const res = await getLearningBehaviorList({ teacher_user: teacherUserId.value, page: 1, limit: 200 })
    behaviors.value = res.result?.list || []
    await nextTick()
    renderCharts()
  } finally { loading.value = false }
})

function renderCharts() {
  // 折线图：每日学习时长
  const dateMap = {}
  behaviors.value.forEach(b => {
    if (!dateMap[b.study_date]) dateMap[b.study_date] = 0
    dateMap[b.study_date] += b.learning_duration || 0
  })
  const dates = Object.keys(dateMap).sort()
  const lineChart = echarts.init(lineChartEl.value)
  lineChart.setOption({
    tooltip: { trigger: 'axis' },
    xAxis: { type: 'category', data: dates },
    yAxis: { type: 'value', name: '分钟' },
    series: [{ name: '学习时长', type: 'line', smooth: true, data: dates.map(d => Math.round(dateMap[d])), areaStyle: { opacity: 0.2 }, itemStyle: { color: '#3b5bdb' } }],
  })

  // 饼图：学习时段分布
  const periodMap = {}
  behaviors.value.forEach(b => {
    if (!periodMap[b.learning_period]) periodMap[b.learning_period] = 0
    periodMap[b.learning_period]++
  })
  const pieChart = echarts.init(pieChartEl.value)
  pieChart.setOption({
    tooltip: { trigger: 'item' },
    legend: { bottom: 0 },
    series: [{
      name: '学习时段',
      type: 'pie',
      radius: ['40%', '70%'],
      data: Object.entries(periodMap).map(([name, value]) => ({ name, value })),
    }],
  })
}
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 20px; h2 { font-size: 22px; font-weight: 700; } }
.charts-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
.chart-box { height: 300px; }
</style>
