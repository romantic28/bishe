<template>
  <div class="page-container">
    <div class="page-header"><h2>数据统计分析</h2></div>

    <!-- 顶部统计卡片 -->
    <div class="stat-cards">
      <div class="stat-card" v-for="s in stats" :key="s.label">
        <div class="stat-icon" :style="{ background: s.bg }">{{ s.icon }}</div>
        <div class="stat-info">
          <div class="stat-value">{{ s.value }}</div>
          <div class="stat-label">{{ s.label }}</div>
        </div>
      </div>
    </div>

    <!-- 图表区 -->
    <div class="charts-grid">
      <el-card shadow="never">
        <template #header><span class="card-title">📚 课程分类分布</span></template>
        <div ref="barEl" class="chart-box"></div>
      </el-card>
      <el-card shadow="never">
        <template #header><span class="card-title">🕐 学习时段分布</span></template>
        <div ref="pieEl" class="chart-box"></div>
      </el-card>
      <el-card shadow="never" class="full-width">
        <template #header><span class="card-title">📈 近14日每日学习时长（分钟）</span></template>
        <div ref="lineEl" class="chart-box chart-box--wide"></div>
      </el-card>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted, nextTick } from 'vue'
import * as echarts from 'echarts'
import dayjs from 'dayjs'
import { getLearningBehaviorList, getStudentEvaluationList } from '@/api/learn'
import { getCourseList } from '@/api/course'
import { getStudentList } from '@/api/user'

const COLORS = ['#3b5bdb', '#f59f00', '#2f9e44', '#e03131', '#ae3ec9', '#0c8599', '#d9480f', '#5c7cfa']

const pieEl = ref(null)
const lineEl = ref(null)
const barEl = ref(null)

const stats = ref([
  { label: '课程总数', value: '-', icon: '📚', bg: 'rgba(59,91,219,0.12)' },
  { label: '学生总数', value: '-', icon: '🎓', bg: 'rgba(47,158,68,0.12)' },
  { label: '学习记录', value: '-', icon: '📖', bg: 'rgba(245,159,0,0.12)' },
  { label: '课程评价', value: '-', icon: '⭐', bg: 'rgba(174,62,201,0.12)' },
])

onMounted(async () => {
  const [bRes, cRes, sRes, eRes] = await Promise.all([
    getLearningBehaviorList({ page: 1, limit: 500 }),
    getCourseList({ page: 1, limit: 500 }),
    getStudentList({ page: 1, limit: 1 }),
    getStudentEvaluationList({ page: 1, limit: 1 }),
  ])

  const behaviors = bRes.result?.list || []
  const courses = cRes.result?.list || []

  stats.value[0].value = cRes.result?.count ?? courses.length
  stats.value[1].value = sRes.result?.count ?? '-'
  stats.value[2].value = bRes.result?.count ?? behaviors.length
  stats.value[3].value = eRes.result?.count ?? '-'

  await nextTick()

  // 课程分类柱状图
  const categoryMap = {}
  courses.forEach(c => { const k = c.course_category || '未分类'; categoryMap[k] = (categoryMap[k] || 0) + 1 })
  const catEntries = Object.entries(categoryMap).sort((a, b) => b[1] - a[1]).slice(0, 10)
  echarts.init(barEl.value).setOption({
    color: COLORS,
    tooltip: { trigger: 'axis', axisPointer: { type: 'shadow' } },
    grid: { left: '3%', right: '4%', bottom: '12%', containLabel: true },
    xAxis: {
      type: 'category',
      data: catEntries.map(([k]) => k),
      axisLabel: { rotate: 30, fontSize: 11, color: '#666', interval: 0,
        formatter: v => v.length > 7 ? v.slice(0, 7) + '…' : v },
    },
    yAxis: { type: 'value', name: '数量', nameTextStyle: { color: '#999' } },
    series: [{ name: '课程数', type: 'bar', barMaxWidth: 40, itemStyle: { borderRadius: [4, 4, 0, 0] },
      data: catEntries.map(([, v], i) => ({ value: v, itemStyle: { color: COLORS[i % COLORS.length] } })) }],
  })

  // 学习时段环形图
  const periodMap = {}
  behaviors.forEach(b => { periodMap[b.learning_period || '其他'] = (periodMap[b.learning_period || '其他'] || 0) + 1 })
  echarts.init(pieEl.value).setOption({
    color: COLORS,
    tooltip: { trigger: 'item', formatter: '{b}: {c} ({d}%)' },
    legend: {
      orient: 'vertical', right: '2%', top: 'middle',
      itemWidth: 10, itemHeight: 10, itemGap: 16,
      formatter: n => n.length > 8 ? n.slice(0, 8) + '…' : n,
      tooltip: { show: true },
      textStyle: { fontSize: 12, color: '#444' },
    },
    series: [{
      name: '学习时段', type: 'pie', radius: ['35%', '62%'], center: ['38%', '52%'],
      label: { show: false }, labelLine: { show: false },
      emphasis: { label: { show: true, fontSize: 13, fontWeight: 'bold' }, scaleSize: 6 },
      data: Object.entries(periodMap).map(([name, value]) => ({ name, value }))
    }],
  })

  // 近14日学习时长折线图
  const days = Array.from({ length: 14 }, (_, i) => dayjs().subtract(13 - i, 'day').format('YYYY-MM-DD'))
  const dayMap = Object.fromEntries(days.map(d => [d, 0]))
  behaviors.forEach(b => { if (dayMap[b.study_date] !== undefined) dayMap[b.study_date] += b.learning_duration || 0 })
  const lineData = days.map(d => Math.round(dayMap[d]))
  echarts.init(lineEl.value).setOption({
    color: ['#3b5bdb'],
    tooltip: { trigger: 'axis', formatter: params => `${params[0].axisValue}<br/>学习时长：<b>${params[0].value}</b> 分钟` },
    grid: { left: '3%', right: '3%', bottom: '8%', containLabel: true },
    xAxis: { type: 'category', data: days.map(d => d.slice(5)), boundaryGap: false,
      axisLabel: { color: '#888', fontSize: 12 } },
    yAxis: { type: 'value', name: '分钟', nameTextStyle: { color: '#999' },
      splitLine: { lineStyle: { color: '#f0f0f0' } } },
    series: [{
      name: '学习时长', type: 'line', smooth: true,
      symbol: 'circle', symbolSize: 6,
      itemStyle: { color: '#3b5bdb' },
      lineStyle: { width: 2.5 },
      areaStyle: { color: { type: 'linear', x: 0, y: 0, x2: 0, y2: 1,
        colorStops: [{ offset: 0, color: 'rgba(59,91,219,0.25)' }, { offset: 1, color: 'rgba(59,91,219,0.02)' }] } },
      data: lineData,
    }],
  })
})
</script>

<style lang="scss" scoped>
.page-container { padding: 0; }
.page-header { margin-bottom: 24px; h2 { font-size: 22px; font-weight: 700; } }

.stat-cards {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 24px;
}

.stat-card {
  background: #fff;
  border-radius: 12px;
  padding: 20px 24px;
  display: flex;
  align-items: center;
  gap: 16px;
  box-shadow: 0 1px 4px rgba(0,0,0,0.06);
  border: 1px solid #f0f0f0;

  .stat-icon {
    width: 48px; height: 48px;
    border-radius: 12px;
    display: flex; align-items: center; justify-content: center;
    font-size: 22px; flex-shrink: 0;
  }

  .stat-value {
    font-size: 26px; font-weight: 700;
    color: #1a1a2e; line-height: 1.2;
  }

  .stat-label {
    font-size: 13px; color: #888; margin-top: 3px;
  }
}

.charts-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
}

.full-width { grid-column: 1 / -1; }

.card-title { font-size: 14px; font-weight: 600; color: #333; }

.chart-box { height: 320px; }
.chart-box--wide { height: 280px; }
</style>
